-- =============================================================================
-- MIGRATION: E-Mail-Adresse nachträglich im Spielerprofil ändern / löschen
-- =============================================================================
-- Geschützt über den persönlichen Wiederherstellungscode des Spielers.
-- =============================================================================

CREATE OR REPLACE FUNCTION public.update_player_email(
  p_user_id UUID,
  p_recovery_code TEXT,
  p_email TEXT DEFAULT NULL,
  p_email_opt_in BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_norm_code TEXT;
  v_clean_email TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  v_norm_code := upper(regexp_replace(coalesce(p_recovery_code, ''), '[^A-Za-z0-9]', '', 'g'));
  v_clean_email := NULLIF(trim(coalesce(p_email, '')), '');

  SELECT * INTO v_user
  FROM public.users
  WHERE id = p_user_id
    AND upper(replace(recovery_code, '-', '')) = v_norm_code;

  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Profil oder Wiederherstellungscode ungültig.';
  END IF;

  IF v_clean_email IS NOT NULL AND v_clean_email !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$' THEN
    RAISE EXCEPTION 'Bitte gib eine gültige E-Mail-Adresse ein.';
  END IF;

  UPDATE public.users
  SET email = v_clean_email,
      email_opt_in = CASE WHEN v_clean_email IS NULL THEN FALSE ELSE coalesce(p_email_opt_in, FALSE) END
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

GRANT EXECUTE ON FUNCTION public.update_player_email(UUID, TEXT, TEXT, BOOLEAN) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
