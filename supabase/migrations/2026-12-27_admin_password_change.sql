-- =============================================================================
-- MIGRATION: Admin-Passwort direkt im Admin-Bereich ändern
-- =============================================================================
-- Prüft serverseitig das aktuelle Passwort (pgcrypto/crypt) und speichert
-- das neue Passwort ausschließlich als bcrypt-Hash in app_settings.
-- =============================================================================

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

  IF p_new_password IS NULL OR length(trim(p_new_password)) < 8 THEN
    RAISE EXCEPTION 'Das neue Admin-Passwort muss mindestens 8 Zeichen lang sein.';
  END IF;

  IF p_new_password = p_admin_password THEN
    RAISE EXCEPTION 'Das neue Passwort muss sich vom aktuellen Passwort unterscheiden.';
  END IF;

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('admin_password_hash', crypt(p_new_password, gen_salt('bf')), NOW())
  ON CONFLICT (key) DO UPDATE
    SET value = EXCLUDED.value,
        updated_at = NOW();

  RETURN TRUE;
END;
$$;

GRANT EXECUTE ON FUNCTION public.admin_update_password(TEXT, TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
