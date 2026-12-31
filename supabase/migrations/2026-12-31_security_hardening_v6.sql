-- Security- & Logik-Hardening v6 (Audit-Fix-Paket):
-- 1. Anti-Cheat: list_user_duels blendet gegnerische Lösungen (correct_option, explanation, selected_option, question_ids)
--    für Runden aus, die der aufrufende Spieler noch nicht selbst abgeschlossen hat.
-- 2. Anti-Cheat: _submit_answer_internal prüft bei Solo-Modus 'mixed' serverseitig topics.is_special = FALSE
--    und verwendet den serverseitig beim Ausgeben gespeicherten Modus (v_attempt.mode).
-- 3. Anti-Cheat: submit_daily_challenge verlangt question_attempts vom heutigen Tag (Europe/Berlin).
-- 4. Logik: submit_duel_round vergibt +25 duel_bonus nur an menschliche Spieler (nicht an Bots);
--    accept_duel startet Qu·Ci sofort, wenn ein Spieler eine Qu·Ci-Einladung annimmt.
-- 5. DSGVO & Stabilität: _perform_user_deletion schützt Bot-Accounts vor Löschung, anonymisiert
--    player_hearts.sender_name auf 'Spieler ausgetreten' und löscht eigenes Feedback des Spielers.
-- 6. Defense-in-Depth: REVOKE ALL auf allen public-Tabellen für anon/authenticated sowie
--    REVOKE EXECUTE FROM PUBLIC auf allen Funktionen im public-Schema.

BEGIN;

-- 1. list_user_duels: gegnerische Antworten & Lösungen für noch ungespielte Runden maskieren
CREATE OR REPLACE FUNCTION public.list_user_duels(p_user_id uuid, p_recovery_code text)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_expired RECORD;
  v_result JSONB;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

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
      coalesce(uc.name, 'Spieler ausgetreten') AS challenger_name,
      d.opponent_id,
      coalesce(uo.name, 'Spieler ausgetreten') AS opponent_name,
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
      CASE
        WHEN uf.name IS NOT NULL THEN uf.name
        WHEN d.status = 'aborted' AND (d.challenger_id IS NULL OR d.opponent_id IS NULL) THEN 'Spieler ausgetreten'
        ELSE NULL
      END AS forfeited_by_name,
      public._duel_player_next_round(d, p_user_id) AS my_next_round,
      public._duel_player_next_round(
        d,
        CASE WHEN d.challenger_id = p_user_id THEN d.opponent_id ELSE d.challenger_id END
      ) AS opponent_next_round,
      -- Bereinigtes rounds_json: keine geleakten Lösungen/Frage-IDs für noch ungespielte Runden
      COALESCE(
        (
          SELECT jsonb_agg(
            CASE
              WHEN d.status = 'completed'
                OR (d.challenger_id = p_user_id AND jsonb_typeof(r -> 'challenger_answers') = 'array')
                OR (d.opponent_id = p_user_id AND jsonb_typeof(r -> 'opponent_answers') = 'array')
              THEN r
              ELSE jsonb_build_object(
                'round_number', r -> 'round_number',
                'picker_id', r -> 'picker_id',
                'topic_id', r -> 'topic_id',
                'topic_name', r -> 'topic_name',
                'mode', r -> 'mode',
                'question_ids', '[]'::jsonb,
                'challenger_answers', CASE
                  WHEN d.challenger_id = p_user_id THEN r -> 'challenger_answers'
                  WHEN jsonb_typeof(r -> 'challenger_answers') = 'array' THEN (
                    SELECT COALESCE(jsonb_agg(jsonb_build_object('answered', TRUE)), '[]'::jsonb)
                    FROM jsonb_array_elements(r -> 'challenger_answers')
                  )
                  ELSE NULL
                END,
                'opponent_answers', CASE
                  WHEN d.opponent_id = p_user_id THEN r -> 'opponent_answers'
                  WHEN jsonb_typeof(r -> 'opponent_answers') = 'array' THEN (
                    SELECT COALESCE(jsonb_agg(jsonb_build_object('answered', TRUE)), '[]'::jsonb)
                    FROM jsonb_array_elements(r -> 'opponent_answers')
                  )
                  ELSE NULL
                END,
                'challenger_points', COALESCE(r -> 'challenger_points', '0'::jsonb),
                'opponent_points', COALESCE(r -> 'opponent_points', '0'::jsonb)
              )
            END
            ORDER BY COALESCE((r ->> 'round_number')::int, 0) ASC
          )
          FROM jsonb_array_elements(COALESCE(d.rounds_json, '[]'::jsonb)) AS r
        ),
        '[]'::jsonb
      ) AS rounds_json,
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
    LEFT JOIN public.users uc ON uc.id = d.challenger_id
    LEFT JOIN public.users uo ON uo.id = d.opponent_id
    LEFT JOIN public.users uf ON uf.id = d.forfeited_by
    LEFT JOIN public.users ua ON ua.id = d.close_announced_by
    WHERE d.challenger_id = p_user_id OR d.opponent_id = p_user_id
    ORDER BY sort_order ASC, d.updated_at DESC
    LIMIT 40
  ) sub;

  RETURN v_result;
END;
$function$;

-- 2. _submit_answer_internal: serverseitigen Modus (v_attempt.mode) & Standardthemen-Pflicht bei 'mixed' erzwingen
CREATE OR REPLACE FUNCTION public._submit_answer_internal(
  p_user_id uuid,
  p_question_id uuid,
  p_selected_option text,
  p_elapsed_ms integer,
  p_mode text,
  p_topic_id uuid DEFAULT NULL::uuid,
  p_duel_id uuid DEFAULT NULL::uuid,
  p_recovery_code text DEFAULT NULL::text,
  p_mixed_difficulty boolean DEFAULT false
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_q public.questions%ROWTYPE;
  v_topic_is_special BOOLEAN := FALSE;
  v_attempt public.question_attempts%ROWTYPE;
  v_already_answered BOOLEAN := FALSE;
  v_is_correct BOOLEAN;
  v_base_points INTEGER;
  v_multiplier NUMERIC;
  v_speed_bonus INTEGER := 0;
  v_points_earned INTEGER := 0;
  v_streak_eligible BOOLEAN := FALSE;
  v_streak_current INTEGER := 0;
  v_streak_points INTEGER := 0;
  v_streak_best INTEGER := 0;
  v_streak_count INTEGER := 0;
  v_streak_bonus INTEGER := 0;
  v_streak_triggered BOOLEAN := FALSE;
  v_streak_progress INTEGER := 0;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
  v_elapsed INTEGER;
  v_timeout_limit_ms INTEGER := 47000;
  v_selected TEXT := upper(trim(coalesce(p_selected_option, '')));
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  SELECT * INTO v_user FROM public.users WHERE id = p_user_id FOR UPDATE;

  IF v_selected NOT IN ('', 'A', 'B', 'C', 'D') THEN
    v_selected := '';
  END IF;

  SELECT * INTO v_q FROM public.questions WHERE id = p_question_id;
  IF v_q.id IS NULL THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  SELECT COALESCE(t.is_special, FALSE) INTO v_topic_is_special
  FROM public.topics t
  WHERE t.id = v_q.topic_id;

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
    RAISE EXCEPTION 'Kein serverseitiger Frageversuch gefunden. Bitte lade die Seite neu.';
  END IF;

  -- Im Solo-Modus verbindlich den serverseitig beim Ausgeben gespeicherten Modus verwenden
  IF p_duel_id IS NULL AND v_attempt.mode IN ('single', 'mixed', 'mixed_8') THEN
    v_safe_mode := v_attempt.mode;
  END IF;

  -- 'mixed' (1.5x + Streak-Fähigkeit) darf ausschließlich für Standardthemen (is_special = FALSE) gelten
  IF v_safe_mode = 'mixed' AND v_topic_is_special THEN
    v_safe_mode := 'single';
  END IF;

  IF COALESCE(v_attempt.time_joker_used, FALSE) THEN
    v_timeout_limit_ms := 67000;
  END IF;

  IF v_attempt.answered_at IS NOT NULL AND v_attempt.elapsed_ms_server IS NOT NULL THEN
    v_elapsed := GREATEST(0, v_attempt.elapsed_ms_server);
    IF v_attempt.selected_option IS NOT NULL THEN
      v_selected := v_attempt.selected_option;
    END IF;
  ELSE
    v_elapsed := GREATEST(0, (EXTRACT(EPOCH FROM (NOW() - v_attempt.issued_at)) * 1000)::int);
    UPDATE public.question_attempts
    SET selected_option = v_selected,
        answered_at = NOW(),
        elapsed_ms_server = v_elapsed
    WHERE id = v_attempt.id;
  END IF;

  v_is_correct := (v_selected <> '') AND (v_selected = v_q.correct_option) AND (v_elapsed <= v_timeout_limit_ms);
  v_base_points := public._difficulty_points(v_q.difficulty);
  v_multiplier := CASE
    WHEN v_safe_mode = 'mixed' THEN 1.5
    WHEN v_safe_mode = 'mixed_8' THEN 1.2
    ELSE 1.0
  END;

  IF p_duel_id IS NULL THEN
    SELECT EXISTS(
      SELECT 1 FROM public.user_question_history
      WHERE user_id = p_user_id AND question_id = p_question_id
    ) INTO v_already_answered;
  END IF;

  IF v_already_answered THEN
    RETURN jsonb_build_object(
      'selected_option', v_selected,
      'is_correct', v_is_correct,
      'correct_option', v_q.correct_option,
      'explanation', v_q.explanation,
      'base_points', v_base_points,
      'multiplier', v_multiplier,
      'speed_bonus', 0,
      'points_earned', 0,
      'already_answered', TRUE,
      'streak_current', coalesce(v_user.mixed_streak_current, 0),
      'streak_progress', coalesce(v_user.mixed_streak_current, 0) % 5,
      'streak_bonus', 0,
      'streak_triggered', FALSE,
      'streak_best', coalesce(v_user.mixed_streak_best, 0),
      'streak_count', coalesce(v_user.mixed_streak_count, 0)
    );
  END IF;

  IF v_is_correct THEN
    IF v_elapsed < 10500 THEN
      v_speed_bonus := GREATEST(1, LEAST(5, CEIL((10500 - v_elapsed) / 2000.0)::int));
    END IF;
    v_points_earned := round(v_base_points * v_multiplier)::int + v_speed_bonus;
  END IF;

  INSERT INTO public.user_question_history (user_id, question_id, is_correct, answered_at)
  VALUES (p_user_id, p_question_id, v_is_correct, NOW())
  ON CONFLICT (user_id, question_id)
  DO UPDATE SET is_correct = EXCLUDED.is_correct, answered_at = NOW();

  INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
  VALUES (p_user_id, v_points_earned, v_safe_mode, coalesce(p_topic_id, v_q.topic_id), p_duel_id, NOW());

  v_streak_eligible := (v_safe_mode = 'mixed') AND (NOT v_topic_is_special) AND (p_duel_id IS NULL) AND coalesce(p_mixed_difficulty, FALSE);
  v_streak_current := coalesce(v_user.mixed_streak_current, 0);
  v_streak_points := coalesce(v_user.mixed_streak_points, 0);
  v_streak_best := coalesce(v_user.mixed_streak_best, 0);
  v_streak_count := coalesce(v_user.mixed_streak_count, 0);

  IF v_streak_eligible THEN
    IF v_is_correct THEN
      v_streak_current := v_streak_current + 1;
      v_streak_points := v_streak_points + v_points_earned;
      IF v_streak_current > v_streak_best THEN
        v_streak_best := v_streak_current;
      END IF;

      IF (v_streak_current % 5) = 0 THEN
        v_streak_triggered := TRUE;
        v_streak_progress := 5;
        v_streak_bonus := greatest(1, round(v_streak_points * 0.25)::int);
        v_streak_count := v_streak_count + 1;
        v_streak_points := 0;

        INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
        VALUES (p_user_id, v_streak_bonus, 'streak_bonus', NULL, NULL, NOW());
      ELSE
        v_streak_progress := v_streak_current % 5;
      END IF;
    ELSE
      v_streak_current := 0;
      v_streak_points := 0;
      v_streak_progress := 0;
    END IF;

    UPDATE public.users
    SET mixed_streak_current = v_streak_current,
        mixed_streak_points = v_streak_points,
        mixed_streak_best = v_streak_best,
        mixed_streak_count = v_streak_count,
        last_active_at = NOW()
    WHERE id = p_user_id;
  ELSE
    v_streak_progress := v_streak_current % 5;
    UPDATE public.users SET last_active_at = NOW() WHERE id = p_user_id;
  END IF;

  RETURN jsonb_build_object(
    'selected_option', v_selected,
    'is_correct', v_is_correct,
    'correct_option', v_q.correct_option,
    'explanation', v_q.explanation,
    'base_points', v_base_points,
    'multiplier', v_multiplier,
    'speed_bonus', v_speed_bonus,
    'points_earned', v_points_earned,
    'streak_current', v_streak_current,
    'streak_progress', v_streak_progress,
    'streak_bonus', v_streak_bonus,
    'streak_triggered', v_streak_triggered,
    'streak_best', v_streak_best,
    'streak_count', v_streak_count
  );
END;
$function$;

-- 3. submit_daily_challenge: question_attempts müssen zwingend vom heutigen Kalendertag (Europe/Berlin) stammen
CREATE OR REPLACE FUNCTION public.submit_daily_challenge(
  p_user_id uuid,
  p_recovery_code text,
  p_answers jsonb
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_today DATE := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_today_start_utc TIMESTAMPTZ := date_trunc('day', NOW() AT TIME ZONE 'Europe/Berlin') AT TIME ZONE 'Europe/Berlin';
  v_yesterday DATE := v_today - 1;
  v_user public.users%ROWTYPE;
  v_challenge public.daily_challenges%ROWTYPE;
  v_expected_count INTEGER := 0;
  v_ans JSONB;
  v_qid UUID;
  v_seen UUID[] := ARRAY[]::UUID[];
  v_q public.questions%ROWTYPE;
  v_attempt public.question_attempts%ROWTYPE;
  v_elapsed INTEGER;
  v_timeout_limit_ms INTEGER;
  v_selected TEXT;
  v_is_correct BOOLEAN;
  v_base_points INTEGER;
  v_speed_bonus INTEGER;
  v_points_earned INTEGER;
  v_total_points INTEGER := 0;
  v_correct_count INTEGER := 0;
  v_results JSONB := '[]'::jsonb;
  v_yesterday_streak INTEGER := 0;
  v_streak_day INTEGER := 1;
  v_bonus INTEGER := 0;
  v_participants INTEGER := 0;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  SELECT * INTO v_user FROM public.users WHERE id = p_user_id FOR UPDATE;

  IF p_answers IS NULL OR jsonb_typeof(p_answers) <> 'array' THEN
    RAISE EXCEPTION 'Ungültiges Antwortformat.';
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.daily_challenge_attempts
    WHERE challenge_date = v_today AND user_id = p_user_id
  ) THEN
    RAISE EXCEPTION 'Du hast die heutige Tägliche Challenge bereits abgeschlossen!';
  END IF;

  SELECT * INTO v_challenge
  FROM public.daily_challenges
  WHERE challenge_date = v_today;

  IF v_challenge.challenge_date IS NULL THEN
    RAISE EXCEPTION 'Die heutige Challenge wurde noch nicht gestartet.';
  END IF;

  v_expected_count := COALESCE(array_length(v_challenge.question_ids, 1), 0);
  IF v_expected_count <> 5 THEN
    RAISE EXCEPTION 'Die heutige Challenge ist ungültig konfiguriert (erwartet 5 Fragen).';
  END IF;

  IF jsonb_array_length(p_answers) <> v_expected_count THEN
    RAISE EXCEPTION 'Die Tägliche Challenge erfordert exakt % Antworten.', v_expected_count;
  END IF;

  FOR v_ans IN SELECT * FROM jsonb_array_elements(p_answers) LOOP
    v_qid := NULLIF(trim(coalesce(v_ans ->> 'question_id', '')), '')::uuid;
    IF v_qid IS NULL OR NOT (v_qid = ANY(v_challenge.question_ids)) THEN
      RAISE EXCEPTION 'Eine Antwort gehört nicht zur heutigen Challenge.';
    END IF;
    IF v_qid = ANY(v_seen) THEN
      RAISE EXCEPTION 'Doppelte Antwort für dieselbe Frage ist nicht erlaubt.';
    END IF;
    v_seen := array_append(v_seen, v_qid);

    SELECT * INTO v_q FROM public.questions WHERE id = v_qid;
    v_selected := upper(trim(coalesce(v_ans ->> 'selected_option', '')));
    IF v_selected NOT IN ('', 'A', 'B', 'C', 'D') THEN
      v_selected := '';
    END IF;

    -- Serverseitiger Frageversuch muss zwingend HEUTE gestartet und abgeschlossen worden sein
    v_timeout_limit_ms := 47000;
    SELECT * INTO v_attempt
    FROM public.question_attempts
    WHERE user_id = p_user_id
      AND question_id = v_qid
      AND duel_id IS NULL
      AND issued_at >= v_today_start_utc
    ORDER BY issued_at DESC
    LIMIT 1
    FOR UPDATE;

    IF v_attempt.id IS NULL THEN
      RAISE EXCEPTION 'Serverseitiger Frageversuch für die heutige Challenge fehlt.';
    END IF;

    IF v_attempt.answered_at IS NULL OR v_attempt.elapsed_ms_server IS NULL THEN
      RAISE EXCEPTION 'Mindestens eine Frage der Täglichen Challenge wurde nicht serverseitig abgeschlossen.';
    END IF;

    IF COALESCE(v_attempt.time_joker_used, FALSE) THEN
      v_timeout_limit_ms := 67000;
    END IF;

    v_elapsed := GREATEST(0, v_attempt.elapsed_ms_server);
    IF v_attempt.selected_option IS NOT NULL THEN
      v_selected := v_attempt.selected_option;
    END IF;

    v_is_correct := (v_selected <> '') AND (v_selected = v_q.correct_option) AND (v_elapsed <= v_timeout_limit_ms);
    v_base_points := public._difficulty_points(v_q.difficulty);
    v_speed_bonus := 0;
    v_points_earned := 0;

    IF v_is_correct THEN
      v_correct_count := v_correct_count + 1;
      IF v_elapsed < 10500 THEN
        v_speed_bonus := GREATEST(1, LEAST(5, CEIL((10500 - v_elapsed) / 2000.0)::int));
      END IF;
      v_points_earned := round(v_base_points * 1.5)::int + v_speed_bonus;
    END IF;

    v_total_points := v_total_points + v_points_earned;

    INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
    VALUES (p_user_id, v_points_earned, 'daily', v_q.topic_id, NULL, NOW());

    v_results := v_results || jsonb_build_array(
      jsonb_build_object(
        'question_id', v_qid,
        'selected_option', v_selected,
        'is_correct', v_is_correct,
        'correct_option', v_q.correct_option,
        'explanation', v_q.explanation,
        'base_points', v_base_points,
        'multiplier', 1.5,
        'speed_bonus', v_speed_bonus,
        'points_earned', v_points_earned
      )
    );
  END LOOP;

  IF COALESCE(array_length(v_seen, 1), 0) <> v_expected_count THEN
    RAISE EXCEPTION 'Es müssen exakt alle % Fragen der Täglichen Challenge beantwortet werden.', v_expected_count;
  END IF;

  SELECT streak_day INTO v_yesterday_streak
  FROM public.daily_challenge_attempts
  WHERE challenge_date = v_yesterday AND user_id = p_user_id;

  IF coalesce(v_yesterday_streak, 0) IN (1, 2) THEN
    v_streak_day := v_yesterday_streak + 1;
  ELSE
    v_streak_day := 1;
  END IF;

  IF v_streak_day = 3 THEN
    v_bonus := 200;
    INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
    VALUES (p_user_id, 200, 'daily_bonus', NULL, NULL, NOW());
  END IF;

  INSERT INTO public.daily_challenge_attempts (
    challenge_date, user_id, answers_json, correct_count, points_earned, streak_day, bonus_awarded, completed_at
  )
  VALUES (
    v_today, p_user_id, v_results, v_correct_count, v_total_points, v_streak_day, v_bonus, NOW()
  );

  UPDATE public.users SET last_active_at = NOW() WHERE id = p_user_id;

  SELECT COUNT(*)::int INTO v_participants
  FROM public.daily_challenge_attempts
  WHERE challenge_date = v_today;

  RETURN jsonb_build_object(
    'challenge_date', v_today,
    'correct_count', v_correct_count,
    'total_questions', v_expected_count,
    'points_earned', v_total_points,
    'bonus_awarded', v_bonus,
    'streak_day', v_streak_day,
    'participants_count', v_participants,
    'results', v_results
  );
END;
$function$;

-- 4. submit_duel_round: +25 duel_bonus nur für menschliche Spieler (nicht für Bots)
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
  v_winner_is_bot BOOLEAN := FALSE;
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
      SELECT COALESCE(is_bot, FALSE) INTO v_winner_is_bot FROM public.users WHERE id = v_winner_id;
      IF NOT COALESCE(v_winner_is_bot, FALSE) THEN
        INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
        VALUES (v_winner_id, 25, 'duel_bonus', NULL, p_duel_id, NOW())
        ON CONFLICT (duel_id) WHERE (mode = 'duel_bonus' AND duel_id IS NOT NULL) DO NOTHING;
      END IF;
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

  v_bot_id := public._quci_get_bot_id(FALSE);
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

-- 5. accept_duel: wenn Spieler eine Qu·Ci-Einladung annimmt, spielt Qu·Ci sofort mit
CREATE OR REPLACE FUNCTION public.accept_duel(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_bot_id UUID;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'pending' THEN
    RAISE EXCEPTION 'Diese Duell-Aufforderung kann nicht mehr angenommen werden.';
  END IF;
  IF v_duel.opponent_id <> p_user_id THEN
    RAISE EXCEPTION 'Nur der herausgeforderte Spieler kann das Duell annehmen.';
  END IF;

  UPDATE public.duels
  SET status = 'active',
      current_turn_user_id = v_duel.challenger_id,
      last_activity_at = NOW(),
      updated_at = NOW()
  WHERE id = v_duel.id
  RETURNING * INTO v_duel;

  v_bot_id := public._quci_get_bot_id(FALSE);
  IF v_bot_id IS NOT NULL AND v_duel.challenger_id = v_bot_id THEN
    PERFORM public._quci_play_duels();
    SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id;
  END IF;

  RETURN to_jsonb(v_duel);
END;
$function$;

-- 6. _perform_user_deletion: Bot-Schutz + vollständige DSGVO-Anonymisierung / Feedback-Löschung
CREATE OR REPLACE FUNCTION public._perform_user_deletion(p_user_id uuid)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_deleted_points INTEGER := 0;
  v_deleted_hearts INTEGER := 0;
  v_deleted_pending INTEGER := 0;
  v_aborted_active INTEGER := 0;
  v_deleted_users INTEGER := 0;
BEGIN
  SELECT * INTO v_user FROM public.users WHERE id = p_user_id FOR UPDATE;
  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Spieler nicht gefunden.';
  END IF;

  IF COALESCE(v_user.is_bot, FALSE) THEN
    RAISE EXCEPTION 'Bot-Accounts können nicht gelöscht werden. Nutze stattdessen den Pause-Schalter in den Einstellungen.';
  END IF;

  SELECT coalesce(sum(points), 0)::int INTO v_deleted_points
  FROM public.score_events
  WHERE user_id = p_user_id;

  SELECT count(*)::int INTO v_deleted_hearts
  FROM public.player_hearts
  WHERE recipient_id = p_user_id;

  -- Unbeantwortete Einladungen löschen
  DELETE FROM public.duels
  WHERE (challenger_id = p_user_id OR opponent_id = p_user_id)
    AND status = 'pending';
  GET DIAGNOSTICS v_deleted_pending = ROW_COUNT;

  -- Laufende Duelle sauber als abgebrochen beenden (Gegner behält seine Punkte!)
  UPDATE public.duels
  SET status = 'aborted',
      forfeited_by = p_user_id,
      close_announced_at = NULL,
      close_announced_by = NULL,
      close_deadline_at = NULL,
      current_turn_user_id = NULL,
      updated_at = NOW()
  WHERE (challenger_id = p_user_id OR opponent_id = p_user_id)
    AND status = 'active';
  GET DIAGNOSTICS v_aborted_active = ROW_COUNT;

  -- DSGVO: Klartext-Spielernamen in versendeten Herzen anonymisieren
  UPDATE public.player_hearts
  SET sender_name = 'Spieler ausgetreten'
  WHERE sender_id = p_user_id;

  -- DSGVO: Reguläre eigene Feedback-Einträge dieses Spielers entfernen
  DELETE FROM public.feedback_items
  WHERE user_id = p_user_id;

  -- Spieler endgültig löschen (CASCADE für score_events, user_question_history,
  -- question_attempts, daily_challenge_attempts, daily_joker_awards, bot_daily_duel_log, empfangene Herzen)
  DELETE FROM public.users WHERE id = p_user_id;
  GET DIAGNOSTICS v_deleted_users = ROW_COUNT;

  IF v_deleted_users = 0 THEN
    RAISE EXCEPTION 'Spieler konnte nicht gelöscht werden.';
  END IF;

  RETURN jsonb_build_object(
    'deleted_points', v_deleted_points,
    'deleted_hearts', v_deleted_hearts,
    'deleted_pending_duels', v_deleted_pending,
    'aborted_active_duels', v_aborted_active
  );
END;
$function$;

-- 7. Defense-in-Depth: Direkte Tabellen-Grants für anon/authenticated entziehen
--    (Alle App-Zugriffe laufen ausschließlich über SECURITY DEFINER RPCs)
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC, anon, authenticated;

-- 8. Defense-in-Depth: PUBLIC-Execute-Rechte auf allen Funktionen im public-Schema entziehen,
--    wobei explizite anon/authenticated-Grants für vorgesehene Client-RPCs bestehen bleiben.
DO $$
DECLARE
  r RECORD;
  v_was_anon BOOLEAN;
  v_was_auth BOOLEAN;
BEGIN
  FOR r IN
    SELECT p.oid,
           p.proname,
           pg_get_function_identity_arguments(p.oid) AS args
    FROM pg_proc p
    JOIN pg_namespace n ON n.oid = p.pronamespace
    WHERE n.nspname = 'public'
      AND has_function_privilege('public', p.oid, 'EXECUTE')
  LOOP
    -- Nur echte Client-RPCs (nicht interne _*- oder gesperrte Funktionen) behalten anon/authenticated
    v_was_anon := NOT r.proname LIKE '\_%' ESCAPE '\'
      AND r.proname NOT IN (
        'admin_login', 'admin_login_ip',
        'recover_player', 'recover_player_ip',
        'register_player', 'register_player_ip',
        'verify_group_code', 'verify_group_code_ip',
        'verify_admin_password', 'finalize_expired_duel',
        'record_question_answer_time', 'record_duel_answer_time',
        'submit_privacy_inquiry_ip'
      );
    v_was_auth := v_was_anon;

    EXECUTE format('REVOKE ALL ON FUNCTION public.%I(%s) FROM PUBLIC;', r.proname, r.args);
    IF v_was_anon THEN
      EXECUTE format('GRANT EXECUTE ON FUNCTION public.%I(%s) TO anon, authenticated;', r.proname, r.args);
    END IF;
  END LOOP;
END $$;

-- 9. Eventuelle Bot-duel_bonus-Einträge bereinigen
DELETE FROM public.score_events se
USING public.users u
WHERE se.user_id = u.id
  AND COALESCE(u.is_bot, FALSE) = TRUE
  AND se.mode = 'duel_bonus';

COMMIT;
