-- =============================================================================
-- MIGRATION: Wählbare Duell-Modi
--   • custom  (Individuell): 3 Runden à 5 Fragen (Themen frei wählbar)
--   • random  (Rundreise):   3 Runden à 5 Fragen (Zufallsthemen, 1.5x Punkte)
--   • blitz   (Blitz-Duell): 1 Runde  à 8 Fragen (1 Thema auswählen)
--   • classic (Bestandsduelle): 4 Runden à 3 Fragen
-- =============================================================================

ALTER TABLE public.duels
  ADD COLUMN IF NOT EXISTS duel_mode TEXT NOT NULL DEFAULT 'classic',
  ADD COLUMN IF NOT EXISTS total_rounds INTEGER NOT NULL DEFAULT 4,
  ADD COLUMN IF NOT EXISTS questions_per_round INTEGER NOT NULL DEFAULT 3;

ALTER TABLE public.duels
  DROP CONSTRAINT IF EXISTS duels_duel_mode_check;
ALTER TABLE public.duels
  ADD CONSTRAINT duels_duel_mode_check
  CHECK (duel_mode IN ('classic', 'custom', 'random', 'blitz'));

-- 1. _duel_player_next_round: nutzt dynamisch total_rounds statt fix 4
CREATE OR REPLACE FUNCTION public._duel_player_next_round(
  p_duel public.duels,
  p_user_id UUID
)
RETURNS INTEGER
LANGUAGE plpgsql
IMMUTABLE
AS $$
DECLARE
  v_is_challenger BOOLEAN := (p_user_id = p_duel.challenger_id);
  v_rounds JSONB := coalesce(p_duel.rounds_json, '[]'::jsonb);
  v_total INTEGER := COALESCE(p_duel.total_rounds, 4);
  v_r INTEGER;
  v_idx INTEGER;
  v_round JSONB;
  v_ans JSONB;
BEGIN
  FOR v_r IN 1..v_total LOOP
    v_round := NULL;
    FOR v_idx IN 0..(jsonb_array_length(v_rounds) - 1) LOOP
      IF (v_rounds -> v_idx ->> 'round_number')::int = v_r THEN
        v_round := v_rounds -> v_idx;
        EXIT;
      END IF;
    END LOOP;

    IF v_round IS NULL THEN
      RETURN v_r;
    END IF;

    v_ans := CASE WHEN v_is_challenger THEN v_round -> 'challenger_answers' ELSE v_round -> 'opponent_answers' END;
    IF v_ans IS NULL OR jsonb_typeof(v_ans) <> 'array' THEN
      RETURN v_r;
    END IF;
  END LOOP;

  RETURN NULL;
END;
$$;

-- 2. create_duel: unterstützt duel_mode, total_rounds, questions_per_round
DROP FUNCTION IF EXISTS public.create_duel(UUID, UUID);

CREATE OR REPLACE FUNCTION public.create_duel(
  p_challenger_id UUID,
  p_opponent_id UUID,
  p_duel_mode TEXT DEFAULT 'custom',
  p_total_rounds INTEGER DEFAULT 3,
  p_questions_per_round INTEGER DEFAULT 5
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_mode TEXT := lower(coalesce(p_duel_mode, 'custom'));
  v_rounds INTEGER;
  v_qpr INTEGER;
  v_duel public.duels%ROWTYPE;
BEGIN
  IF p_challenger_id = p_opponent_id THEN
    RAISE EXCEPTION 'Du kannst dich nicht selbst herausfordern.';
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

-- 3. start_duel_round: dynamische Fragenanzahl & automatischer Zufallsmix bei Rundreise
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
      'pool_reset', FALSE,
      'questions', v_questions
    );
  END IF;

  -- Rundreise-Modus erzwingt Zufallsthemen (alle aktiven Kategorien, 1.5x Punkte)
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

  v_pool := public.get_unplayed_questions(p_user_id, v_effective_topic_id, v_q_count);
  v_questions := v_pool -> 'questions';
  v_pool_reset := coalesce((v_pool ->> 'pool_reset')::boolean, FALSE);

  SELECT coalesce(jsonb_agg(q ->> 'id'), '[]'::jsonb)
  INTO v_question_ids
  FROM jsonb_array_elements(v_questions) AS q;

  IF jsonb_array_length(v_question_ids) < v_q_count THEN
    RAISE EXCEPTION 'Zu wenige Fragen in dieser Kategorie (mind. % benötigt).', v_q_count;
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
    'pool_reset', v_pool_reset,
    'questions', v_questions
  );
END;
$$;

-- 4. submit_duel_round: dynamisches total_rounds
CREATE OR REPLACE FUNCTION public.submit_duel_round(
  p_duel_id UUID,
  p_user_id UUID,
  p_round_number INTEGER,
  p_answers JSONB
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_total_rounds INTEGER;
  v_rounds JSONB;
  v_round_idx INTEGER := -1;
  v_round JSONB;
  v_mode TEXT;
  v_topic_id UUID;
  v_ans JSONB;
  v_res JSONB;
  v_results JSONB := '[]'::jsonb;
  v_total_points INTEGER := 0;
  v_is_challenger BOOLEAN;
  v_new_challenger_score INTEGER;
  v_new_opponent_score INTEGER;
  v_my_next_round INTEGER;
  v_opp_next_round INTEGER;
  v_new_status TEXT := 'active';
  v_winner_id UUID := NULL;
  v_new_turn UUID := NULL;
  v_new_round_num INTEGER;
  v_challenger_done_at TIMESTAMPTZ;
  v_opponent_done_at TIMESTAMPTZ;
  v_close_announced_at TIMESTAMPTZ;
  v_close_announced_by UUID;
  v_close_deadline_at TIMESTAMPTZ;
  i INTEGER;
BEGIN
  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RAISE EXCEPTION 'Dieses Duell ist bereits abgeschlossen oder wurde aufgegeben.';
  END IF;

  v_total_rounds := COALESCE(v_duel.total_rounds, 4);
  v_is_challenger := (p_user_id = v_duel.challenger_id);
  IF NOT v_is_challenger AND p_user_id <> v_duel.opponent_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  v_rounds := coalesce(v_duel.rounds_json, '[]'::jsonb);
  FOR i IN 0..(jsonb_array_length(v_rounds) - 1) LOOP
    IF (v_rounds -> i ->> 'round_number')::int = p_round_number THEN
      v_round_idx := i;
      v_round := v_rounds -> i;
      EXIT;
    END IF;
  END LOOP;

  IF v_round_idx < 0 THEN
    RAISE EXCEPTION 'Duellrunde nicht gefunden.';
  END IF;

  IF v_is_challenger AND jsonb_typeof(v_round -> 'challenger_answers') = 'array' THEN
    RAISE EXCEPTION 'Du hast diese Runde bereits gespielt.';
  END IF;
  IF NOT v_is_challenger AND jsonb_typeof(v_round -> 'opponent_answers') = 'array' THEN
    RAISE EXCEPTION 'Du hast diese Runde bereits gespielt.';
  END IF;

  v_mode := coalesce(v_round ->> 'mode', 'mixed');
  v_topic_id := NULLIF(v_round ->> 'topic_id', '')::uuid;

  FOR v_ans IN SELECT * FROM jsonb_array_elements(coalesce(p_answers, '[]'::jsonb)) LOOP
    v_res := public.submit_answer(
      p_user_id,
      (v_ans ->> 'question_id')::uuid,
      v_ans ->> 'selected_option',
      coalesce((v_ans ->> 'elapsed_ms')::int, 20000),
      v_mode,
      v_topic_id,
      p_duel_id
    );
    v_total_points := v_total_points + coalesce((v_res ->> 'points_earned')::int, 0);
    v_results := v_results || jsonb_build_array(
      jsonb_build_object(
        'question_id', v_ans ->> 'question_id',
        'selected_option', v_ans ->> 'selected_option',
        'is_correct', v_res -> 'is_correct',
        'correct_option', v_res -> 'correct_option',
        'explanation', v_res -> 'explanation',
        'points_earned', v_res -> 'points_earned',
        'speed_bonus', v_res -> 'speed_bonus'
      )
    );
  END LOOP;

  IF v_is_challenger THEN
    v_round := jsonb_set(v_round, '{challenger_answers}', v_results);
    v_round := jsonb_set(v_round, '{challenger_points}', to_jsonb(v_total_points));
    v_new_challenger_score := v_duel.challenger_score + v_total_points;
    v_new_opponent_score := v_duel.opponent_score;
  ELSE
    v_round := jsonb_set(v_round, '{opponent_answers}', v_results);
    v_round := jsonb_set(v_round, '{opponent_points}', to_jsonb(v_total_points));
    v_new_challenger_score := v_duel.challenger_score;
    v_new_opponent_score := v_duel.opponent_score + v_total_points;
  END IF;

  v_rounds := jsonb_set(v_rounds, ARRAY[v_round_idx::text], v_round);
  v_duel.rounds_json := v_rounds;

  v_my_next_round := public._duel_player_next_round(v_duel, p_user_id);
  v_opp_next_round := public._duel_player_next_round(
    v_duel,
    CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END
  );

  v_challenger_done_at := v_duel.challenger_completed_at;
  v_opponent_done_at := v_duel.opponent_completed_at;
  IF v_is_challenger AND v_my_next_round IS NULL AND v_challenger_done_at IS NULL THEN
    v_challenger_done_at := NOW();
  END IF;
  IF NOT v_is_challenger AND v_my_next_round IS NULL AND v_opponent_done_at IS NULL THEN
    v_opponent_done_at := NOW();
  END IF;

  v_close_announced_at := v_duel.close_announced_at;
  v_close_announced_by := v_duel.close_announced_by;
  v_close_deadline_at := v_duel.close_deadline_at;

  IF v_my_next_round IS NULL AND v_opp_next_round IS NULL THEN
    v_new_status := 'completed';
    v_new_round_num := v_total_rounds;
    v_new_turn := NULL;
    v_close_announced_at := NULL;
    v_close_announced_by := NULL;
    v_close_deadline_at := NULL;

    IF v_new_challenger_score > v_new_opponent_score THEN
      v_winner_id := v_duel.challenger_id;
    ELSIF v_new_opponent_score > v_new_challenger_score THEN
      v_winner_id := v_duel.opponent_id;
    END IF;

    IF v_winner_id IS NOT NULL THEN
      INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
      VALUES (v_winner_id, 25, 'duel_bonus', NULL, p_duel_id, NOW());
    END IF;
  ELSE
    v_new_round_num := LEAST(v_total_rounds, GREATEST(COALESCE(v_my_next_round, v_total_rounds), COALESCE(v_opp_next_round, v_total_rounds)));
    IF v_my_next_round IS NULL THEN
      v_new_turn := CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END;
    ELSE
      v_new_turn := p_user_id;
    END IF;
  END IF;

  UPDATE public.duels
  SET rounds_json = v_rounds,
      challenger_score = v_new_challenger_score,
      opponent_score = v_new_opponent_score,
      challenger_completed_at = v_challenger_done_at,
      opponent_completed_at = v_opponent_done_at,
      current_round = v_new_round_num,
      current_turn_user_id = v_new_turn,
      status = v_new_status,
      last_activity_at = NOW(),
      close_announced_at = v_close_announced_at,
      close_announced_by = v_close_announced_by,
      close_deadline_at = v_close_deadline_at,
      updated_at = NOW()
  WHERE id = v_duel.id;

  RETURN jsonb_build_object(
    'round_points', v_total_points,
    'results', v_results,
    'status', v_new_status,
    'winner_id', v_winner_id,
    'challenger_score', v_new_challenger_score,
    'opponent_score', v_new_opponent_score,
    'next_round', v_my_next_round,
    'opponent_done', (v_opp_next_round IS NULL)
  );
END;
$$;

-- 5. list_user_duels: liefert duel_mode, total_rounds, questions_per_round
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

GRANT EXECUTE ON FUNCTION public.create_duel(UUID, UUID, TEXT, INTEGER, INTEGER) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.start_duel_round(UUID, UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_duel_round(UUID, UUID, INTEGER, JSONB) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.list_user_duels(UUID) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
