-- Tägliche Quiz-Challenge:
-- - 1× pro Tag (Europe/Berlin) exakt dieselben 5 Fragen aus allen aktiven Standardthemen für alle Spieler.
-- - 1.5× Multiplikator auf alle Basispunkte + serverseitiger Speed-Bonus.
-- - 3-Tage-Streak: Tag 1 -> Tag 2 -> Tag 3 (+200 Bonuspunkte!), danach Neustart bei Tag 1.
--   Wird ein Tag ausgelassen, startet der Zähler wieder bei Tag 1.
-- - Keine Rangliste: nur die Anzahl der bisherigen heutigen Teilnehmer wird angezeigt.

BEGIN;

-- 1. score_events.mode um 'daily' und 'daily_bonus' erweitern
ALTER TABLE public.score_events
  DROP CONSTRAINT IF EXISTS score_events_mode_check;

ALTER TABLE public.score_events
  ADD CONSTRAINT score_events_mode_check
  CHECK (mode = ANY (ARRAY[
    'single'::text,
    'mixed'::text,
    'mixed_8'::text,
    'duel_bonus'::text,
    'streak_bonus'::text,
    'daily'::text,
    'daily_bonus'::text
  ]));

-- 2. Tabellen (RLS aktiv, 0 Policies -> nur SECURITY DEFINER RPCs)
CREATE TABLE IF NOT EXISTS public.daily_challenges (
  challenge_date DATE PRIMARY KEY,
  question_ids UUID[] NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

ALTER TABLE public.daily_challenges ENABLE ROW LEVEL SECURITY;

CREATE TABLE IF NOT EXISTS public.daily_challenge_attempts (
  challenge_date DATE NOT NULL REFERENCES public.daily_challenges(challenge_date) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  answers_json JSONB NOT NULL DEFAULT '[]'::jsonb,
  correct_count INTEGER NOT NULL DEFAULT 0,
  points_earned INTEGER NOT NULL DEFAULT 0,
  streak_day INTEGER NOT NULL DEFAULT 1,
  bonus_awarded INTEGER NOT NULL DEFAULT 0,
  completed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (challenge_date, user_id)
);

ALTER TABLE public.daily_challenge_attempts ENABLE ROW LEVEL SECURITY;

-- 3. Interner Generator: erzeugt idempotent exakt 5 Fragen (2 leicht, 2 mittel, 1 schwer)
CREATE OR REPLACE FUNCTION public._get_or_create_daily_challenge(p_date DATE)
RETURNS public.daily_challenges
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_row public.daily_challenges%ROWTYPE;
  v_recent_qids UUID[];
  v_picked UUID[] := ARRAY[]::UUID[];
  v_extra UUID[];
BEGIN
  SELECT * INTO v_row
  FROM public.daily_challenges
  WHERE challenge_date = p_date;

  IF v_row.challenge_date IS NOT NULL THEN
    RETURN v_row;
  END IF;

  -- Fragen der letzten 30 Tage nach Möglichkeit vermeiden
  SELECT coalesce(array_agg(DISTINCT qid), ARRAY[]::UUID[])
  INTO v_recent_qids
  FROM public.daily_challenges dc, unnest(dc.question_ids) AS qid
  WHERE dc.challenge_date >= (p_date - INTERVAL '30 days')::date;

  -- 2× leicht
  SELECT coalesce(array_agg(id), ARRAY[]::UUID[]) INTO v_extra
  FROM (
    SELECT q.id
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND coalesce(t.is_special, FALSE) = FALSE
      AND q.difficulty = 'easy'
      AND NOT (q.id = ANY(v_recent_qids))
    ORDER BY random()
    LIMIT 2
  ) s;
  v_picked := v_picked || v_extra;

  -- 2× mittel
  SELECT coalesce(array_agg(id), ARRAY[]::UUID[]) INTO v_extra
  FROM (
    SELECT q.id
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND coalesce(t.is_special, FALSE) = FALSE
      AND q.difficulty = 'medium'
      AND NOT (q.id = ANY(v_recent_qids))
      AND NOT (q.id = ANY(v_picked))
    ORDER BY random()
    LIMIT 2
  ) s;
  v_picked := v_picked || v_extra;

  -- 1× schwer
  SELECT coalesce(array_agg(id), ARRAY[]::UUID[]) INTO v_extra
  FROM (
    SELECT q.id
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND coalesce(t.is_special, FALSE) = FALSE
      AND q.difficulty = 'hard'
      AND NOT (q.id = ANY(v_recent_qids))
      AND NOT (q.id = ANY(v_picked))
    ORDER BY random()
    LIMIT 1
  ) s;
  v_picked := v_picked || v_extra;

  -- Fallback: falls weniger als 5 gefunden wurden, mit beliebigen Standardfragen auffüllen
  IF coalesce(array_length(v_picked, 1), 0) < 5 THEN
    SELECT coalesce(array_agg(id), ARRAY[]::UUID[]) INTO v_extra
    FROM (
      SELECT q.id
      FROM public.questions q
      JOIN public.topics t ON t.id = q.topic_id
      WHERE t.is_active = TRUE
        AND coalesce(t.is_special, FALSE) = FALSE
        AND NOT (q.id = ANY(v_picked))
      ORDER BY random()
      LIMIT (5 - coalesce(array_length(v_picked, 1), 0))
    ) s;
    v_picked := v_picked || v_extra;
  END IF;

  INSERT INTO public.daily_challenges (challenge_date, question_ids)
  VALUES (p_date, v_picked)
  ON CONFLICT (challenge_date) DO NOTHING;

  SELECT * INTO v_row
  FROM public.daily_challenges
  WHERE challenge_date = p_date;

  RETURN v_row;
END;
$$;

-- 4. Universeller Helfer: Antwortzeit in question_attempts sofort einfrieren (Duell & Daily Challenge)
CREATE OR REPLACE FUNCTION public.record_question_answer_time(
  p_user_id UUID,
  p_question_id UUID,
  p_recovery_code TEXT,
  p_duel_id UUID DEFAULT NULL::uuid
)
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_attempt public.question_attempts%ROWTYPE;
  v_elapsed INTEGER;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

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
    RETURN NULL;
  END IF;

  IF v_attempt.elapsed_ms_server IS NOT NULL THEN
    RETURN v_attempt.elapsed_ms_server;
  END IF;

  v_elapsed := GREATEST(0, (EXTRACT(EPOCH FROM (NOW() - v_attempt.issued_at)) * 1000)::int);

  UPDATE public.question_attempts
  SET answered_at = NOW(),
      elapsed_ms_server = v_elapsed
  WHERE id = v_attempt.id;

  RETURN v_elapsed;
END;
$$;

-- 5. Status der heutigen Challenge abfragen
CREATE OR REPLACE FUNCTION public.get_daily_challenge_status(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_today DATE := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_yesterday DATE := v_today - 1;
  v_today_attempt public.daily_challenge_attempts%ROWTYPE;
  v_yesterday_streak INTEGER := 0;
  v_display_streak INTEGER := 0;
  v_participants INTEGER := 0;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_today_attempt
  FROM public.daily_challenge_attempts
  WHERE challenge_date = v_today AND user_id = p_user_id;

  SELECT COUNT(*)::int INTO v_participants
  FROM public.daily_challenge_attempts
  WHERE challenge_date = v_today;

  IF v_today_attempt.user_id IS NOT NULL THEN
    v_display_streak := v_today_attempt.streak_day;
  ELSE
    SELECT streak_day INTO v_yesterday_streak
    FROM public.daily_challenge_attempts
    WHERE challenge_date = v_yesterday AND user_id = p_user_id;

    -- Nach Tag 3 (Bonus erhalten) startet die nächste Runde wieder bei 0 -> nächster Abschluss ist Tag 1
    IF coalesce(v_yesterday_streak, 0) IN (1, 2) THEN
      v_display_streak := v_yesterday_streak;
    ELSE
      v_display_streak := 0;
    END IF;
  END IF;

  RETURN jsonb_build_object(
    'challenge_date', v_today,
    'completed_today', (v_today_attempt.user_id IS NOT NULL),
    'current_streak', v_display_streak,
    'participants_count', v_participants,
    'today_correct', v_today_attempt.correct_count,
    'today_points', v_today_attempt.points_earned,
    'today_bonus', v_today_attempt.bonus_awarded,
    'today_streak_day', v_today_attempt.streak_day
  );
END;
$$;

-- 6. Heutige Challenge starten (liefert die 5 gemeinsamen Fragen ohne Lösung!)
CREATE OR REPLACE FUNCTION public.start_daily_challenge(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_today DATE := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_challenge public.daily_challenges%ROWTYPE;
  v_questions JSONB;
  v_participants INTEGER := 0;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  IF EXISTS (
    SELECT 1 FROM public.daily_challenge_attempts
    WHERE challenge_date = v_today AND user_id = p_user_id
  ) THEN
    RAISE EXCEPTION 'Du hast die heutige Tägliche Challenge bereits abgeschlossen!';
  END IF;

  v_challenge := public._get_or_create_daily_challenge(v_today);

  SELECT coalesce(jsonb_agg(row_to_json(sub) ORDER BY sub.ord), '[]'::jsonb)
  INTO v_questions
  FROM (
    SELECT
      u.ord,
      q.id,
      q.topic_id,
      t.name AS topic_name,
      q.question_text,
      q.option_a,
      q.option_b,
      q.option_c,
      q.option_d,
      q.difficulty
    FROM unnest(v_challenge.question_ids) WITH ORDINALITY AS u(qid, ord)
    JOIN public.questions q ON q.id = u.qid
    JOIN public.topics t ON t.id = q.topic_id
  ) sub;

  SELECT COUNT(*)::int INTO v_participants
  FROM public.daily_challenge_attempts
  WHERE challenge_date = v_today;

  RETURN jsonb_build_object(
    'challenge_date', v_today,
    'participants_count', v_participants,
    'questions', v_questions
  );
END;
$$;

-- 7. Heutige Challenge auswerten & 3-Tage-Bonus (+200 P.) vergeben
CREATE OR REPLACE FUNCTION public.submit_daily_challenge(
  p_user_id UUID,
  p_recovery_code TEXT,
  p_answers JSONB
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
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
    SELECT * INTO v_attempt
    FROM public.question_attempts
    WHERE user_id = p_user_id AND question_id = v_qid AND duel_id IS NULL
    ORDER BY issued_at DESC
    LIMIT 1
    FOR UPDATE;

    IF v_attempt.id IS NOT NULL THEN
      v_has_server_time := TRUE;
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
      v_elapsed := GREATEST(5500, LEAST(coalesce((v_ans ->> 'elapsed_ms')::int, 45000), 45000));
    END IF;

    v_is_correct := (v_selected <> '') AND (v_selected = v_q.correct_option) AND (v_elapsed <= 47000);
    v_base_points := public._difficulty_points(v_q.difficulty);
    v_speed_bonus := 0;
    v_points_earned := 0;

    IF v_is_correct THEN
      v_correct_count := v_correct_count + 1;
      IF v_has_server_time AND v_elapsed < 5500 THEN
        v_speed_bonus := GREATEST(1, LEAST(5, CEIL((5500 - v_elapsed) / 1000.0)::int));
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
$$;

REVOKE ALL ON FUNCTION public._get_or_create_daily_challenge(DATE) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.record_question_answer_time(UUID, UUID, TEXT, UUID) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.get_daily_challenge_status(UUID, TEXT) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.start_daily_challenge(UUID, TEXT) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.submit_daily_challenge(UUID, TEXT, JSONB) FROM PUBLIC;

GRANT EXECUTE ON FUNCTION public.record_question_answer_time(UUID, UUID, TEXT, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_daily_challenge_status(UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.start_daily_challenge(UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_daily_challenge(UUID, TEXT, JSONB) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';

COMMIT;
