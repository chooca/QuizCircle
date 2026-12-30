-- Sicherheits-Fixes:
-- 1. Tägliche Challenge: exakt alle 5 Fragen (ohne Duplikate), alle 5 serverseitigen question_attempts vorhanden & abgeschlossen.
-- 2. Antwort & Zeitmessung atomar: neue RPC lock_question_answer() speichert selected_option + answered_at + elapsed_ms_server
--    in einem einzigen atomaren UPDATE. Die alten reinen Zeit-Einfrier-RPCs record_question_answer_time & record_duel_answer_time
--    werden für Clients gesperrt.
-- 3. Keine Zeitmessung/Wertung ohne serverseitigen Frageversuch (kein Fallback auf client-seitiges elapsed_ms mehr).

BEGIN;

-- 1. selected_option Spalte auf question_attempts für atomares Einloggen
ALTER TABLE public.question_attempts
  ADD COLUMN IF NOT EXISTS selected_option TEXT;

ALTER TABLE public.question_attempts
  DROP CONSTRAINT IF EXISTS question_attempts_selected_option_check;

ALTER TABLE public.question_attempts
  ADD CONSTRAINT question_attempts_selected_option_check
  CHECK (selected_option IS NULL OR selected_option IN ('', 'A', 'B', 'C', 'D'));

-- 2. Atomare RPC: Antwort und Zeitmessung in einer einzigen Operation einfrieren
CREATE OR REPLACE FUNCTION public.lock_question_answer(
  p_user_id UUID,
  p_question_id UUID,
  p_selected_option TEXT,
  p_recovery_code TEXT,
  p_duel_id UUID DEFAULT NULL::uuid
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_attempt public.question_attempts%ROWTYPE;
  v_selected TEXT := upper(trim(coalesce(p_selected_option, '')));
  v_elapsed INTEGER;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  IF v_selected NOT IN ('', 'A', 'B', 'C', 'D') THEN
    v_selected := '';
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
    RAISE EXCEPTION 'Kein serverseitiger Frageversuch gefunden. Bitte lade die Seite neu.';
  END IF;

  -- Bereits eingeloggt: weder Antwort noch Zeit dürfen nachträglich überschrieben werden
  IF v_attempt.answered_at IS NOT NULL AND v_attempt.elapsed_ms_server IS NOT NULL THEN
    RETURN jsonb_build_object(
      'locked', TRUE,
      'already_locked', TRUE,
      'selected_option', COALESCE(v_attempt.selected_option, ''),
      'elapsed_ms', v_attempt.elapsed_ms_server
    );
  END IF;

  v_elapsed := GREATEST(0, (EXTRACT(EPOCH FROM (NOW() - v_attempt.issued_at)) * 1000)::int);

  UPDATE public.question_attempts
  SET selected_option = v_selected,
      answered_at = NOW(),
      elapsed_ms_server = v_elapsed
  WHERE id = v_attempt.id;

  RETURN jsonb_build_object(
    'locked', TRUE,
    'already_locked', FALSE,
    'selected_option', v_selected,
    'elapsed_ms', v_elapsed
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.lock_question_answer(UUID, UUID, TEXT, TEXT, UUID) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.lock_question_answer(UUID, UUID, TEXT, TEXT, UUID) TO anon, authenticated;

-- 3. Alte separate Zeit-Einfrier-RPCs für Clients sperren (verhindert vorzeitiges Einfrieren ohne Antwort)
REVOKE ALL ON FUNCTION public.record_question_answer_time(UUID, UUID, TEXT, UUID) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.record_duel_answer_time(UUID, UUID, UUID, TEXT) FROM PUBLIC, anon, authenticated;

-- 4. _submit_answer_internal: streng serverseitig (kein Fallback auf client-seitiges elapsed_ms, respektiert gelockte Antwort)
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

  -- Zwingend serverseitiger Frageversuch erforderlich (kein Client-Fallback für Zeitmessung)
  IF v_attempt.id IS NULL THEN
    RAISE EXCEPTION 'Kein serverseitiger Frageversuch gefunden. Bitte lade die Seite neu.';
  END IF;

  IF COALESCE(v_attempt.time_joker_used, FALSE) THEN
    v_timeout_limit_ms := 67000;
  END IF;

  IF v_attempt.answered_at IS NOT NULL AND v_attempt.elapsed_ms_server IS NOT NULL THEN
    -- Atomar gelockte Zeit & Antwort verwenden (verhindert nachträgliches Ändern)
    v_elapsed := GREATEST(0, v_attempt.elapsed_ms_server);
    IF v_attempt.selected_option IS NOT NULL THEN
      v_selected := v_attempt.selected_option;
    END IF;
  ELSE
    -- Solo-Modus: Antwort und Zeitmessung in genau dieser einen Transaktion abschließen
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
      -- 10s + 0.5s faire Netzwerk-Toleranz, linear skaliert auf max. +5 Punkte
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

  v_streak_eligible := (v_safe_mode = 'mixed') AND (p_duel_id IS NULL) AND coalesce(p_mixed_difficulty, FALSE);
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

-- 5. submit_daily_challenge: exakt alle 5 Fragen, alle 5 serverseitigen Versuche vorhanden & abgeschlossen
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

    -- Serverseitiger Frageversuch muss zwingend vorhanden und abgeschlossen sein
    v_timeout_limit_ms := 47000;
    SELECT * INTO v_attempt
    FROM public.question_attempts
    WHERE user_id = p_user_id AND question_id = v_qid AND duel_id IS NULL
    ORDER BY issued_at DESC
    LIMIT 1
    FOR UPDATE;

    IF v_attempt.id IS NULL THEN
      RAISE EXCEPTION 'Serverseitiger Frageversuch fehlt für eine Frage der Challenge.';
    END IF;

    IF v_attempt.answered_at IS NULL OR v_attempt.elapsed_ms_server IS NULL THEN
      RAISE EXCEPTION 'Mindestens eine Frage der Täglichen Challenge wurde nicht serverseitig abgeschlossen.';
    END IF;

    IF COALESCE(v_attempt.time_joker_used, FALSE) THEN
      v_timeout_limit_ms := 67000;
    END IF;

    v_elapsed := GREATEST(0, v_attempt.elapsed_ms_server);
    -- Wenn die Antwort atomar gelockt wurde, ausschließlich den serverseitigen Wert nutzen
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
        -- 10s + 0.5s faire Netzwerk-Toleranz, linear skaliert auf max. +5 Punkte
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

  -- 3-Tage-Streak berechnen (nach Tag 3 wieder bei 1 starten; bei Lücke wieder bei 1 starten)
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

COMMIT;
