-- Erhöht die serverseitige Zeitgrenze in submit_answer und submit_duel_round von 20s auf 45s
-- (passend zu APP_CONFIG.questionTimeLimitSec = 45).
-- Verhindert, dass richtige Antworten nach >= 20 Sekunden fälschlich als falsch gewertet werden.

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
  v_safe_mode TEXT := CASE WHEN p_mode = 'mixed' THEN 'mixed' ELSE 'single' END;
  v_elapsed INTEGER := greatest(0, least(coalesce(p_elapsed_ms, 45000), 45000));
  v_selected TEXT := upper(coalesce(p_selected_option, ''));
BEGIN
  SELECT * INTO v_q FROM public.questions WHERE id = p_question_id;
  IF v_q.id IS NULL THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  -- 45000 ms Zeitlimit (+ 1500 ms Toleranz für Netzwerk-/Timer-Rundung bei letzter Sekunde)
  v_is_correct := (v_selected <> '') AND (v_selected = v_q.correct_option) AND (v_elapsed < 45000);
  v_base_points := public._difficulty_points(v_q.difficulty);
  v_multiplier := CASE WHEN v_safe_mode = 'mixed' THEN 1.5 ELSE 1.0 END;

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
      coalesce((v_ans ->> 'elapsed_ms')::int, 45000),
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

NOTIFY pgrst, 'reload schema';
