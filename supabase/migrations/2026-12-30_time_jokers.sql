-- Zeitjoker (+20 Sekunden pro Frage)
-- Verdienen: Tagessieger in der Tagesrangliste (Europe/Berlin), bei Gleichstand alle Erstplatzierten (+1 Joker).
-- Max. 10 Joker pro Spieler. Einmalig pro Frage in Solo, Duell und Tageschallenge einsetzbar.
-- Speed-Bonus bleibt unverändert bestehen.

BEGIN;

-- 1. Zähler auf public.users (0..10)
ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS time_jokers INTEGER NOT NULL DEFAULT 0;

ALTER TABLE public.users
  DROP CONSTRAINT IF EXISTS users_time_jokers_range;

ALTER TABLE public.users
  ADD CONSTRAINT users_time_jokers_range CHECK (time_jokers >= 0 AND time_jokers <= 10);

-- 2. Markierung pro Frageversuch (serverseitige Zeitfrist + Einmaligkeit)
ALTER TABLE public.question_attempts
  ADD COLUMN IF NOT EXISTS time_joker_used BOOLEAN NOT NULL DEFAULT FALSE;

-- 3. Abrechnungstabellen für abgeschlossene Tage (idempotent, RLS aktiv)
CREATE TABLE IF NOT EXISTS public.daily_joker_settlements (
  settled_date DATE PRIMARY KEY,
  max_points BIGINT NOT NULL DEFAULT 0,
  winner_count INTEGER NOT NULL DEFAULT 0,
  settled_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

ALTER TABLE public.daily_joker_settlements ENABLE ROW LEVEL SECURITY;

CREATE TABLE IF NOT EXISTS public.daily_joker_awards (
  award_date DATE NOT NULL REFERENCES public.daily_joker_settlements(settled_date) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  points BIGINT NOT NULL,
  awarded_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (award_date, user_id)
);

ALTER TABLE public.daily_joker_awards ENABLE ROW LEVEL SECURITY;

-- 4. Interne Abrechnungsfunktion für alle abgeschlossenen Tage (< heute in Europe/Berlin)
CREATE OR REPLACE FUNCTION public._settle_daily_jokers()
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_today DATE := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_day RECORD;
  v_max_points BIGINT;
  v_winner_count INTEGER;
  v_settled_total INTEGER := 0;
BEGIN
  -- Serialisiere gleichzeitige Abrechnungen
  PERFORM pg_advisory_xact_lock(hashtext('quizcircle_settle_daily_jokers'));

  FOR v_day IN
    SELECT DISTINCT (se.earned_at AT TIME ZONE 'Europe/Berlin')::date AS score_date
    FROM public.score_events se
    WHERE (se.earned_at AT TIME ZONE 'Europe/Berlin')::date < v_today
      AND NOT EXISTS (
        SELECT 1
        FROM public.daily_joker_settlements djs
        WHERE djs.settled_date = (se.earned_at AT TIME ZONE 'Europe/Berlin')::date
      )
    ORDER BY score_date ASC
  LOOP
    SELECT COALESCE(MAX(day_totals.total_points), 0)
    INTO v_max_points
    FROM (
      SELECT se.user_id, SUM(se.points)::bigint AS total_points
      FROM public.score_events se
      INNER JOIN public.users u ON u.id = se.user_id
      WHERE (se.earned_at AT TIME ZONE 'Europe/Berlin')::date = v_day.score_date
      GROUP BY se.user_id
      HAVING SUM(se.points) > 0
    ) AS day_totals;

    IF v_max_points <= 0 THEN
      INSERT INTO public.daily_joker_settlements (settled_date, max_points, winner_count)
      VALUES (v_day.score_date, 0, 0)
      ON CONFLICT (settled_date) DO NOTHING;
      CONTINUE;
    END IF;

    INSERT INTO public.daily_joker_settlements (settled_date, max_points, winner_count)
    VALUES (v_day.score_date, v_max_points, 0)
    ON CONFLICT (settled_date) DO NOTHING;

    WITH winners AS (
      SELECT se.user_id, SUM(se.points)::bigint AS total_points
      FROM public.score_events se
      INNER JOIN public.users u ON u.id = se.user_id
      WHERE (se.earned_at AT TIME ZONE 'Europe/Berlin')::date = v_day.score_date
      GROUP BY se.user_id
      HAVING SUM(se.points) = v_max_points
    ),
    inserted_awards AS (
      INSERT INTO public.daily_joker_awards (award_date, user_id, points)
      SELECT v_day.score_date, w.user_id, w.total_points
      FROM winners w
      ON CONFLICT (award_date, user_id) DO NOTHING
      RETURNING user_id
    ),
    updated_users AS (
      UPDATE public.users u
      SET time_jokers = LEAST(10, COALESCE(u.time_jokers, 0) + 1)
      FROM inserted_awards ia
      WHERE u.id = ia.user_id
      RETURNING u.id
    )
    SELECT COUNT(*)::int INTO v_winner_count FROM inserted_awards;

    UPDATE public.daily_joker_settlements
    SET winner_count = COALESCE(v_winner_count, 0)
    WHERE settled_date = v_day.score_date;

    v_settled_total := v_settled_total + 1;
  END LOOP;

  RETURN v_settled_total;
END;
$function$;

-- 5. Öffentliche RPC: Eigene Zeitjoker abrufen (rechnet abgeschlossene Tage automatisch ab)
CREATE OR REPLACE FUNCTION public.get_my_time_jokers(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_awards_count INTEGER := 0;
  v_recent_dates JSONB := '[]'::jsonb;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);
  PERFORM public._settle_daily_jokers();

  SELECT * INTO v_user FROM public.users WHERE id = p_user_id;

  SELECT COUNT(*)::int INTO v_awards_count
  FROM public.daily_joker_awards
  WHERE user_id = p_user_id;

  SELECT COALESCE(jsonb_agg(d.award_date ORDER BY d.award_date DESC), '[]'::jsonb)
  INTO v_recent_dates
  FROM (
    SELECT award_date
    FROM public.daily_joker_awards
    WHERE user_id = p_user_id
    ORDER BY award_date DESC
    LIMIT 5
  ) d;

  RETURN jsonb_build_object(
    'time_jokers', COALESCE(v_user.time_jokers, 0),
    'max_jokers', 10,
    'bonus_seconds', 20,
    'total_daily_wins', v_awards_count,
    'recent_win_dates', v_recent_dates
  );
END;
$function$;

-- 6. Öffentliche RPC: Zeitjoker für genau 1 Frage einsetzen (Atomar, einmalig pro Frage)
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

  SELECT * INTO v_user FROM public.users WHERE id = p_user_id FOR UPDATE;
  IF COALESCE(v_user.time_jokers, 0) <= 0 THEN
    RAISE EXCEPTION 'Du hast aktuell keine Zeitjoker mehr.';
  END IF;

  -- Frageversuch sicherstellen, falls der Client sehr schnell klickt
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

-- 7. _submit_answer_internal: +20s serverseitige Toleranz wenn time_joker_used = TRUE (Speed-Bonus bleibt)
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
  v_has_server_time BOOLEAN := FALSE;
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
  v_elapsed INTEGER := 45000;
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

  IF v_attempt.id IS NOT NULL THEN
    v_has_server_time := TRUE;
    IF COALESCE(v_attempt.time_joker_used, FALSE) THEN
      v_timeout_limit_ms := 67000;
    END IF;
    IF v_attempt.elapsed_ms_server IS NOT NULL THEN
      v_elapsed := GREATEST(0, v_attempt.elapsed_ms_server);
    ELSE
      v_elapsed := GREATEST(0, (EXTRACT(EPOCH FROM (NOW() - v_attempt.issued_at)) * 1000)::int);
      UPDATE public.question_attempts
      SET answered_at = NOW(),
          elapsed_ms_server = v_elapsed
      WHERE id = v_attempt.id;
    END IF;
  ELSE
    v_has_server_time := FALSE;
    v_elapsed := GREATEST(10500, LEAST(coalesce(p_elapsed_ms, 45000), 45000));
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
    IF v_has_server_time AND v_elapsed < 10500 THEN
      -- 10s + 0.5s faire Netzwerk-Toleranz, linear skaliert auf max. +5 Punkte (bleibt auch mit Zeitjoker bestehen)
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

-- 8. submit_daily_challenge: +20s serverseitige Toleranz wenn time_joker_used = TRUE (Speed-Bonus bleibt)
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
  v_ans JSONB;
  v_qid UUID;
  v_seen UUID[] := ARRAY[]::UUID[];
  v_q public.questions%ROWTYPE;
  v_attempt public.question_attempts%ROWTYPE;
  v_has_server_time BOOLEAN;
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

  IF jsonb_array_length(p_answers) > coalesce(array_length(v_challenge.question_ids, 1), 0) THEN
    RAISE EXCEPTION 'Zu viele Antworten für die heutige Challenge.';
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

    -- Serverseitige Zeitmessung
    v_has_server_time := FALSE;
    v_elapsed := 45000;
    v_timeout_limit_ms := 47000;
    SELECT * INTO v_attempt
    FROM public.question_attempts
    WHERE user_id = p_user_id AND question_id = v_qid AND duel_id IS NULL
    ORDER BY issued_at DESC
    LIMIT 1
    FOR UPDATE;

    IF v_attempt.id IS NOT NULL THEN
      v_has_server_time := TRUE;
      IF COALESCE(v_attempt.time_joker_used, FALSE) THEN
        v_timeout_limit_ms := 67000;
      END IF;
      IF v_attempt.elapsed_ms_server IS NOT NULL THEN
        v_elapsed := GREATEST(0, v_attempt.elapsed_ms_server);
      ELSE
        v_elapsed := GREATEST(0, (EXTRACT(EPOCH FROM (NOW() - v_attempt.issued_at)) * 1000)::int);
        UPDATE public.question_attempts
        SET answered_at = NOW(),
            elapsed_ms_server = v_elapsed
        WHERE id = v_attempt.id;
      END IF;
    ELSE
      v_elapsed := GREATEST(10500, LEAST(coalesce((v_ans ->> 'elapsed_ms')::int, 45000), 45000));
    END IF;

    v_is_correct := (v_selected <> '') AND (v_selected = v_q.correct_option) AND (v_elapsed <= v_timeout_limit_ms);
    v_base_points := public._difficulty_points(v_q.difficulty);
    v_speed_bonus := 0;
    v_points_earned := 0;

    IF v_is_correct THEN
      v_correct_count := v_correct_count + 1;
      IF v_has_server_time AND v_elapsed < 10500 THEN
        -- 10s + 0.5s faire Netzwerk-Toleranz, linear skaliert auf max. +5 Punkte (bleibt auch mit Zeitjoker bestehen)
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
    'total_questions', coalesce(array_length(v_challenge.question_ids, 1), 5),
    'points_earned', v_total_points,
    'bonus_awarded', v_bonus,
    'streak_day', v_streak_day,
    'participants_count', v_participants,
    'results', v_results
  );
END;
$function$;

-- 9. Rechte absichern
REVOKE ALL ON FUNCTION public._settle_daily_jokers() FROM PUBLIC, anon, authenticated;

REVOKE ALL ON FUNCTION public.get_my_time_jokers(UUID, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_my_time_jokers(UUID, TEXT) TO anon, authenticated;

REVOKE ALL ON FUNCTION public.use_time_joker(UUID, UUID, TEXT, UUID, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.use_time_joker(UUID, UUID, TEXT, UUID, TEXT) TO anon, authenticated;

-- 10. Bereits abgeschlossene Tage sofort abrechnen
SELECT public._settle_daily_jokers();

COMMIT;
