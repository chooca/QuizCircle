-- Anti-Wiederholung für Qu·Ci-Duellrunden in _quci_play_duels()
-- Verhindert, dass Qu·Ci Fragen wählt, die der menschliche Gegner bereits gespielt hat
-- (user_question_history) oder die bereits in einer früheren Runde desselben Duells vorkamen.

BEGIN;

CREATE OR REPLACE FUNCTION public._quci_play_duels()
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_bot_id UUID;
  v_duel public.duels%ROWTYPE;
  v_total_rounds INTEGER;
  v_qpr INTEGER;
  v_next_round INTEGER;
  v_rounds JSONB;
  v_round_idx INTEGER;
  v_round JSONB;
  v_is_challenger BOOLEAN;
  v_human_id UUID;
  v_mode TEXT;
  v_topic_id UUID;
  v_topic_name TEXT;
  v_standard_ids UUID[];
  v_selected_topic_ids UUID[];
  v_duel_used_ids UUID[];
  v_duel_used_topic_ids UUID[];
  v_qids TEXT[];
  v_qid_text TEXT;
  v_q public.questions%ROWTYPE;
  v_correct_prob NUMERIC;
  v_is_correct BOOLEAN;
  v_selected_opt TEXT;
  v_wrong_opts TEXT[];
  v_elapsed_ms INTEGER;
  v_base_points INTEGER;
  v_multiplier NUMERIC;
  v_speed_bonus INTEGER;
  v_points_earned INTEGER;
  v_round_points INTEGER;
  v_results JSONB;
  v_new_challenger_score INTEGER;
  v_new_opponent_score INTEGER;
  v_my_next_round INTEGER;
  v_opp_next_round INTEGER;
  v_new_status TEXT;
  v_winner_id UUID;
  v_new_turn UUID;
  v_new_round_num INTEGER;
  v_challenger_done_at TIMESTAMPTZ;
  v_opponent_done_at TIMESTAMPTZ;
  v_actions INTEGER := 0;
  i INTEGER;
BEGIN
  -- Bewusst p_require_enabled = FALSE: laufende & manuell gestartete Duelle sollen immer regulär fertigspielbar sein!
  v_bot_id := public._quci_get_bot_id(FALSE);
  IF v_bot_id IS NULL THEN
    RETURN 0;
  END IF;

  UPDATE public.users SET last_active_at = NOW() WHERE id = v_bot_id;

  -- Offene manuelle Herausforderungen an Qu·Ci automatisch annehmen
  UPDATE public.duels
  SET status = 'active',
      current_turn_user_id = challenger_id,
      last_activity_at = NOW(),
      updated_at = NOW()
  WHERE opponent_id = v_bot_id
    AND status = 'pending';

  GET DIAGNOSTICS v_actions = ROW_COUNT;

  SELECT array_agg(id) INTO v_standard_ids
  FROM public.topics
  WHERE is_active = TRUE AND is_special = FALSE;

  FOR v_duel IN
    SELECT *
    FROM public.duels
    WHERE status = 'active'
      AND (challenger_id = v_bot_id OR opponent_id = v_bot_id)
    ORDER BY updated_at ASC
  LOOP
    v_is_challenger := (v_duel.challenger_id = v_bot_id);
    v_human_id := CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END;
    v_total_rounds := COALESCE(v_duel.total_rounds, 3);
    v_qpr := COALESCE(v_duel.questions_per_round, 5);
    v_next_round := public._duel_player_next_round(v_duel, v_bot_id);

    IF v_next_round IS NULL THEN
      CONTINUE;
    END IF;

    v_rounds := COALESCE(v_duel.rounds_json, '[]'::jsonb);
    v_round_idx := -1;
    v_round := NULL;

    FOR i IN 0..(jsonb_array_length(v_rounds) - 1) LOOP
      IF (v_rounds -> i ->> 'round_number')::int = v_next_round THEN
        v_round_idx := i;
        v_round := v_rounds -> i;
        EXIT;
      END IF;
    END LOOP;

    IF v_round_idx < 0 THEN
      -- Bereits in diesem Duell genutzte Fragen und Themen sammeln
      SELECT COALESCE(array_agg(DISTINCT qid::uuid), ARRAY[]::UUID[])
      INTO v_duel_used_ids
      FROM jsonb_array_elements(v_rounds) AS r
      CROSS JOIN LATERAL jsonb_array_elements_text(COALESCE(r -> 'question_ids', '[]'::jsonb)) AS qid
      WHERE qid ~ '^[0-9a-fA-F-]{36}$';

      SELECT COALESCE(array_agg(DISTINCT (r ->> 'topic_id')::uuid), ARRAY[]::UUID[])
      INTO v_duel_used_topic_ids
      FROM jsonb_array_elements(v_rounds) AS r
      WHERE COALESCE(r ->> 'topic_id', '') ~ '^[0-9a-fA-F-]{36}$';

      IF v_duel.duel_mode = 'random' THEN
        v_mode := 'mixed';
        v_topic_id := NULL;
        v_selected_topic_ids := v_standard_ids;
        v_topic_name := 'Rundreise (Standard)';
      ELSE
        SELECT t.id, t.name INTO v_topic_id, v_topic_name
        FROM public.topics t
        WHERE t.is_active = TRUE
          AND (
            SELECT COUNT(*) FROM public.questions q
            WHERE q.topic_id = t.id
              AND (v_duel.difficulty IS NULL OR q.difficulty = v_duel.difficulty)
          ) >= v_qpr
        ORDER BY
          CASE WHEN t.id = ANY(v_duel_used_topic_ids) THEN 1 ELSE 0 END ASC,
          CASE
            WHEN (
              SELECT COUNT(*)
              FROM public.questions q
              WHERE q.topic_id = t.id
                AND (v_duel.difficulty IS NULL OR q.difficulty = v_duel.difficulty)
                AND NOT (q.id = ANY(v_duel_used_ids))
                AND NOT EXISTS (
                  SELECT 1
                  FROM public.user_question_history uqh
                  WHERE uqh.user_id = v_human_id
                    AND uqh.question_id = q.id
                )
            ) >= v_qpr THEN 0
            ELSE 1
          END ASC,
          random()
        LIMIT 1;

        IF v_topic_id IS NULL THEN
          CONTINUE;
        END IF;
        v_mode := 'single';
        v_selected_topic_ids := NULL;
      END IF;

      -- Anti-Wiederholung: bevorzugt Fragen, die weder in diesem Duell genutzt wurden
      -- noch in der user_question_history des menschlichen Gegners stehen.
      SELECT ARRAY_AGG(sub.id::text)
      INTO v_qids
      FROM (
        SELECT q.id
        FROM public.questions q
        WHERE (
            (v_topic_id IS NOT NULL AND q.topic_id = v_topic_id)
            OR (v_topic_id IS NULL AND q.topic_id = ANY(v_selected_topic_ids))
          )
          AND (v_duel.difficulty IS NULL OR q.difficulty = v_duel.difficulty)
        ORDER BY
          CASE
            WHEN q.id = ANY(v_duel_used_ids) THEN 2
            WHEN EXISTS (
              SELECT 1
              FROM public.user_question_history uqh
              WHERE uqh.user_id = v_human_id
                AND uqh.question_id = q.id
            ) THEN 1
            ELSE 0
          END ASC,
          random()
        LIMIT v_qpr
      ) sub;

      IF COALESCE(array_length(v_qids, 1), 0) < v_qpr THEN
        CONTINUE;
      END IF;

      v_round := jsonb_build_object(
        'round_number', v_next_round,
        'picker_id', v_bot_id,
        'topic_id', v_topic_id,
        'topic_ids', CASE WHEN v_selected_topic_ids IS NOT NULL THEN to_jsonb(v_selected_topic_ids) ELSE NULL END,
        'topic_name', v_topic_name,
        'mode', v_mode,
        'question_ids', to_jsonb(v_qids),
        'challenger_answers', NULL,
        'opponent_answers', NULL,
        'challenger_points', 0,
        'opponent_points', 0
      );
      v_rounds := v_rounds || jsonb_build_array(v_round);
      v_round_idx := jsonb_array_length(v_rounds) - 1;
    ELSE
      v_mode := COALESCE(v_round ->> 'mode', 'mixed');
      SELECT COALESCE(array_agg(x), ARRAY[]::TEXT[])
      INTO v_qids
      FROM jsonb_array_elements_text(COALESCE(v_round -> 'question_ids', '[]'::jsonb)) AS x;
    END IF;

    v_multiplier := CASE
      WHEN v_mode = 'mixed' THEN 1.5
      WHEN v_mode = 'mixed_8' THEN 1.2
      ELSE 1.0
    END;

    v_results := '[]'::jsonb;
    v_round_points := 0;

    FOREACH v_qid_text IN ARRAY v_qids LOOP
      SELECT * INTO v_q FROM public.questions WHERE id = v_qid_text::uuid;
      IF v_q.id IS NULL THEN
        CONTINUE;
      END IF;

      v_correct_prob := CASE v_q.difficulty
        WHEN 'easy' THEN 0.75
        WHEN 'medium' THEN 0.58
        ELSE 0.40
      END;

      v_is_correct := (random() < v_correct_prob);
      IF v_is_correct THEN
        v_selected_opt := v_q.correct_option;
      ELSE
        SELECT ARRAY_AGG(o) INTO v_wrong_opts
        FROM unnest(ARRAY['A', 'B', 'C', 'D']) AS o
        WHERE o <> v_q.correct_option;
        v_selected_opt := v_wrong_opts[1 + floor(random() * 3)::int];
      END IF;

      v_elapsed_ms := CASE v_q.difficulty
        WHEN 'easy' THEN 7000 + floor(random() * 9000)::int
        WHEN 'medium' THEN 11000 + floor(random() * 13000)::int
        ELSE 16000 + floor(random() * 18000)::int
      END;

      v_base_points := public._difficulty_points(v_q.difficulty);
      v_speed_bonus := 0;
      v_points_earned := 0;

      IF v_is_correct THEN
        IF v_elapsed_ms < 10500 THEN
          v_speed_bonus := GREATEST(1, LEAST(5, CEIL((10500 - v_elapsed_ms) / 2000.0)::int));
        END IF;
        v_points_earned := round(v_base_points * v_multiplier)::int + v_speed_bonus;
      END IF;

      v_round_points := v_round_points + v_points_earned;

      v_results := v_results || jsonb_build_array(
        jsonb_build_object(
          'question_id', v_qid_text,
          'selected_option', v_selected_opt,
          'is_correct', v_is_correct,
          'correct_option', v_q.correct_option,
          'explanation', v_q.explanation,
          'points_earned', v_points_earned,
          'speed_bonus', v_speed_bonus
        )
      );
    END LOOP;

    IF v_is_challenger THEN
      v_round := jsonb_set(v_round, '{challenger_answers}', v_results);
      v_round := jsonb_set(v_round, '{challenger_points}', to_jsonb(v_round_points));
      v_new_challenger_score := v_duel.challenger_score + v_round_points;
      v_new_opponent_score := v_duel.opponent_score;
    ELSE
      v_round := jsonb_set(v_round, '{opponent_answers}', v_results);
      v_round := jsonb_set(v_round, '{opponent_points}', to_jsonb(v_round_points));
      v_new_challenger_score := v_duel.challenger_score;
      v_new_opponent_score := v_duel.opponent_score + v_round_points;
    END IF;

    v_rounds := jsonb_set(v_rounds, ARRAY[v_round_idx::text], v_round);
    v_duel.rounds_json := v_rounds;

    v_my_next_round := public._duel_player_next_round(v_duel, v_bot_id);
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

    v_new_status := 'active';
    v_winner_id := NULL;
    v_new_turn := NULL;

    IF v_my_next_round IS NULL AND v_opp_next_round IS NULL THEN
      v_new_status := 'completed';
      v_new_round_num := v_total_rounds;

      IF v_new_challenger_score > v_new_opponent_score THEN
        v_winner_id := v_duel.challenger_id;
      ELSIF v_new_opponent_score > v_new_challenger_score THEN
        v_winner_id := v_duel.opponent_id;
      END IF;

      IF v_winner_id IS NOT NULL AND v_winner_id <> v_bot_id THEN
        INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
        VALUES (v_winner_id, 25, 'duel_bonus', NULL, v_duel.id, NOW())
        ON CONFLICT (duel_id) WHERE (mode = 'duel_bonus' AND duel_id IS NOT NULL) DO NOTHING;
      END IF;
    ELSE
      v_new_round_num := LEAST(
        v_total_rounds,
        GREATEST(COALESCE(v_my_next_round, v_total_rounds), COALESCE(v_opp_next_round, v_total_rounds))
      );
      IF v_my_next_round IS NULL THEN
        v_new_turn := CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END;
      ELSE
        v_new_turn := v_bot_id;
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
        updated_at = NOW()
    WHERE id = v_duel.id;

    v_actions := v_actions + 1;
  END LOOP;

  RETURN v_actions;
END;
$function$;

REVOKE ALL ON FUNCTION public._quci_play_duels() FROM PUBLIC, anon, authenticated;

COMMIT;
