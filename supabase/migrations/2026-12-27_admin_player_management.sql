-- =============================================================================
-- MIGRATION: Admin-Verwaltung für Spielerzugänge
-- =============================================================================
-- Fügt sichere, passwortgeschützte RPC-Funktionen hinzu:
--   • admin_list_users: Alle Spieler inkl. Wiederherstellungscode & Statistiken
--   • admin_regenerate_recovery_code: Neuen Wiederherstellungscode generieren
--   • admin_update_user_access: Name, E-Mail & Opt-in eines Spielers bearbeiten
--   • admin_delete_user: Spieler inkl. Historie, Punkten & Duellen löschen
-- =============================================================================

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
  SET recovery_code = v_new_code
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
    'recovery_code', v_user.recovery_code,
    'created_at', v_user.created_at
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_update_user_access(
  p_admin_password TEXT,
  p_user_id UUID,
  p_name TEXT,
  p_email TEXT DEFAULT NULL,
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
    'recovery_code', v_user.recovery_code,
    'created_at', v_user.created_at
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_delete_user(
  p_admin_password TEXT,
  p_user_id UUID
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_deleted INTEGER;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  DELETE FROM public.users WHERE id = p_user_id;
  GET DIAGNOSTICS v_deleted = ROW_COUNT;

  IF v_deleted = 0 THEN
    RAISE EXCEPTION 'Spieler nicht gefunden.';
  END IF;

  RETURN TRUE;
END;
$$;

GRANT EXECUTE ON FUNCTION public.admin_list_users(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_regenerate_recovery_code(TEXT, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_update_user_access(TEXT, UUID, TEXT, TEXT, BOOLEAN) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_delete_user(TEXT, UUID) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
