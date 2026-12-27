-- =============================================================================
-- MIGRATION: Spielername im eigenen Profil ändern
-- =============================================================================
-- Geschützt über den persönlichen Wiederherstellungscode des Spielers.
-- =============================================================================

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
  v_norm_code TEXT;
  v_clean_name TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  v_norm_code := upper(regexp_replace(coalesce(p_recovery_code, ''), '[^A-Za-z0-9]', '', 'g'));
  v_clean_name := trim(coalesce(p_new_name, ''));

  IF length(v_clean_name) < 2 OR length(v_clean_name) > 28 THEN
    RAISE EXCEPTION 'Der Spielername muss zwischen 2 und 28 Zeichen lang sein.';
  END IF;

  SELECT * INTO v_user
  FROM public.users
  WHERE id = p_user_id
    AND upper(replace(recovery_code, '-', '')) = v_norm_code;

  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Profil oder Wiederherstellungscode ungültig.';
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.users
    WHERE lower(name) = lower(v_clean_name) AND id <> p_user_id
  ) THEN
    RAISE EXCEPTION 'Dieser Spielername ist bereits vergeben. Bitte wähle einen anderen.';
  END IF;

  UPDATE public.users
  SET name = v_clean_name
  WHERE id = p_user_id
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_user.recovery_code,
    'created_at', v_user.created_at
  );
END;
$$;

GRANT EXECUTE ON FUNCTION public.update_player_name(UUID, TEXT, TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
