-- Neue Funktion für Solo & Duell: Gemischte Fragen aus 8 ausgewählten Kategorien (1.2× Punkte)
-- Mode: 'mixed_8' (Multiplikator 1.2)

-- 1. score_events CHECK-Constraint erweitern
DO $$
DECLARE
  v_con RECORD;
BEGIN
  FOR v_con IN
    SELECT conname
    FROM pg_constraint
    WHERE conrelid = 'public.score_events'::regclass
      AND contype = 'c'
      AND pg_get_constraintdef(oid) ILIKE '%mode%'
  LOOP
    EXECUTE format('ALTER TABLE public.score_events DROP CONSTRAINT %I', v_con.conname);
  END LOOP;
END;
$$;

ALTER TABLE public.score_events
  ADD CONSTRAINT score_events_mode_check
  CHECK (mode IN ('single', 'mixed', 'mixed_8', 'duel_bonus'));

-- 2. submit_answer aktualisieren: unterstützt 'mixed_8' (1.2× Punkte) und 45s Zeitlimit
CREATE OR REPLACE FUNCTION public.submit_answer(
  p_user_id UUID,
  p_question_id UUID,
  p_selected_option TEXT,
  p_elapsed_ms INTEGER,
  p_mode TEXT,
  p_topic_id UUID DEFAULT NULL,
  p_duel_id UUID DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_q public.questions%ROWTYPE;
  v_is_correct BOOLEAN;
  v_base_points INTEGER;
  v_multiplier NUMERIC;
  v_speed_bonus INTEGER := 0;
  v_points_earned INTEGER := 0;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
  v_elapsed INTEGER := greatest(0, least(coalesce(p_elapsed_ms, 45000), 45000));
  v_selected TEXT := upper(coalesce(p_selected_option, ''));
BEGIN
  SELECT * INTO v_q FROM public.questions WHERE id = p_question_id;
  IF v_q.id IS NULL THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  v_is_correct := (v_selected <> '') AND (v_selected = v_q.correct_option) AND (v_elapsed < 45000);
  v_base_points := public._difficulty_points(v_q.difficulty);
  v_multiplier := CASE
    WHEN v_safe_mode = 'mixed' THEN 1.5
    WHEN v_safe_mode = 'mixed_8' THEN 1.2
    ELSE 1.0
  END;

  IF v_is_correct THEN
    IF v_elapsed < 5000 THEN
      v_speed_bonus := greatest(1, least(5, ceil((5000 - v_elapsed) / 1000.0)::int));
    END IF;
    v_points_earned := round(v_base_points * v_multiplier)::int + v_speed_bonus;
  END IF;

  INSERT INTO public.user_question_history (user_id, question_id, is_correct, answered_at)
  VALUES (p_user_id, p_question_id, v_is_correct, NOW())
  ON CONFLICT (user_id, question_id)
  DO UPDATE SET is_correct = EXCLUDED.is_correct, answered_at = NOW();

  INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
  VALUES (p_user_id, v_points_earned, v_safe_mode, coalesce(p_topic_id, v_q.topic_id), p_duel_id, NOW());

  UPDATE public.users SET last_active_at = NOW() WHERE id = p_user_id;

  RETURN jsonb_build_object(
    'is_correct', v_is_correct,
    'correct_option', v_q.correct_option,
    'explanation', v_q.explanation,
    'base_points', v_base_points,
    'multiplier', v_multiplier,
    'speed_bonus', v_speed_bonus,
    'points_earned', v_points_earned
  );
END;
$$;

-- 3. get_leaderboard aktualisieren: zählt 'mixed_8' ebenfalls als gespielte Frage
CREATE OR REPLACE FUNCTION public.get_leaderboard(
  p_period TEXT,
  p_all_seasons BOOLEAN DEFAULT FALSE
)
RETURNS TABLE (
  rank BIGINT,
  user_id UUID,
  player_name TEXT,
  total_points BIGINT,
  answered_count BIGINT,
  correct_count BIGINT,
  accuracy NUMERIC
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_now_local TIMESTAMP;
  v_start_utc TIMESTAMPTZ := NULL;
  v_season_raw TEXT;
  v_season_start TIMESTAMPTZ := NULL;
BEGIN
  v_now_local := NOW() AT TIME ZONE 'Europe/Berlin';

  CASE lower(coalesce(p_period, 'all_time'))
    WHEN 'daily' THEN
      v_start_utc := date_trunc('day', v_now_local) AT TIME ZONE 'Europe/Berlin';
    WHEN 'weekly' THEN
      v_start_utc := date_trunc('week', v_now_local) AT TIME ZONE 'Europe/Berlin';
    WHEN 'monthly' THEN
      v_start_utc := date_trunc('month', v_now_local) AT TIME ZONE 'Europe/Berlin';
    WHEN 'yearly' THEN
      v_start_utc := date_trunc('year', v_now_local) AT TIME ZONE 'Europe/Berlin';
    ELSE
      v_start_utc := NULL;
  END CASE;

  IF NOT coalesce(p_all_seasons, FALSE) THEN
    SELECT NULLIF(trim(value), '') INTO v_season_raw
    FROM public.app_settings
    WHERE key = 'season_started_at';

    IF v_season_raw IS NOT NULL THEN
      v_season_start := v_season_raw::timestamptz;
      IF v_start_utc IS NULL OR v_season_start > v_start_utc THEN
        v_start_utc := v_season_start;
      END IF;
    END IF;
  END IF;

  RETURN QUERY
  WITH score_agg AS (
    SELECT
      se.user_id,
      COALESCE(SUM(se.points), 0)::BIGINT AS total_points,
      COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed', 'mixed_8'))::BIGINT AS played_questions
    FROM public.score_events se
    WHERE v_start_utc IS NULL OR se.earned_at >= v_start_utc
    GROUP BY se.user_id
  ),
  history_agg AS (
    SELECT
      h.user_id,
      COUNT(*)::BIGINT AS answered_count,
      COUNT(*) FILTER (WHERE h.is_correct)::BIGINT AS correct_count
    FROM public.user_question_history h
    WHERE v_start_utc IS NULL OR h.answered_at >= v_start_utc
    GROUP BY h.user_id
  ),
  combined AS (
    SELECT
      u.id AS user_id,
      u.name AS player_name,
      COALESCE(sa.total_points, 0)::BIGINT AS total_points,
      COALESCE(GREATEST(ha.answered_count, sa.played_questions), 0)::BIGINT AS answered_count,
      COALESCE(ha.correct_count, 0)::BIGINT AS correct_count
    FROM public.users u
    LEFT JOIN score_agg sa ON sa.user_id = u.id
    LEFT JOIN history_agg ha ON ha.user_id = u.id
    WHERE COALESCE(sa.total_points, 0) > 0 OR COALESCE(ha.answered_count, 0) > 0
  )
  SELECT
    ROW_NUMBER() OVER (ORDER BY c.total_points DESC, c.correct_count DESC, lower(c.player_name) ASC) AS rank,
    c.user_id,
    c.player_name,
    c.total_points,
    c.answered_count,
    c.correct_count,
    CASE
      WHEN c.answered_count > 0 THEN ROUND((c.correct_count::NUMERIC / c.answered_count::NUMERIC) * 100, 1)
      ELSE 0.0
    END AS accuracy
  FROM combined c
  ORDER BY rank ASC;
END;
$$;

-- 4. get_unplayed_questions: unterstützt optionales p_topic_ids UUID[]
DROP FUNCTION IF EXISTS public.get_unplayed_questions(UUID, UUID, INTEGER, TEXT);

CREATE OR REPLACE FUNCTION public.get_unplayed_questions(
  p_user_id UUID,
  p_topic_id UUID DEFAULT NULL,
  p_limit INTEGER DEFAULT 6,
  p_difficulty TEXT DEFAULT NULL,
  p_topic_ids UUID[] DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_limit INTEGER := greatest(1, least(coalesce(p_limit, 6), 20));
  v_diff TEXT := NULLIF(lower(trim(coalesce(p_difficulty, ''))), '');
  v_has_multi BOOLEAN := (p_topic_ids IS NOT NULL AND coalesce(array_length(p_topic_ids, 1), 0) > 0);
  v_unplayed_count INTEGER;
  v_total_count INTEGER;
  v_pool_reset BOOLEAN := FALSE;
  v_questions JSONB;
BEGIN
  IF v_diff IS NOT NULL AND v_diff NOT IN ('easy', 'medium', 'hard') THEN
    v_diff := NULL;
  END IF;

  IF v_has_multi THEN
    SELECT COUNT(*) INTO v_total_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND q.topic_id = ANY(p_topic_ids)
      AND (v_diff IS NULL OR q.difficulty = v_diff);

    SELECT COUNT(*) INTO v_unplayed_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND q.topic_id = ANY(p_topic_ids)
      AND (v_diff IS NULL OR q.difficulty = v_diff)
      AND NOT EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      );
  ELSIF p_topic_id IS NULL THEN
    SELECT COUNT(*) INTO v_total_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND (v_diff IS NULL OR q.difficulty = v_diff);

    SELECT COUNT(*) INTO v_unplayed_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND (v_diff IS NULL OR q.difficulty = v_diff)
      AND NOT EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      );
  ELSE
    SELECT COUNT(*) INTO v_total_count
    FROM public.questions q
    WHERE q.topic_id = p_topic_id
      AND (v_diff IS NULL OR q.difficulty = v_diff);

    SELECT COUNT(*) INTO v_unplayed_count
    FROM public.questions q
    WHERE q.topic_id = p_topic_id
      AND (v_diff IS NULL OR q.difficulty = v_diff)
      AND NOT EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      );
  END IF;

  IF v_total_count = 0 THEN
    RETURN jsonb_build_object('questions', '[]'::jsonb, 'pool_reset', FALSE);
  END IF;

  IF v_unplayed_count < v_limit AND v_total_count > 0 THEN
    IF v_has_multi THEN
      DELETE FROM public.user_question_history h
      USING public.questions q, public.topics t
      WHERE h.question_id = q.id
        AND q.topic_id = t.id
        AND t.is_active = TRUE
        AND q.topic_id = ANY(p_topic_ids)
        AND (v_diff IS NULL OR q.difficulty = v_diff)
        AND h.user_id = p_user_id;
    ELSIF p_topic_id IS NULL THEN
      DELETE FROM public.user_question_history h
      USING public.questions q, public.topics t
      WHERE h.question_id = q.id
        AND q.topic_id = t.id
        AND t.is_active = TRUE
        AND (v_diff IS NULL OR q.difficulty = v_diff)
        AND h.user_id = p_user_id;
    ELSE
      DELETE FROM public.user_question_history h
      USING public.questions q
      WHERE h.question_id = q.id
        AND q.topic_id = p_topic_id
        AND (v_diff IS NULL OR q.difficulty = v_diff)
        AND h.user_id = p_user_id;
    END IF;
    v_pool_reset := TRUE;
  END IF;

  SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
  INTO v_questions
  FROM (
    SELECT
      q.id,
      q.topic_id,
      t.name AS topic_name,
      q.question_text,
      q.option_a,
      q.option_b,
      q.option_c,
      q.option_d,
      q.difficulty
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE (
      (v_has_multi AND t.is_active = TRUE AND q.topic_id = ANY(p_topic_ids))
      OR (NOT v_has_multi AND p_topic_id IS NULL AND t.is_active = TRUE)
      OR (NOT v_has_multi AND p_topic_id IS NOT NULL AND q.topic_id = p_topic_id)
    )
      AND (v_diff IS NULL OR q.difficulty = v_diff)
    ORDER BY
      CASE WHEN EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      ) THEN 1 ELSE 0 END ASC,
      random()
    LIMIT v_limit
  ) sub;

  RETURN jsonb_build_object(
    'questions', v_questions,
    'pool_reset', v_pool_reset
  );
END;
$$;

-- 5. start_duel_round: unterstützt optionales p_topic_ids UUID[] für 'mixed_8' (1.2× Punkte)
DROP FUNCTION IF EXISTS public.start_duel_round(UUID, UUID, UUID);

CREATE OR REPLACE FUNCTION public.start_duel_round(
  p_duel_id UUID,
  p_user_id UUID,
  p_topic_id UUID DEFAULT NULL,
  p_topic_ids UUID[] DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_rounds JSONB;
  v_next_round INTEGER;
  v_total_rounds INTEGER;
  v_q_count INTEGER;
  v_effective_topic_id UUID := NULL;
  v_effective_topic_ids UUID[] := NULL;
  v_has_multi BOOLEAN := (p_topic_ids IS NOT NULL AND coalesce(array_length(p_topic_ids, 1), 0) > 0);
  v_existing_round JSONB := NULL;
  v_round_idx INTEGER;
  v_question_ids JSONB;
  v_questions JSONB;
  v_topic_name TEXT := 'Gemischte Fragen';
  v_mode TEXT := 'mixed';
  v_pool JSONB;
  v_pool_reset BOOLEAN := FALSE;
  v_new_round JSONB;
BEGIN
  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RAISE EXCEPTION 'Dieses Duell ist bereits beendet.';
  END IF;
  IF p_user_id <> v_duel.challenger_id AND p_user_id <> v_duel.opponent_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  v_total_rounds := COALESCE(v_duel.total_rounds, 4);
  v_q_count := COALESCE(v_duel.questions_per_round, 3);
  v_next_round := public._duel_player_next_round(v_duel, p_user_id);

  IF v_next_round IS NULL THEN
    RAISE EXCEPTION 'Du hast bereits alle Runden in diesem Duell abgeschlossen.';
  END IF;

  v_rounds := coalesce(v_duel.rounds_json, '[]'::jsonb);

  FOR v_round_idx IN 0..(jsonb_array_length(v_rounds) - 1) LOOP
    IF (v_rounds -> v_round_idx ->> 'round_number')::int = v_next_round THEN
      v_existing_round := v_rounds -> v_round_idx;
      EXIT;
    END IF;
  END LOOP;

  IF v_existing_round IS NOT NULL THEN
    v_question_ids := v_existing_round -> 'question_ids';
    v_mode := coalesce(v_existing_round ->> 'mode', 'mixed');
    v_topic_name := coalesce(v_existing_round ->> 'topic_name', 'Gemischte Fragen');

    SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
    INTO v_questions
    FROM (
      SELECT
        q.id,
        q.topic_id,
        t.name AS topic_name,
        q.question_text,
        q.option_a,
        q.option_b,
        q.option_c,
        q.option_d,
        q.difficulty
      FROM jsonb_array_elements_text(v_question_ids) WITH ORDINALITY AS x(qid, ord)
      JOIN public.questions q ON q.id = x.qid::uuid
      JOIN public.topics t ON t.id = q.topic_id
      ORDER BY x.ord ASC
    ) sub;

    RETURN jsonb_build_object(
      'duel_id', v_duel.id,
      'round_number', v_next_round,
      'topic_id', NULLIF(v_existing_round ->> 'topic_id', '')::uuid,
      'topic_name', v_topic_name,
      'mode', v_mode,
      'difficulty', v_duel.difficulty,
      'pool_reset', FALSE,
      'questions', v_questions
    );
  END IF;

  IF v_duel.duel_mode = 'random' THEN
    v_effective_topic_id := NULL;
    v_effective_topic_ids := NULL;
    v_topic_name := 'Rundreise (Zufall)';
    v_mode := 'mixed';
  ELSIF v_has_multi THEN
    IF array_length(p_topic_ids, 1) <> 8 THEN
      RAISE EXCEPTION 'Bitte wähle genau 8 Kategorien aus.';
    END IF;
    v_effective_topic_id := NULL;
    v_effective_topic_ids := p_topic_ids;
    v_topic_name := 'Mix (8 Themen)';
    v_mode := 'mixed_8';
  ELSIF p_topic_id IS NOT NULL THEN
    v_effective_topic_id := p_topic_id;
    v_effective_topic_ids := NULL;
    SELECT name INTO v_topic_name FROM public.topics WHERE id = p_topic_id;
    v_mode := 'single';
  ELSE
    v_effective_topic_id := NULL;
    v_effective_topic_ids := NULL;
    v_topic_name := 'Gemischte Fragen';
    v_mode := 'mixed';
  END IF;

  v_pool := public.get_unplayed_questions(
    p_user_id,
    v_effective_topic_id,
    v_q_count,
    v_duel.difficulty,
    v_effective_topic_ids
  );
  v_questions := v_pool -> 'questions';
  v_pool_reset := coalesce((v_pool ->> 'pool_reset')::boolean, FALSE);

  SELECT coalesce(jsonb_agg(q ->> 'id'), '[]'::jsonb)
  INTO v_question_ids
  FROM jsonb_array_elements(v_questions) AS q;

  IF jsonb_array_length(v_question_ids) < v_q_count THEN
    RAISE EXCEPTION 'Zu wenige Fragen für diese Kombination aus Kategorie und Schwierigkeitsgrad (mind. % benötigt).', v_q_count;
  END IF;

  v_new_round := jsonb_build_object(
    'round_number', v_next_round,
    'picker_id', p_user_id,
    'topic_id', v_effective_topic_id,
    'topic_ids', CASE WHEN v_effective_topic_ids IS NOT NULL THEN to_jsonb(v_effective_topic_ids) ELSE NULL END,
    'topic_name', v_topic_name,
    'mode', v_mode,
    'question_ids', v_question_ids,
    'challenger_answers', NULL,
    'opponent_answers', NULL,
    'challenger_points', 0,
    'opponent_points', 0
  );

  v_rounds := v_rounds || jsonb_build_array(v_new_round);

  UPDATE public.duels
  SET rounds_json = v_rounds,
      updated_at = NOW()
  WHERE id = v_duel.id;

  RETURN jsonb_build_object(
    'duel_id', v_duel.id,
    'round_number', v_next_round,
    'topic_id', v_effective_topic_id,
    'topic_name', v_topic_name,
    'mode', v_mode,
    'difficulty', v_duel.difficulty,
    'pool_reset', v_pool_reset,
    'questions', v_questions
  );
END;
$$;

GRANT EXECUTE ON FUNCTION public.get_unplayed_questions(UUID, UUID, INTEGER, TEXT, UUID[]) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.start_duel_round(UUID, UUID, UUID, UUID[]) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
