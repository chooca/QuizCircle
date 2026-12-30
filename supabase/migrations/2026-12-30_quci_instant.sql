-- Qu·Ci reagiert sofort ohne Wartezeit:
-- 1. Bei Herausforderung gegen Qu·Ci startet das Duell sofort (status = 'active').
-- 2. Sobald ein Spieler eine Duellrunde gegen Qu·Ci abschließt, spielt Qu·Ci sofort mit
--    und die Rückgabe enthält direkt die aktualisierten Punktestände / den Endstand.

BEGIN;

-- 1. create_duel: Bei Qu·Ci sofort auf 'active' setzen
CREATE OR REPLACE FUNCTION public.create_duel(
  p_challenger_id uuid,
  p_opponent_id uuid,
  p_duel_mode text DEFAULT 'custom'::text,
  p_total_rounds integer DEFAULT 3,
  p_questions_per_round integer DEFAULT 5,
  p_difficulty text DEFAULT NULL::text,
  p_recovery_code text DEFAULT NULL::text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_mode TEXT := lower(coalesce(p_duel_mode, 'custom'));
  v_diff TEXT := NULLIF(lower(trim(coalesce(p_difficulty, ''))), '');
  v_rounds INTEGER;
  v_qpr INTEGER;
  v_duel public.duels%ROWTYPE;
  v_bot_id UUID;
  v_initial_status TEXT := 'pending';
BEGIN
  PERFORM public._assert_player(p_challenger_id, p_recovery_code);

  IF p_challenger_id = p_opponent_id THEN
    RAISE EXCEPTION 'Du kannst dich nicht selbst herausfordern.';
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.users WHERE id = p_opponent_id) THEN
    RAISE EXCEPTION 'Gegenspieler nicht gefunden.';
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

  v_bot_id := public._quci_get_bot_id();
  IF v_bot_id IS NOT NULL AND p_opponent_id = v_bot_id THEN
    v_initial_status := 'active';
  END IF;

  INSERT INTO public.duels (
    challenger_id, opponent_id, status, duel_mode, difficulty,
    total_rounds, questions_per_round, current_round, current_turn_user_id,
    challenger_score, opponent_score, rounds_json, last_activity_at
  )
  VALUES (
    p_challenger_id, p_opponent_id, v_initial_status, v_mode, v_diff,
    v_rounds, v_qpr, 1, p_challenger_id,
    0, 0, '[]'::jsonb, NOW()
  )
  RETURNING * INTO v_duel;

  RETURN to_jsonb(v_duel);
END;
$function$;

-- 2. submit_duel_round: Gegen Qu·Ci direkt nach Rundenende sofort antworten lassen
CREATE OR REPLACE FUNCTION public.submit_duel_round(
  p_duel_id uuid,
  p_user_id uuid,
  p_round_number integer,
  p_answers jsonb,
  p_recovery_code text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_total_rounds INTEGER;
  v_rounds JSONB;
  v_round_idx INTEGER := -1;
  v_round JSONB;
  v_round_qids TEXT[];
  v_seen_qids TEXT[] := ARRAY[]::TEXT[];
  v_qid_text TEXT;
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
  v_bot_id UUID;
  i INTEGER;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  IF p_answers IS NULL OR jsonb_typeof(p_answers) <> 'array' THEN
    RAISE EXCEPTION 'Ungültiges Antwortformat.';
  END IF;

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

  SELECT coalesce(array_agg(x), ARRAY[]::TEXT[])
  INTO v_round_qids
  FROM jsonb_array_elements_text(coalesce(v_round -> 'question_ids', '[]'::jsonb)) AS x;

  IF jsonb_array_length(p_answers) > coalesce(array_length(v_round_qids, 1), 0) THEN
    RAISE EXCEPTION 'Zu viele Antworten für diese Duellrunde.';
  END IF;

  v_mode := coalesce(v_round ->> 'mode', 'mixed');
  v_topic_id := NULLIF(v_round ->> 'topic_id', '')::uuid;

  FOR v_ans IN SELECT * FROM jsonb_array_elements(p_answers) LOOP
    v_qid_text := coalesce(v_ans ->> 'question_id', '');
    IF v_qid_text = '' OR NOT (v_qid_text = ANY(v_round_qids)) THEN
      RAISE EXCEPTION 'Eine eingereichte Frage gehört nicht zu dieser Duellrunde.';
    END IF;
    IF v_qid_text = ANY(v_seen_qids) THEN
      RAISE EXCEPTION 'Doppelte Antwort für dieselbe Frage in einer Duellrunde nicht erlaubt.';
    END IF;
    v_seen_qids := array_append(v_seen_qids, v_qid_text);

    v_res := public._submit_answer_internal(
      p_user_id,
      v_qid_text::uuid,
      v_ans ->> 'selected_option',
      coalesce((v_ans ->> 'elapsed_ms')::int, 45000),
      v_mode,
      v_topic_id,
      p_duel_id,
      p_recovery_code,
      FALSE
    );
    v_total_points := v_total_points + coalesce((v_res ->> 'points_earned')::int, 0);
    v_results := v_results || jsonb_build_array(
      jsonb_build_object(
        'question_id', v_qid_text,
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
      VALUES (v_winner_id, 25, 'duel_bonus', NULL, p_duel_id, NOW())
      ON CONFLICT (duel_id) WHERE (mode = 'duel_bonus' AND duel_id IS NOT NULL) DO NOTHING;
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

  -- Wenn der Gegner Qu·Ci ist und das Duell noch läuft: sofort spielen lassen!
  v_bot_id := public._quci_get_bot_id();
  IF v_bot_id IS NOT NULL
     AND v_new_status = 'active'
     AND (v_duel.challenger_id = v_bot_id OR v_duel.opponent_id = v_bot_id)
  THEN
    PERFORM public._quci_play_duels();

    SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id;
    v_new_status := v_duel.status;
    v_new_challenger_score := v_duel.challenger_score;
    v_new_opponent_score := v_duel.opponent_score;
    v_my_next_round := public._duel_player_next_round(v_duel, p_user_id);
    v_opp_next_round := public._duel_player_next_round(
      v_duel,
      CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END
    );
    IF v_new_status = 'completed' THEN
      IF v_new_challenger_score > v_new_opponent_score THEN
        v_winner_id := v_duel.challenger_id;
      ELSIF v_new_opponent_score > v_new_challenger_score THEN
        v_winner_id := v_duel.opponent_id;
      ELSE
        v_winner_id := NULL;
      END IF;
    END IF;
  END IF;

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
$function$;

-- Sofort einmal anstoßen, falls schon ein Duell offen wartet
SELECT public._quci_play_duels();

COMMIT;
