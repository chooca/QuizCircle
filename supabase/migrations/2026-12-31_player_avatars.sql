-- =============================================================================
-- MIGRATION: Spieler-Avatare (Flat-Vector Tierbabys & süße Monster)
-- =============================================================================
-- Format: <character>:<bg>:<accessory>
-- Beispiel: cat:peach:bow oder blob:lavender:crown
-- NULL = automatischer, deterministischer Standard-Avatar im Frontend.
-- =============================================================================

BEGIN;

ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS avatar_key text;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM pg_constraint
    WHERE conname = 'users_avatar_key_format'
      AND conrelid = 'public.users'::regclass
  ) THEN
    ALTER TABLE public.users
      ADD CONSTRAINT users_avatar_key_format CHECK (
        avatar_key IS NULL OR (
          length(avatar_key) <= 48 AND
          avatar_key ~ '^(cat|puppy|bunny|fox|panda|frog|duck|koala|blob|cyclops|horn|alien|cloud|dino|slime|cactus):(teal|sky|lavender|peach|rose|sun|sage|coral|indigo|slate):(none|bow|crown|glasses|party|leaf|halo|star|headphones)$'
        )
      );
  END IF;
END $$;

-- Öffentliche Avatar-Zuordnung (nur nicht-sensible Anzeige-IDs, kein E-Mail/Auth-Leak)
CREATE OR REPLACE FUNCTION public.get_player_avatars()
RETURNS TABLE(user_id uuid, player_name text, avatar_key text)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
  SELECT u.id AS user_id, u.name AS player_name, u.avatar_key
  FROM public.users u
  WHERE u.avatar_key IS NOT NULL
    AND COALESCE(u.is_bot, FALSE) = FALSE;
$function$;

REVOKE ALL ON FUNCTION public.get_player_avatars() FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_player_avatars() TO anon, authenticated;

-- Eigenen Avatar aktualisieren (geschützt über _assert_player)
CREATE OR REPLACE FUNCTION public.update_player_avatar(
  p_user_id uuid,
  p_recovery_code text,
  p_avatar_key text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_clean_avatar text;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  v_clean_avatar := NULLIF(lower(trim(coalesce(p_avatar_key, ''))), '');

  IF v_clean_avatar IS NOT NULL AND NOT (
    length(v_clean_avatar) <= 48 AND
    v_clean_avatar ~ '^(cat|puppy|bunny|fox|panda|frog|duck|koala|blob|cyclops|horn|alien|cloud|dino|slime|cactus):(teal|sky|lavender|peach|rose|sun|sage|coral|indigo|slate):(none|bow|crown|glasses|party|leaf|halo|star|headphones)$'
  ) THEN
    RAISE EXCEPTION 'Ungültige Avatar-Auswahl.';
  END IF;

  UPDATE public.users
  SET avatar_key = v_clean_avatar,
      last_active_at = NOW()
  WHERE id = v_user.id
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'avatar_key', v_user.avatar_key,
    'recovery_code', public._format_recovery_code(p_recovery_code),
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.update_player_avatar(uuid, text, text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.update_player_avatar(uuid, text, text) TO anon, authenticated;

-- recover_player_ip um avatar_key ergänzen (Zugriff bleibt auf service_role beschränkt)
CREATE OR REPLACE FUNCTION public.recover_player_ip(p_recovery_code text, p_client_ip_hash text)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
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

  RETURN jsonb_build_object(
    'ok', TRUE,
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'avatar_key', v_user.avatar_key,
    'recovery_code', public._format_recovery_code(v_norm),
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.recover_player_ip(text, text) FROM PUBLIC, anon, authenticated;

-- update_player_name soll avatar_key im Rückgabeobjekt erhalten
CREATE OR REPLACE FUNCTION public.update_player_name(p_user_id uuid, p_recovery_code text, p_new_name text)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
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
    'avatar_key', v_user.avatar_key,
    'recovery_code', public._format_recovery_code(p_recovery_code),
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.update_player_name(uuid, text, text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.update_player_name(uuid, text, text) TO anon, authenticated;

COMMIT;

NOTIFY pgrst, 'reload schema';
