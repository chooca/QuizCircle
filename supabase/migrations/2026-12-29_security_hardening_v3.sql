-- Sicherheits-Härtung v3:
-- 1. Wiederherstellungscodes (users.recovery_code) -> SHA-256 Hash (users.recovery_code_hash), Klartext-Spalte entfernen.
--    Bestehende Spieler behalten exakt ihren bisherigen Wiederherstellungscode!
-- 2. Gruppen-Zugangscode (group_access_code) -> bcrypt-Hash (group_access_code_hash), Klartext-Eintrag entfernen.
--    Der bisherige Gruppen-Zugangscode bleibt exakt gültig!
-- 3. Echtes, persistentes Rate Limiting (max. 5 Fehlversuche / 15 Min -> 15 Min Sperre) OHNE Rollback-Verlust:
--    - verify_admin_password, admin_login, verify_group_code, recover_player, register_player
--    geben bei falschen Zugangsdaten FALSE bzw. {"ok": false, "error": "..."} statt RAISE EXCEPTION zurück.
-- 4. Kurzlebige Admin-Session-Tokens (admin_sessions, 2h gültig, SHA-256-gehasht):
--    Alle admin_*-RPCs akzeptieren nur noch einen gültigen 256-Bit Session-Token (kein direktes Passwort-Brute-Force mehr möglich).
--    Das bisherige Admin-Passwort funktioniert unverändert beim Login über admin_login!

BEGIN;

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ---------------------------------------------------------------------------
-- 1. Hash- & Formatierungs-Helfer (nur intern)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public._normalize_recovery_code(p_code TEXT)
RETURNS TEXT
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT upper(regexp_replace(coalesce(p_code, ''), '[^A-Za-z0-9]', '', 'g'));
$$;

CREATE OR REPLACE FUNCTION public._format_recovery_code(p_code TEXT)
RETURNS TEXT
LANGUAGE plpgsql
IMMUTABLE
AS $$
DECLARE
  v_norm TEXT := public._normalize_recovery_code(p_code);
BEGIN
  IF length(v_norm) = 8 THEN
    RETURN substr(v_norm, 1, 4) || '-' || substr(v_norm, 5, 4);
  END IF;
  RETURN upper(trim(coalesce(p_code, '')));
END;
$$;

CREATE OR REPLACE FUNCTION public._hash_recovery_code(p_code TEXT)
RETURNS TEXT
LANGUAGE sql
IMMUTABLE
SECURITY DEFINER
SET search_path = public, extensions
AS $$
  SELECT encode(digest('qc-rc-v1:' || public._normalize_recovery_code(p_code), 'sha256'), 'hex');
$$;

-- ---------------------------------------------------------------------------
-- 2. Bestehende users.recovery_code -> users.recovery_code_hash migrieren
-- ---------------------------------------------------------------------------
ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS recovery_code_hash TEXT;

DO $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_schema = 'public' AND table_name = 'users' AND column_name = 'recovery_code'
  ) THEN
    UPDATE public.users
    SET recovery_code_hash = public._hash_recovery_code(recovery_code)
    WHERE recovery_code_hash IS NULL;
  END IF;
END;
$$;

DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM public.users WHERE recovery_code_hash IS NULL) THEN
    RAISE EXCEPTION 'Migration abgebrochen: Es gibt Spieler ohne recovery_code_hash.';
  END IF;
END;
$$;

ALTER TABLE public.users
  ALTER COLUMN recovery_code_hash SET NOT NULL;

CREATE UNIQUE INDEX IF NOT EXISTS uq_users_recovery_code_hash
  ON public.users (recovery_code_hash);

ALTER TABLE public.users
  DROP COLUMN IF EXISTS recovery_code;

-- ---------------------------------------------------------------------------
-- 3. Bestehenden group_access_code -> bcrypt-Hash migrieren
-- ---------------------------------------------------------------------------
DO $$
DECLARE
  v_plain TEXT;
BEGIN
  SELECT value INTO v_plain
  FROM public.app_settings
  WHERE key = 'group_access_code';

  IF v_plain IS NOT NULL AND NOT EXISTS (
    SELECT 1 FROM public.app_settings WHERE key = 'group_access_code_hash'
  ) THEN
    INSERT INTO public.app_settings (key, value, updated_at)
    VALUES ('group_access_code_hash', crypt(upper(trim(v_plain)), gen_salt('bf')), NOW())
    ON CONFLICT (key) DO NOTHING;
  END IF;

  DELETE FROM public.app_settings WHERE key = 'group_access_code';
END;
$$;

-- ---------------------------------------------------------------------------
-- 4. Admin-Sessions (256-Bit Zufallstoken, nur SHA-256-Hash in DB, 2h TTL)
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.admin_sessions (
  token_hash TEXT PRIMARY KEY,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  expires_at TIMESTAMPTZ NOT NULL
);

ALTER TABLE public.admin_sessions ENABLE ROW LEVEL SECURITY;

CREATE OR REPLACE FUNCTION public._hash_session_token(p_token TEXT)
RETURNS TEXT
LANGUAGE sql
IMMUTABLE
SECURITY DEFINER
SET search_path = public, extensions
AS $$
  SELECT encode(digest('qc-admin-sess-v1:' || coalesce(p_token, ''), 'sha256'), 'hex');
$$;

-- ---------------------------------------------------------------------------
-- 5. Rate-Limit-Helfer (max. 5 Fehlversuche / 15 Min -> 15 Min Sperre)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public._get_rate_limit_message(p_bucket TEXT)
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_locked_until TIMESTAMPTZ;
  v_wait_min INTEGER;
BEGIN
  SELECT locked_until INTO v_locked_until
  FROM public.rate_limits
  WHERE bucket = p_bucket;

  IF v_locked_until IS NOT NULL AND v_locked_until > NOW() THEN
    v_wait_min := GREATEST(1, CEIL(EXTRACT(EPOCH FROM (v_locked_until - NOW())) / 60.0)::int);
    RETURN format('Zu viele Fehlversuche. Bitte warte %s Minute(n) und versuche es erneut.', v_wait_min);
  END IF;

  RETURN NULL;
END;
$$;

CREATE OR REPLACE FUNCTION public._check_rate_limit(p_bucket TEXT)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_msg TEXT;
BEGIN
  v_msg := public._get_rate_limit_message(p_bucket);
  IF v_msg IS NOT NULL THEN
    RAISE EXCEPTION '%', v_msg USING ERRCODE = '28000';
  END IF;
END;
$$;

-- ---------------------------------------------------------------------------
-- 6. Admin-Login & _assert_admin (Session-Token)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.admin_login(p_password TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_lock_msg TEXT;
  v_hash TEXT;
  v_ok BOOLEAN := FALSE;
  v_token TEXT;
  v_token_hash TEXT;
  v_expires TIMESTAMPTZ;
BEGIN
  v_lock_msg := public._get_rate_limit_message('admin_auth');
  IF v_lock_msg IS NOT NULL THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', v_lock_msg, 'locked', TRUE);
  END IF;

  IF p_password IS NULL OR length(trim(p_password)) = 0 OR length(p_password) > 256 THEN
    PERFORM public._record_rate_limit_failure('admin_auth', 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Das Admin-Passwort ist nicht korrekt.');
  END IF;

  SELECT value INTO v_hash
  FROM public.app_settings
  WHERE key = 'admin_password_hash';

  v_ok := (v_hash IS NOT NULL AND crypt(p_password, v_hash) = v_hash);

  IF NOT v_ok THEN
    PERFORM public._record_rate_limit_failure('admin_auth', 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Das Admin-Passwort ist nicht korrekt.');
  END IF;

  PERFORM public._clear_rate_limit('admin_auth');

  -- Abgelaufene Sessions aufräumen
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

CREATE OR REPLACE FUNCTION public.admin_logout(p_session_token TEXT)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
BEGIN
  IF p_session_token IS NOT NULL AND length(p_session_token) > 0 THEN
    DELETE FROM public.admin_sessions
    WHERE token_hash = public._hash_session_token(p_session_token);
  END IF;
END;
$$;

-- Abwärtskompatible boolean-Prüfung (ohne Exception, damit Fehlversuch gespeichert wird!)
CREATE OR REPLACE FUNCTION public.verify_admin_password(p_password TEXT)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_hash TEXT;
  v_ok BOOLEAN := FALSE;
BEGIN
  PERFORM public._check_rate_limit('admin_auth');

  IF p_password IS NULL OR length(trim(p_password)) = 0 OR length(p_password) > 256 THEN
    PERFORM public._record_rate_limit_failure('admin_auth', 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN FALSE;
  END IF;

  SELECT value INTO v_hash
  FROM public.app_settings
  WHERE key = 'admin_password_hash';

  v_ok := (v_hash IS NOT NULL AND crypt(p_password, v_hash) = v_hash);

  IF v_ok THEN
    PERFORM public._clear_rate_limit('admin_auth');
  ELSE
    PERFORM public._record_rate_limit_failure('admin_auth', 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
  END IF;

  RETURN v_ok;
END;
$$;

-- Prüft ab sofort ausschließlich den 256-Bit Admin-Session-Token (kein Passwort-Brute-Force an admin_*-RPCs vorbei!)
CREATE OR REPLACE FUNCTION public._assert_admin(p_admin_password TEXT)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_token_hash TEXT;
  v_valid BOOLEAN := FALSE;
BEGIN
  PERFORM public._check_rate_limit('admin_auth');

  IF p_admin_password IS NULL OR length(p_admin_password) < 32 OR length(p_admin_password) > 128 THEN
    RAISE EXCEPTION 'Admin-Sitzung abgelaufen oder ungültig. Bitte melde dich erneut an.' USING ERRCODE = '28000';
  END IF;

  v_token_hash := public._hash_session_token(p_admin_password);

  SELECT EXISTS (
    SELECT 1 FROM public.admin_sessions
    WHERE token_hash = v_token_hash
      AND expires_at > NOW()
  ) INTO v_valid;

  IF NOT v_valid THEN
    RAISE EXCEPTION 'Admin-Sitzung abgelaufen oder ungültig. Bitte melde dich erneut an.' USING ERRCODE = '28000';
  END IF;
END;
$$;

-- ---------------------------------------------------------------------------
-- 7. Spieler-Authentifizierung & Recovery-Code-Generierung (Hash-basiert)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public._generate_recovery_code()
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_chars TEXT := 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  v_code TEXT;
  v_hash TEXT;
  v_exists BOOLEAN;
  i INTEGER;
  v_bytes BYTEA;
BEGIN
  LOOP
    v_bytes := gen_random_bytes(8);
    v_code := '';
    FOR i IN 0..7 LOOP
      v_code := v_code || substr(v_chars, (get_byte(v_bytes, i) % length(v_chars)) + 1, 1);
      IF i = 3 THEN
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
  IF p_user_id IS NULL OR length(v_norm) <> 8 THEN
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
-- 8. Gruppen-Code-Prüfung (bcrypt + max. 5 Fehlversuche / 15 Min)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.verify_group_code(p_code TEXT)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_hash TEXT;
  v_norm TEXT;
  v_ok BOOLEAN := FALSE;
BEGIN
  PERFORM public._check_rate_limit('group_code');

  IF p_code IS NULL OR length(trim(p_code)) = 0 OR length(p_code) > 64 THEN
    PERFORM public._record_rate_limit_failure('group_code', 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN FALSE;
  END IF;

  v_norm := upper(trim(p_code));

  SELECT value INTO v_hash
  FROM public.app_settings
  WHERE key = 'group_access_code_hash';

  v_ok := (v_hash IS NOT NULL AND crypt(v_norm, v_hash) = v_hash);

  IF v_ok THEN
    PERFORM public._clear_rate_limit('group_code');
  ELSE
    PERFORM public._record_rate_limit_failure('group_code', 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
  END IF;

  RETURN v_ok;
END;
$$;

-- ---------------------------------------------------------------------------
-- 9. recover_player & register_player (KEIN Rollback bei Fehlversuchen!)
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.recover_player(p_recovery_code TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_lock_msg TEXT;
  v_norm TEXT;
  v_hash TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  v_lock_msg := public._get_rate_limit_message('recover_player');
  IF v_lock_msg IS NOT NULL THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', v_lock_msg, 'locked', TRUE);
  END IF;

  IF length(coalesce(p_recovery_code, '')) > 64 THEN
    PERFORM public._record_rate_limit_failure('recover_player', 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Bitte gib einen gültigen 8-stelligen Wiederherstellungscode ein (z. B. ABCD-EF23).');
  END IF;

  v_norm := public._normalize_recovery_code(p_recovery_code);
  IF length(v_norm) <> 8 THEN
    PERFORM public._record_rate_limit_failure('recover_player', 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Bitte gib einen gültigen 8-stelligen Wiederherstellungscode ein (z. B. ABCD-EF23).');
  END IF;

  v_hash := public._hash_recovery_code(v_norm);

  UPDATE public.users
  SET last_active_at = NOW()
  WHERE recovery_code_hash = v_hash
  RETURNING * INTO v_user;

  IF v_user.id IS NULL THEN
    PERFORM public._record_rate_limit_failure('recover_player', 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Kein Spielerprofil mit diesem Wiederherstellungscode gefunden.');
  END IF;

  PERFORM public._clear_rate_limit('recover_player');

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

CREATE OR REPLACE FUNCTION public.register_player(
  p_group_code TEXT,
  p_name TEXT,
  p_email TEXT DEFAULT NULL::text,
  p_email_opt_in BOOLEAN DEFAULT FALSE,
  p_invited_by UUID DEFAULT NULL::uuid
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_lock_msg TEXT;
  v_clean_name TEXT;
  v_clean_email TEXT;
  v_code TEXT;
  v_inviter_id UUID := NULL;
  v_user public.users%ROWTYPE;
BEGIN
  v_lock_msg := public._get_rate_limit_message('group_code');
  IF v_lock_msg IS NOT NULL THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', v_lock_msg, 'locked', TRUE);
  END IF;

  IF NOT public.verify_group_code(p_group_code) THEN
    -- KEIN RAISE EXCEPTION, damit der Fehlversuch in rate_limits gespeichert bleibt!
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

-- ---------------------------------------------------------------------------
-- 10. Übrige Spieler- & Admin-RPCs an Hash-Spalten anpassen
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.update_player_name(
  p_user_id UUID,
  p_recovery_code TEXT,
  p_new_name TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_clean_name TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  v_clean_name := trim(coalesce(p_new_name, ''));

  IF length(v_clean_name) < 2 OR length(v_clean_name) > 28 THEN
    RAISE EXCEPTION 'Der Spielername muss zwischen 2 und 28 Zeichen lang sein.';
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.users
    WHERE lower(name) = lower(v_clean_name) AND id <> p_user_id
  ) THEN
    RAISE EXCEPTION 'Dieser Spielername ist bereits vergeben. Bitte wähle einen anderen.';
  END IF;

  UPDATE public.users
  SET name = v_clean_name,
      last_active_at = NOW()
  WHERE id = v_user.id
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', public._format_recovery_code(p_recovery_code),
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.update_player_email(
  p_user_id UUID,
  p_recovery_code TEXT,
  p_email TEXT DEFAULT NULL::text,
  p_email_opt_in BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_clean_email TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  v_clean_email := NULLIF(trim(coalesce(p_email, '')), '');

  IF v_clean_email IS NOT NULL THEN
    IF char_length(v_clean_email) > 254 OR v_clean_email !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$' THEN
      RAISE EXCEPTION 'Bitte gib eine gültige E-Mail-Adresse ein (max. 254 Zeichen).';
    END IF;
  END IF;

  UPDATE public.users
  SET email = v_clean_email,
      email_opt_in = CASE WHEN v_clean_email IS NULL THEN FALSE ELSE coalesce(p_email_opt_in, FALSE) END,
      last_active_at = NOW()
  WHERE id = v_user.id
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', public._format_recovery_code(p_recovery_code),
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.get_group_code_for_invite(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);
  -- Gruppen-Zugangscode wird nur noch als bcrypt-Hash gespeichert und nicht mehr im Klartext ausgeliefert.
  RETURN '';
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_get_settings(p_admin_password TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_has_group_code BOOLEAN := FALSE;
  v_topics JSONB;
  v_user_count BIGINT;
  v_opt_in_count BIGINT;
  v_question_count BIGINT;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT EXISTS(SELECT 1 FROM public.app_settings WHERE key = 'group_access_code_hash')
  INTO v_has_group_code;

  SELECT COUNT(*) INTO v_user_count FROM public.users;
  SELECT COUNT(*) INTO v_opt_in_count FROM public.users WHERE email_opt_in = TRUE AND email IS NOT NULL;
  SELECT COUNT(*) INTO v_question_count FROM public.questions;

  SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
  INTO v_topics
  FROM (
    SELECT t.id, t.name, t.is_active, COUNT(q.id) AS question_count
    FROM public.topics t
    LEFT JOIN public.questions q ON q.topic_id = t.id
    GROUP BY t.id, t.name, t.is_active
    ORDER BY lower(t.name) ASC
  ) sub;

  RETURN jsonb_build_object(
    'group_access_code', '',
    'has_group_code', v_has_group_code,
    'user_count', v_user_count,
    'opt_in_count', v_opt_in_count,
    'question_count', v_question_count,
    'topics', v_topics
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_update_group_code(
  p_admin_password TEXT,
  p_new_code TEXT
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_clean TEXT := upper(trim(coalesce(p_new_code, '')));
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  IF length(v_clean) < 4 OR length(v_clean) > 64 THEN
    RAISE EXCEPTION 'Der Gruppen-Zugangscode muss zwischen 4 und 64 Zeichen lang sein.';
  END IF;

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('group_access_code_hash', crypt(v_clean, gen_salt('bf')), NOW())
  ON CONFLICT (key) DO UPDATE
    SET value = EXCLUDED.value,
        updated_at = NOW();

  DELETE FROM public.app_settings WHERE key = 'group_access_code';

  RETURN TRUE;
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_update_password(
  p_admin_password TEXT,
  p_new_password TEXT
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  IF p_new_password IS NULL OR length(trim(p_new_password)) < 8 OR length(p_new_password) > 256 THEN
    RAISE EXCEPTION 'Das neue Admin-Passwort muss zwischen 8 und 256 Zeichen lang sein.';
  END IF;

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('admin_password_hash', crypt(p_new_password, gen_salt('bf')), NOW())
  ON CONFLICT (key) DO UPDATE
    SET value = EXCLUDED.value,
        updated_at = NOW();

  -- Bestehende andere Admin-Sessions nach Passwortänderung invalidieren
  DELETE FROM public.admin_sessions
  WHERE token_hash <> public._hash_session_token(p_admin_password);

  RETURN TRUE;
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_list_users(p_admin_password TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_result JSONB;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
  INTO v_result
  FROM (
    SELECT
      u.id,
      u.name,
      u.email,
      u.email_opt_in,
      ''::TEXT AS recovery_code,
      TRUE AS has_recovery_code,
      u.invited_by,
      ui.name AS invited_by_name,
      COALESCE((
        SELECT COUNT(*)::BIGINT
        FROM public.users ref
        WHERE ref.invited_by = u.id
      ), 0) AS invited_count,
      u.created_at,
      u.last_active_at,
      COALESCE((
        SELECT SUM(se.points)::BIGINT
        FROM public.score_events se
        WHERE se.user_id = u.id
      ), 0) AS total_points,
      COALESCE((
        SELECT COUNT(*)::BIGINT
        FROM public.user_question_history h
        WHERE h.user_id = u.id
      ), 0) AS answered_count
    FROM public.users u
    LEFT JOIN public.users ui ON ui.id = u.invited_by
    ORDER BY lower(u.name) ASC
  ) sub;

  RETURN v_result;
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_regenerate_recovery_code(
  p_admin_password TEXT,
  p_user_id UUID
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_new_code TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  v_new_code := public._generate_recovery_code();

  UPDATE public.users
  SET recovery_code_hash = public._hash_recovery_code(v_new_code)
  WHERE id = p_user_id
  RETURNING * INTO v_user;

  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Spieler nicht gefunden.';
  END IF;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_new_code,
    'has_recovery_code', TRUE,
    'created_at', v_user.created_at
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_update_user_access(
  p_admin_password TEXT,
  p_user_id UUID,
  p_name TEXT,
  p_email TEXT DEFAULT NULL::text,
  p_email_opt_in BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_clean_name TEXT;
  v_clean_email TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  v_clean_name := trim(coalesce(p_name, ''));
  IF length(v_clean_name) < 2 OR length(v_clean_name) > 28 THEN
    RAISE EXCEPTION 'Der Spielername muss zwischen 2 und 28 Zeichen lang sein.';
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.users
    WHERE lower(name) = lower(v_clean_name) AND id <> p_user_id
  ) THEN
    RAISE EXCEPTION 'Dieser Spielername ist bereits vergeben.';
  END IF;

  v_clean_email := NULLIF(trim(coalesce(p_email, '')), '');
  IF v_clean_email IS NOT NULL AND (char_length(v_clean_email) > 254 OR v_clean_email !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$') THEN
    RAISE EXCEPTION 'Bitte gib eine gültige E-Mail-Adresse ein (max. 254 Zeichen).';
  END IF;

  UPDATE public.users
  SET name = v_clean_name,
      email = v_clean_email,
      email_opt_in = coalesce(p_email_opt_in, FALSE) AND v_clean_email IS NOT NULL
  WHERE id = p_user_id
  RETURNING * INTO v_user;

  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Spieler nicht gefunden.';
  END IF;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', '',
    'has_recovery_code', TRUE,
    'created_at', v_user.created_at
  );
END;
$$;

-- ---------------------------------------------------------------------------
-- 11. Minimale Berechtigungen
-- ---------------------------------------------------------------------------
REVOKE ALL ON FUNCTION public._normalize_recovery_code(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._format_recovery_code(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._hash_recovery_code(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._hash_session_token(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._get_rate_limit_message(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._check_rate_limit(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._assert_admin(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._assert_player(UUID, TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._generate_recovery_code() FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.admin_login(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_logout(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.verify_admin_password(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.verify_group_code(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.recover_player(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.register_player(TEXT, TEXT, TEXT, BOOLEAN, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.update_player_name(UUID, TEXT, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.update_player_email(UUID, TEXT, TEXT, BOOLEAN) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_group_code_for_invite(UUID, TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';

COMMIT;
