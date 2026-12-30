-- Sicherheits- & Stabilitäts-Audit (30.12.2026):
-- 1. Festen search_path für _normalize_recovery_code & _format_recovery_code setzen (Supabase Advisor WARN).
-- 2. mark_question_issued & use_time_joker: Duell-Teilnahme & aktiven Status prüfen, wenn p_duel_id gesetzt ist.
-- 3. submit_duel_round:
--    a) exakt alle Fragen der Runde verlangen (keine unvollständige Rundenabgabe).
--    b) serverseitig gelockte selected_option aus _submit_answer_internal in v_results speichern.

BEGIN;

-- 1. Fix search_path warnings
CREATE OR REPLACE FUNCTION public._normalize_recovery_code(p_code text)
RETURNS text
LANGUAGE sql
IMMUTABLE
SET search_path TO 'public', 'extensions'
AS $function$
  SELECT upper(regexp_replace(coalesce(p_code, ''), '[^A-Za-z0-9]', '', 'g'));
$function$;

CREATE OR REPLACE FUNCTION public._format_recovery_code(p_code text)
RETURNS text
LANGUAGE plpgsql
IMMUTABLE
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_norm TEXT := public._normalize_recovery_code(p_code);
BEGIN
  IF length(v_norm) = 12 THEN
    RETURN substr(v_norm, 1, 4) || '-' || substr(v_norm, 5, 4) || '-' || substr(v_norm, 9, 4);
  ELSIF length(v_norm) = 8 THEN
    RETURN substr(v_norm, 1, 4) || '-' || substr(v_norm, 5, 4);
  END IF;
  RETURN upper(trim(coalesce(p_code, '')));
END;
$function$;

-- 2. mark_question_issued: Duell-Zugehörigkeit prüfen
CREATE OR REPLACE FUNCTION public.mark_question_issued(
  p_user_id uuid,
  p_question_id uuid,
  p_recovery_code text,
  p_duel_id uuid DEFAULT NULL::uuid,
  p_mode text DEFAULT 'single'::text
)
RETURNS timestamp with time zone
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_issued_at TIMESTAMPTZ;
  v_duel public.duels%ROWTYPE;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  IF NOT EXISTS (SELECT 1 FROM public.questions WHERE id = p_question_id) THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  IF p_duel_id IS NULL THEN
    INSERT INTO public.question_attempts (user_id, question_id, duel_id, mode, issued_at)
    VALUES (p_user_id, p_question_id, NULL, v_safe_mode, NOW())
    ON CONFLICT (user_id, question_id) WHERE (duel_id IS NULL AND answered_at IS NULL)
    DO NOTHING;

    SELECT issued_at INTO v_issued_at
    FROM public.question_attempts
    WHERE user_id = p_user_id AND question_id = p_question_id AND duel_id IS NULL AND answered_at IS NULL
    LIMIT 1;
  ELSE
    SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id;
    IF v_duel.id IS NULL THEN
      RAISE EXCEPTION 'Duell nicht gefunden.';
    END IF;
    IF v_duel.status <> 'active' THEN
      RAISE EXCEPTION 'Dieses Duell ist nicht mehr aktiv.';
    END IF;
    IF p_user_id <> v_duel.challenger_id AND p_user_id <> v_duel.opponent_id THEN
      RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
    END IF;

    INSERT INTO public.question_attempts (user_id, question_id, duel_id, mode, issued_at)
    VALUES (p_user_id, p_question_id, p_duel_id, v_safe_mode, NOW())
    ON CONFLICT (user_id, question_id, duel_id) WHERE (duel_id IS NOT NULL AND answered_at IS NULL)
    DO NOTHING;

    SELECT issued_at INTO v_issued_at
    FROM public.question_attempts
    WHERE user_id = p_user_id AND question_id = p_question_id AND duel_id = p_duel_id AND answered_at IS NULL
    LIMIT 1;
  END IF;

  RETURN coalesce(v_issued_at, NOW());
END;
$function$;

-- 3. use_time_joker: Duell-Zugehörigkeit & Frage-Existenz prüfen
CREATE OR REPLACE FUNCTION public.use_time_joker(
  p_user_id UUID,
  p_question_id UUID,
  p_recovery_code TEXT,
  p_duel_id UUID DEFAULT NULL::uuid,
  p_mode TEXT DEFAULT 'single'::text
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_duel public.duels%ROWTYPE;
  v_attempt public.question_attempts%ROWTYPE;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
  v_new_count INTEGER;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);
  PERFORM public._settle_daily_jokers();

  IF NOT EXISTS (SELECT 1 FROM public.questions WHERE id = p_question_id) THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  IF p_duel_id IS NOT NULL THEN
    SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id;
    IF v_duel.id IS NULL THEN
      RAISE EXCEPTION 'Duell nicht gefunden.';
    END IF;
    IF v_duel.status <> 'active' THEN
      RAISE EXCEPTION 'Dieses Duell ist nicht mehr aktiv.';
    END IF;
    IF p_user_id <> v_duel.challenger_id AND p_user_id <> v_duel.opponent_id THEN
      RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
    END IF;
  END IF;

  SELECT * INTO v_user FROM public.users WHERE id = p_user_id FOR UPDATE;
  IF COALESCE(v_user.time_jokers, 0) <= 0 THEN
    RAISE EXCEPTION 'Du hast aktuell keine Zeitjoker mehr.';
  END IF;

  IF p_duel_id IS NULL THEN
    INSERT INTO public.question_attempts (user_id, question_id, duel_id, mode, issued_at)
    VALUES (p_user_id, p_question_id, NULL, v_safe_mode, NOW())
    ON CONFLICT (user_id, question_id) WHERE (duel_id IS NULL AND answered_at IS NULL)
    DO NOTHING;
  ELSE
    INSERT INTO public.question_attempts (user_id, question_id, duel_id, mode, issued_at)
    VALUES (p_user_id, p_question_id, p_duel_id, v_safe_mode, NOW())
    ON CONFLICT (user_id, question_id, duel_id) WHERE (duel_id IS NOT NULL AND answered_at IS NULL)
    DO NOTHING;
  END IF;

  SELECT * INTO v_attempt
  FROM public.question_attempts
  WHERE user_id = p_user_id
    AND question_id = p_question_id
    AND (
      (p_duel_id IS NULL AND duel_id IS NULL)
      OR (p_duel_id IS NOT NULL AND duel_id = p_duel_id)
    )
  ORDER BY issued_at DESC
  LIMIT 1
  FOR UPDATE;

  IF v_attempt.id IS NULL THEN
    RAISE EXCEPTION 'Frageversuch nicht gefunden.';
  END IF;

  IF v_attempt.answered_at IS NOT NULL THEN
    RAISE EXCEPTION 'Diese Frage wurde bereits beantwortet.';
  END IF;

  IF COALESCE(v_attempt.time_joker_used, FALSE) THEN
    RAISE EXCEPTION 'Für diese Frage wurde bereits ein Zeitjoker eingesetzt.';
  END IF;

  UPDATE public.question_attempts
  SET time_joker_used = TRUE
  WHERE id = v_attempt.id;

  v_new_count := GREATEST(0, COALESCE(v_user.time_jokers, 0) - 1);

  UPDATE public.users
  SET time_jokers = v_new_count,
      last_active_at = NOW()
  WHERE id = p_user_id;

  RETURN jsonb_build_object(
    'success', TRUE,
    'bonus_seconds', 20,
    'time_jokers_left', v_new_count,
    'max_jokers', 10
  );
END;
$function$;

-- 4. submit_duel_round: exakt alle Fragen der Runde verlangen & serverseitig gelockte Antwort speichern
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
  v_expected_count INTEGER := 0;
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

  v_expected_count := coalesce(array_length(v_round_qids, 1), 0);
  IF v_expected_count <= 0 THEN
    RAISE EXCEPTION 'Diese Duellrunde enthält keine gültigen Fragen.';
  END IF;

  IF jsonb_array_length(p_answers) <> v_expected_count THEN
    RAISE EXCEPTION 'Diese Duellrunde erfordert exakt % Antworten.', v_expected_count;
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
        'selected_option', COALESCE(v_res ->> 'selected_option', ''),
        'is_correct', v_res -> 'is_correct',
        'correct_option', v_res -> 'correct_option',
        'explanation', v_res -> 'explanation',
        'points_earned', v_res -> 'points_earned',
        'speed_bonus', v_res -> 'speed_bonus'
      )
    );
  END LOOP;

  IF coalesce(array_length(v_seen_qids, 1), 0) <> v_expected_count THEN
    RAISE EXCEPTION 'Es müssen exakt alle % Fragen dieser Duellrunde beantwortet werden.', v_expected_count;
  END IF;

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

COMMIT;
