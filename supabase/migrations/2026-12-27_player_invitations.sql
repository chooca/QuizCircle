-- =============================================================================
-- MIGRATION: Spieler-Einladungen & Tracking (wer hat wen eingeladen)
-- =============================================================================
-- Idempotent & abwärtskompatibel: Bestehende Spieler und Daten bleiben erhalten.
-- =============================================================================

-- 1. Spalte invited_by in public.users anlegen
ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS invited_by UUID REFERENCES public.users(id) ON DELETE SET NULL;

CREATE INDEX IF NOT EXISTS idx_users_invited_by ON public.users(invited_by);

-- 2. register_player um optionales p_invited_by erweitern
DROP FUNCTION IF EXISTS public.register_player(TEXT, TEXT, TEXT, BOOLEAN);

CREATE OR REPLACE FUNCTION public.register_player(
  p_group_code TEXT,
  p_name TEXT,
  p_email TEXT DEFAULT NULL,
  p_email_opt_in BOOLEAN DEFAULT FALSE,
  p_invited_by UUID DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_clean_name TEXT;
  v_clean_email TEXT;
  v_code TEXT;
  v_inviter_id UUID := NULL;
  v_user public.users%ROWTYPE;
BEGIN
  IF NOT public.verify_group_code(p_group_code) THEN
    RAISE EXCEPTION 'Der eingegebene Gruppen-Zugangscode ist nicht gültig.';
  END IF;

  v_clean_name := trim(coalesce(p_name, ''));
  IF length(v_clean_name) < 2 OR length(v_clean_name) > 28 THEN
    RAISE EXCEPTION 'Der Spielername muss zwischen 2 und 28 Zeichen lang sein.';
  END IF;

  IF EXISTS (SELECT 1 FROM public.users WHERE lower(name) = lower(v_clean_name)) THEN
    RAISE EXCEPTION 'Dieser Spielername ist bereits vergeben. Bitte wähle einen anderen oder stelle dein Profil mit dem Wiederherstellungscode wieder her.';
  END IF;

  IF p_invited_by IS NOT NULL THEN
    SELECT id INTO v_inviter_id FROM public.users WHERE id = p_invited_by;
  END IF;

  v_clean_email := NULLIF(trim(coalesce(p_email, '')), '');
  v_code := public._generate_recovery_code();

  INSERT INTO public.users (name, email, email_opt_in, recovery_code, invited_by)
  VALUES (
    v_clean_name,
    v_clean_email,
    coalesce(p_email_opt_in, FALSE) AND v_clean_email IS NOT NULL,
    v_code,
    v_inviter_id
  )
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_user.recovery_code,
    'invited_by', v_user.invited_by,
    'created_at', v_user.created_at
  );
END;
$$;

-- 3. Öffentliche Einladungs-Info (liefert nur Name & ID des Einladenden)
CREATE OR REPLACE FUNCTION public.get_invite_info(p_ref_user_id UUID)
RETURNS JSONB
LANGUAGE sql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
  SELECT jsonb_build_object(
    'inviter_id', u.id,
    'inviter_name', u.name
  )
  FROM public.users u
  WHERE u.id = p_ref_user_id
  LIMIT 1;
$$;

-- 4. Gruppen-Code sicher für eingeloggte Spieler abrufen (über Wiederherstellungscode geprüft)
CREATE OR REPLACE FUNCTION public.get_group_code_for_invite(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_norm_code TEXT;
  v_exists BOOLEAN;
  v_group_code TEXT;
BEGIN
  v_norm_code := upper(regexp_replace(coalesce(p_recovery_code, ''), '[^A-Za-z0-9]', '', 'g'));

  SELECT EXISTS (
    SELECT 1 FROM public.users
    WHERE id = p_user_id
      AND upper(replace(recovery_code, '-', '')) = v_norm_code
  ) INTO v_exists;

  IF NOT v_exists THEN
    RAISE EXCEPTION 'Profil oder Wiederherstellungscode ungültig.';
  END IF;

  SELECT value INTO v_group_code
  FROM public.app_settings
  WHERE key = 'group_access_code';

  RETURN v_group_code;
END;
$$;

-- 5. Liste der Spieler, die man selbst eingeladen hat
CREATE OR REPLACE FUNCTION public.get_my_referrals(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_norm_code TEXT;
  v_exists BOOLEAN;
  v_result JSONB;
BEGIN
  v_norm_code := upper(regexp_replace(coalesce(p_recovery_code, ''), '[^A-Za-z0-9]', '', 'g'));

  SELECT EXISTS (
    SELECT 1 FROM public.users
    WHERE id = p_user_id
      AND upper(replace(recovery_code, '-', '')) = v_norm_code
  ) INTO v_exists;

  IF NOT v_exists THEN
    RAISE EXCEPTION 'Profil oder Wiederherstellungscode ungültig.';
  END IF;

  SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
  INTO v_result
  FROM (
    SELECT id, name, created_at
    FROM public.users
    WHERE invited_by = p_user_id
    ORDER BY created_at DESC
  ) sub;

  RETURN v_result;
END;
$$;

-- 6. admin_list_users erweitern: zeigt invited_by, invited_by_name & invited_count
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
      u.recovery_code,
      u.invited_by,
      ui.name AS invited_by_name,
      COALESCE((
        SELECT COUNT(*)::BIGINT
        FROM public.users ref
        WHERE ref.invited_by = u.id
      ), 0) AS invited_count,
      u.created_at,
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

GRANT EXECUTE ON FUNCTION public.register_player(TEXT, TEXT, TEXT, BOOLEAN, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_invite_info(UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_group_code_for_invite(UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_referrals(UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_list_users(TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
