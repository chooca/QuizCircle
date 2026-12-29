-- Sicherheits-Härtung v4:
-- 1. 12-stellige Wiederherstellungscodes (XXXX-XXXX-XXXX, 60 Bit) für NEUE Spieler & Admin-Neugenerierung.
--    Bestehende 8-stellige Codes bleiben 100 % gültig!
-- 2. Kein globaler Rate-Limit-Reset bei Erfolg (_clear_rate_limit entfernt auf globalen Buckets).
-- 3. IP-basierte Auth-Helper (nur für service_role / Edge Function auth-gateway):
--    Ein Angreifer sperrt nach 5 Fehlversuchen nur noch seine eigene IP (15 Min), niemals andere Spieler!
-- 4. Serverseitige Zeitmessung (public.question_attempts):
--    issued_at & elapsed_ms_server werden ausschließlich vom Server gesetzt; p_elapsed_ms vom Client
--    kann weder den Speed-Bonus noch das 45s-Timeout mehr manipulieren.

BEGIN;

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ---------------------------------------------------------------------------
-- 1. 12-stellige Wiederherstellungscodes (8-stellige Bestandscodes bleiben gültig)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public._format_recovery_code(p_code TEXT)
RETURNS TEXT
LANGUAGE plpgsql
IMMUTABLE
AS $$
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
$$;

CREATE OR REPLACE FUNCTION public._generate_recovery_code()
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_chars TEXT := 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'; -- 32 Zeichen (exakte Zweierpotenz)
  v_code TEXT;
  v_hash TEXT;
  v_exists BOOLEAN;
  i INTEGER;
  v_bytes BYTEA;
BEGIN
  LOOP
    v_bytes := gen_random_bytes(12);
    v_code := '';
    FOR i IN 0..11 LOOP
      v_code := v_code || substr(v_chars, (get_byte(v_bytes, i) % 32) + 1, 1);
      IF i = 3 OR i = 7 THEN
        v_code := v_code || '-';
      END IF;
    END LOOP;

    v_hash := public._hash_recovery_code(v_code);
    SELECT EXISTS(SELECT 1 FROM public.users WHERE recovery_code_hash = v_hash) INTO v_exists;
    EXIT WHEN NOT v_exists;
  END LOOP;

  RETURN v_code;
END;
$$;

CREATE OR REPLACE FUNCTION public._assert_player(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS public.users
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_user public.users%ROWTYPE;
  v_norm TEXT := public._normalize_recovery_code(p_recovery_code);
  v_hash TEXT;
BEGIN
  IF p_user_id IS NULL OR length(v_norm) NOT IN (8, 12) THEN
    RAISE EXCEPTION 'Authentifizierung fehlgeschlagen: Bitte erneut anmelden.';
  END IF;

  v_hash := public._hash_recovery_code(v_norm);

  SELECT * INTO v_user
  FROM public.users
  WHERE id = p_user_id
    AND recovery_code_hash = v_hash;

  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Authentifizierung fehlgeschlagen: Ungültiger Wiederherstellungscode.';
  END IF;

  RETURN v_user;
END;
$$;

-- ---------------------------------------------------------------------------
-- 2. IP-basiertes Rate Limiting (ohne Reset bei Erfolg!)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.admin_login_ip(
  p_password TEXT,
  p_client_ip_hash TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_bucket TEXT := 'admin_auth:' || coalesce(NULLIF(trim(p_client_ip_hash), ''), 'global');
  v_lock_msg TEXT;
  v_hash TEXT;
  v_ok BOOLEAN := FALSE;
  v_token TEXT;
  v_token_hash TEXT;
  v_expires TIMESTAMPTZ;
BEGIN
  v_lock_msg := public._get_rate_limit_message(v_bucket);
  IF v_lock_msg IS NOT NULL THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', v_lock_msg, 'locked', TRUE);
  END IF;

  IF p_password IS NULL OR length(trim(p_password)) = 0 OR length(p_password) > 256 THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Das Admin-Passwort ist nicht korrekt.');
  END IF;

  SELECT value INTO v_hash
  FROM public.app_settings
  WHERE key = 'admin_password_hash';

  v_ok := (v_hash IS NOT NULL AND crypt(p_password, v_hash) = v_hash);

  IF NOT v_ok THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Das Admin-Passwort ist nicht korrekt.');
  END IF;

  -- Kein _clear_rate_limit(): Fehlversuche laufen sauber nach 15 Min ab.
  DELETE FROM public.admin_sessions WHERE expires_at <= NOW();

  v_token := encode(gen_random_bytes(32), 'hex');
  v_token_hash := public._hash_session_token(v_token);
  v_expires := NOW() + INTERVAL '2 hours';

  INSERT INTO public.admin_sessions (token_hash, expires_at)
  VALUES (v_token_hash, v_expires);

  RETURN jsonb_build_object(
    'ok', TRUE,
    'session_token', v_token,
    'expires_at', v_expires
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.verify_group_code_ip(
  p_code TEXT,
  p_client_ip_hash TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_bucket TEXT := 'group_code:' || coalesce(NULLIF(trim(p_client_ip_hash), ''), 'global');
  v_lock_msg TEXT;
  v_hash TEXT;
  v_norm TEXT;
  v_ok BOOLEAN := FALSE;
BEGIN
  v_lock_msg := public._get_rate_limit_message(v_bucket);
  IF v_lock_msg IS NOT NULL THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', v_lock_msg, 'locked', TRUE);
  END IF;

  IF p_code IS NULL OR length(trim(p_code)) = 0 OR length(p_code) > 64 THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'valid', FALSE);
  END IF;

  v_norm := upper(trim(p_code));

  SELECT value INTO v_hash
  FROM public.app_settings
  WHERE key = 'group_access_code_hash';

  v_ok := (v_hash IS NOT NULL AND crypt(v_norm, v_hash) = v_hash);

  IF NOT v_ok THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', TRUE, 'valid', FALSE);
  END IF;

  RETURN jsonb_build_object('ok', TRUE, 'valid', TRUE);
END;
$$;

CREATE OR REPLACE FUNCTION public.recover_player_ip(
  p_recovery_code TEXT,
  p_client_ip_hash TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_bucket TEXT := 'recover_player:' || coalesce(NULLIF(trim(p_client_ip_hash), ''), 'global');
  v_lock_msg TEXT;
  v_norm TEXT;
  v_hash TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  v_lock_msg := public._get_rate_limit_message(v_bucket);
  IF v_lock_msg IS NOT NULL THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', v_lock_msg, 'locked', TRUE);
  END IF;

  IF length(coalesce(p_recovery_code, '')) > 64 THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Bitte gib einen gültigen Wiederherstellungscode ein.');
  END IF;

  v_norm := public._normalize_recovery_code(p_recovery_code);
  IF length(v_norm) NOT IN (8, 12) THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Bitte gib einen gültigen Wiederherstellungscode ein.');
  END IF;

  v_hash := public._hash_recovery_code(v_norm);

  UPDATE public.users
  SET last_active_at = NOW()
  WHERE recovery_code_hash = v_hash
  RETURNING * INTO v_user;

  IF v_user.id IS NULL THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Kein Spielerprofil mit diesem Wiederherstellungscode gefunden.');
  END IF;

  -- Kein _clear_rate_limit(): Ein eigener gültiger Code darf den Fehlversuch-Zähler nicht zurücksetzen!
  RETURN jsonb_build_object(
    'ok', TRUE,
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', public._format_recovery_code(v_norm),
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.register_player_ip(
  p_group_code TEXT,
  p_name TEXT,
  p_email TEXT DEFAULT NULL::text,
  p_email_opt_in BOOLEAN DEFAULT FALSE,
  p_invited_by UUID DEFAULT NULL::uuid,
  p_client_ip_hash TEXT DEFAULT NULL::text
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_code_res JSONB;
  v_clean_name TEXT;
  v_clean_email TEXT;
  v_code TEXT;
  v_inviter_id UUID := NULL;
  v_user public.users%ROWTYPE;
BEGIN
  v_code_res := public.verify_group_code_ip(p_group_code, p_client_ip_hash);
  IF coalesce((v_code_res ->> 'locked')::boolean, FALSE) THEN
    RETURN v_code_res;
  END IF;
  IF NOT coalesce((v_code_res ->> 'valid')::boolean, FALSE) THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Der eingegebene Gruppen-Zugangscode ist nicht gültig.');
  END IF;

  v_clean_name := trim(coalesce(p_name, ''));
  IF char_length(v_clean_name) < 2 OR char_length(v_clean_name) > 28 THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Der Spielername muss zwischen 2 und 28 Zeichen lang sein.');
  END IF;

  IF EXISTS (SELECT 1 FROM public.users WHERE lower(name) = lower(v_clean_name)) THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Dieser Spielername ist bereits vergeben. Bitte wähle einen anderen oder stelle dein Profil mit dem Wiederherstellungscode wieder her.');
  END IF;

  IF p_invited_by IS NOT NULL THEN
    SELECT id INTO v_inviter_id FROM public.users WHERE id = p_invited_by;
  END IF;

  v_clean_email := NULLIF(trim(coalesce(p_email, '')), '');
  IF v_clean_email IS NOT NULL THEN
    IF char_length(v_clean_email) > 254 OR v_clean_email !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$' THEN
      RETURN jsonb_build_object('ok', FALSE, 'error', 'Bitte gib eine gültige E-Mail-Adresse ein (max. 254 Zeichen).');
    END IF;
  END IF;

  v_code := public._generate_recovery_code();

  INSERT INTO public.users (name, email, email_opt_in, recovery_code_hash, invited_by, last_active_at)
  VALUES (
    v_clean_name,
    v_clean_email,
    coalesce(p_email_opt_in, FALSE) AND v_clean_email IS NOT NULL,
    public._hash_recovery_code(v_code),
    v_inviter_id,
    NOW()
  )
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'ok', TRUE,
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_code,
    'invited_by', v_user.invited_by,
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$$;

-- Bestehende Wrapper ebenfalls auf 12/8-Stellen & ohne _clear_rate_limit aktualisieren
CREATE OR REPLACE FUNCTION public.admin_login(p_password TEXT)
RETURNS JSONB
LANGUAGE sql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
  SELECT public.admin_login_ip(p_password, 'global');
$$;

CREATE OR REPLACE FUNCTION public.recover_player(p_recovery_code TEXT)
RETURNS JSONB
LANGUAGE sql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
  SELECT public.recover_player_ip(p_recovery_code, 'global');
$$;

CREATE OR REPLACE FUNCTION public.verify_group_code(p_code TEXT)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_res JSONB;
BEGIN
  v_res := public.verify_group_code_ip(p_code, 'global');
  IF coalesce((v_res ->> 'locked')::boolean, FALSE) THEN
    RAISE EXCEPTION '%', v_res ->> 'error' USING ERRCODE = '28000';
  END IF;
  RETURN coalesce((v_res ->> 'valid')::boolean, FALSE);
END;
$$;

-- ---------------------------------------------------------------------------
-- 3. Serverseitige Zeitmessung (public.question_attempts)
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.question_attempts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  question_id UUID NOT NULL REFERENCES public.questions(id) ON DELETE CASCADE,
  duel_id UUID REFERENCES public.duels(id) ON DELETE CASCADE,
  mode TEXT NOT NULL DEFAULT 'single',
  issued_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  answered_at TIMESTAMPTZ,
  elapsed_ms_server INTEGER
);

ALTER TABLE public.question_attempts ENABLE ROW LEVEL SECURITY;

CREATE UNIQUE INDEX IF NOT EXISTS uq_question_attempts_solo_open
  ON public.question_attempts (user_id, question_id)
  WHERE duel_id IS NULL AND answered_at IS NULL;

CREATE UNIQUE INDEX IF NOT EXISTS uq_question_attempts_duel_open
  ON public.question_attempts (user_id, question_id, duel_id)
  WHERE duel_id IS NOT NULL AND answered_at IS NULL;

CREATE INDEX IF NOT EXISTS idx_question_attempts_lookup
  ON public.question_attempts (user_id, question_id, duel_id, issued_at DESC);

-- Startet die serverseitige Zeitmessung für genau eine Frage (idempotent: reset nicht möglich!)
CREATE OR REPLACE FUNCTION public.mark_question_issued(
  p_user_id UUID,
  p_question_id UUID,
  p_recovery_code TEXT,
  p_duel_id UUID DEFAULT NULL::uuid,
  p_mode TEXT DEFAULT 'single'::text
)
RETURNS TIMESTAMPTZ
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_issued_at TIMESTAMPTZ;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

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
$$;

-- Friert im Duell-Modus die serverseitig gemessene Antwortzeit sofort beim Tippen ein
CREATE OR REPLACE FUNCTION public.record_duel_answer_time(
  p_duel_id UUID,
  p_user_id UUID,
  p_question_id UUID,
  p_recovery_code TEXT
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
    AND duel_id = p_duel_id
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

-- _submit_answer_internal nutzt ausschließlich die serverseitige Zeit (falls vorhanden)
-- und vergibt ohne question_attempts-Eintrag niemals einen Speed-Bonus.
CREATE OR REPLACE FUNCTION public._submit_answer_internal(
  p_user_id UUID,
  p_question_id UUID,
  p_selected_option TEXT,
  p_elapsed_ms INTEGER,
  p_mode TEXT,
  p_topic_id UUID DEFAULT NULL::uuid,
  p_duel_id UUID DEFAULT NULL::uuid,
  p_recovery_code TEXT DEFAULT NULL::text,
  p_mixed_difficulty BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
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
  v_timeout_limit_ms INTEGER := 47000; -- 45s + 2s Netzwerk-Toleranz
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

  -- Serverseitigen Zeitstempel prüfen & abschließen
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
    -- Fallback ohne question_attempts: Client-Wert darf keinen Speed-Bonus erzeugen!
    v_has_server_time := FALSE;
    v_elapsed := GREATEST(5500, LEAST(coalesce(p_elapsed_ms, 45000), 45000));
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
    IF v_has_server_time AND v_elapsed < 5500 THEN
      -- 5s + 0.5s faire Netzwerk-Toleranz für den Speed-Bonus
      v_speed_bonus := GREATEST(1, LEAST(5, CEIL((5500 - v_elapsed) / 1000.0)::int));
    END IF;
    v_points_earned := round(v_base_points * v_multiplier)::int + v_speed_bonus;
  END IF;

  INSERT INTO public.user_question_history (user_id, question_id, is_correct, answered_at)
  VALUES (p_user_id, p_question_id, v_is_correct, NOW())
  ON CONFLICT (user_id, question_id)
  DO UPDATE SET is_correct = EXCLUDED.is_correct, answered_at = NOW();

  INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
  VALUES (p_user_id, v_points_earned, v_safe_mode, coalesce(p_topic_id, v_q.topic_id), p_duel_id, NOW());

  -- Streak-Logik: Nur Solo + Mixed (Standardthemen) + gemischte Schwierigkeit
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
$$;

-- ---------------------------------------------------------------------------
-- 4. Minimale Berechtigungen
-- ---------------------------------------------------------------------------
REVOKE ALL ON FUNCTION public.admin_login_ip(TEXT, TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.verify_group_code_ip(TEXT, TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.recover_player_ip(TEXT, TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.register_player_ip(TEXT, TEXT, TEXT, BOOLEAN, UUID, TEXT) FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.admin_login_ip(TEXT, TEXT) TO service_role;
GRANT EXECUTE ON FUNCTION public.verify_group_code_ip(TEXT, TEXT) TO service_role;
GRANT EXECUTE ON FUNCTION public.recover_player_ip(TEXT, TEXT) TO service_role;
GRANT EXECUTE ON FUNCTION public.register_player_ip(TEXT, TEXT, TEXT, BOOLEAN, UUID, TEXT) TO service_role;

GRANT EXECUTE ON FUNCTION public.mark_question_issued(UUID, UUID, TEXT, UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.record_duel_answer_time(UUID, UUID, UUID, TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';

COMMIT;
