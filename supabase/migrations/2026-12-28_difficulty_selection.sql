-- Wählbarer Schwierigkeitsgrad für Solo & Duell (NULL = Alle / Gemischt, 'easy', 'medium', 'hard')
-- Im Duell wählt nur der Herausforderer beim Erstellen den Schwierigkeitsgrad.
-- Beide Spieler erhalten exakt dieselben Fragen; der Gegner sieht die Auswahl vor dem Annehmen.

ALTER TABLE public.duels
  ADD COLUMN IF NOT EXISTS difficulty TEXT DEFAULT NULL;

ALTER TABLE public.duels
  DROP CONSTRAINT IF EXISTS duels_difficulty_check;

ALTER TABLE public.duels
  ADD CONSTRAINT duels_difficulty_check
  CHECK (difficulty IS NULL OR difficulty IN ('easy', 'medium', 'hard'));

-- 1. get_unplayed_questions mit optionalem p_difficulty
DROP FUNCTION IF EXISTS public.get_unplayed_questions(UUID, UUID, INTEGER);

CREATE OR REPLACE FUNCTION public.get_unplayed_questions(
  p_user_id UUID,
  p_topic_id UUID DEFAULT NULL,
  p_limit INTEGER DEFAULT 6,
  p_difficulty TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_limit INTEGER := greatest(1, least(coalesce(p_limit, 6), 20));
  v_diff TEXT := NULLIF(lower(trim(coalesce(p_difficulty, ''))), '');
  v_unplayed_count INTEGER;
  v_total_count INTEGER;
  v_pool_reset BOOLEAN := FALSE;
  v_questions JSONB;
BEGIN
  IF v_diff IS NOT NULL AND v_diff NOT IN ('easy', 'medium', 'hard') THEN
    v_diff := NULL;
  END IF;

  IF p_topic_id IS NULL THEN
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
    IF p_topic_id IS NULL THEN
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
    WHERE ((p_topic_id IS NULL AND t.is_active = TRUE)
       OR (p_topic_id IS NOT NULL AND q.topic_id = p_topic_id))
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

-- 2. create_duel mit optionalem p_difficulty
DROP FUNCTION IF EXISTS public.create_duel(UUID, UUID, TEXT, INTEGER, INTEGER);

CREATE OR REPLACE FUNCTION public.create_duel(
  p_challenger_id UUID,
  p_opponent_id UUID,
  p_duel_mode TEXT DEFAULT 'custom',
  p_total_rounds INTEGER DEFAULT 3,
  p_questions_per_round INTEGER DEFAULT 5,
  p_difficulty TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_mode TEXT := lower(coalesce(p_duel_mode, 'custom'));
  v_diff TEXT := NULLIF(lower(trim(coalesce(p_difficulty, ''))), '');
  v_rounds INTEGER;
  v_qpr INTEGER;
  v_duel public.duels%ROWTYPE;
BEGIN
  IF p_challenger_id = p_opponent_id THEN
    RAISE EXCEPTION 'Du kannst dich nicht selbst herausfordern.';
  END IF;

  IF v_diff IS NOT NULL AND v_diff NOT IN ('easy', 'medium', 'hard') THEN
    v_diff := NULL;
  END IF;

  CASE v_mode
    WHEN 'custom' THEN
      v_rounds := 3;
      v_qpr := 5;
    WHEN 'random' THEN
      v_rounds := 3;
      v_qpr := 5;
    WHEN 'blitz' THEN
      v_rounds := 1;
      v_qpr := 8;
    WHEN 'classic' THEN
      v_rounds := 4;
      v_qpr := 3;
    ELSE
      v_mode := 'custom';
      v_rounds := greatest(1, least(coalesce(p_total_rounds, 3), 6));
      v_qpr := greatest(1, least(coalesce(p_questions_per_round, 5), 12));
  END CASE;

  INSERT INTO public.duels (
    challenger_id,
    opponent_id,
    status,
    duel_mode,
    difficulty,
    total_rounds,
    questions_per_round,
    current_round,
    current_turn_user_id,
    challenger_score,
    opponent_score,
    rounds_json,
    last_activity_at
  )
  VALUES (
    p_challenger_id,
    p_opponent_id,
    'pending',
    v_mode,
    v_diff,
    v_rounds,
    v_qpr,
    1,
    p_challenger_id,
    0,
    0,
    '[]'::jsonb,
    NOW()
  )
  RETURNING * INTO v_duel;

  RETURN to_jsonb(v_duel);
END;
$$;

-- 3. start_duel_round: beachtet v_duel.difficulty beim Ziehen neuer Fragen
CREATE OR REPLACE FUNCTION public.start_duel_round(
  p_duel_id UUID,
  p_user_id UUID,
  p_topic_id UUID DEFAULT NULL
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
  v_effective_topic_id UUID;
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
    v_topic_name := 'Rundreise (Zufall)';
    v_mode := 'mixed';
  ELSIF p_topic_id IS NOT NULL THEN
    v_effective_topic_id := p_topic_id;
    SELECT name INTO v_topic_name FROM public.topics WHERE id = p_topic_id;
    v_mode := 'single';
  ELSE
    v_effective_topic_id := NULL;
    v_topic_name := 'Gemischte Fragen';
    v_mode := 'mixed';
  END IF;

  v_pool := public.get_unplayed_questions(p_user_id, v_effective_topic_id, v_q_count, v_duel.difficulty);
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

-- 4. list_user_duels: liefert d.difficulty mit
CREATE OR REPLACE FUNCTION public.list_user_duels(p_user_id UUID)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_expired RECORD;
  v_result JSONB;
BEGIN
  FOR v_expired IN
    SELECT id FROM public.duels
    WHERE (challenger_id = p_user_id OR opponent_id = p_user_id)
      AND status = 'active'
      AND close_deadline_at IS NOT NULL
      AND close_deadline_at <= NOW()
  LOOP
    PERFORM public.finalize_expired_duel(v_expired.id);
  END LOOP;

  SELECT coalesce(jsonb_agg(row_to_json(sub) ORDER BY sub.sort_order ASC, sub.updated_at DESC), '[]'::jsonb)
  INTO v_result
  FROM (
    SELECT
      d.id,
      d.challenger_id,
      uc.name AS challenger_name,
      d.opponent_id,
      uo.name AS opponent_name,
      d.status,
      d.duel_mode,
      d.difficulty,
      d.total_rounds,
      d.questions_per_round,
      d.current_round,
      d.current_turn_user_id,
      d.challenger_score,
      d.opponent_score,
      d.challenger_completed_at,
      d.opponent_completed_at,
      d.last_activity_at,
      d.close_announced_at,
      d.close_announced_by,
      ua.name AS close_announced_by_name,
      d.close_deadline_at,
      d.forfeited_by,
      uf.name AS forfeited_by_name,
      public._duel_player_next_round(d, p_user_id) AS my_next_round,
      public._duel_player_next_round(
        d,
        CASE WHEN d.challenger_id = p_user_id THEN d.opponent_id ELSE d.challenger_id END
      ) AS opponent_next_round,
      d.rounds_json,
      d.created_at,
      d.updated_at,
      CASE
        WHEN d.status = 'active' AND d.close_deadline_at IS NOT NULL AND d.close_announced_by <> p_user_id THEN 0
        WHEN d.status = 'active' AND public._duel_player_next_round(d, p_user_id) IS NOT NULL THEN 1
        WHEN d.status = 'pending' AND d.opponent_id = p_user_id THEN 2
        WHEN d.status = 'active' THEN 3
        WHEN d.status = 'pending' THEN 4
        ELSE 5
      END AS sort_order
    FROM public.duels d
    JOIN public.users uc ON uc.id = d.challenger_id
    JOIN public.users uo ON uo.id = d.opponent_id
    LEFT JOIN public.users uf ON uf.id = d.forfeited_by
    LEFT JOIN public.users ua ON ua.id = d.close_announced_by
    WHERE d.challenger_id = p_user_id OR d.opponent_id = p_user_id
    ORDER BY sort_order ASC, d.updated_at DESC
    LIMIT 40
  ) sub;

  RETURN v_result;
END;
$$;

GRANT EXECUTE ON FUNCTION public.get_unplayed_questions(UUID, UUID, INTEGER, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.create_duel(UUID, UUID, TEXT, INTEGER, INTEGER, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.start_duel_round(UUID, UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.list_user_duels(UUID) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
