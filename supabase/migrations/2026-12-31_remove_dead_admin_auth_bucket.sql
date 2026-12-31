-- Entfernt den toten globalen 'admin_auth'-Rate-Limit-Check aus _assert_admin.
-- Admin-Logins sind bereits pro gehashter Client-IP über admin_login_ip
-- ('admin_auth:<ip_hash>') im auth-gateway Edge-Function-Pfad abgesichert.

BEGIN;

CREATE OR REPLACE FUNCTION public._assert_admin(p_admin_password text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_token_hash TEXT;
  v_valid BOOLEAN := FALSE;
BEGIN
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
$function$;

REVOKE ALL ON FUNCTION public._assert_admin(text) FROM PUBLIC, anon, authenticated;

COMMIT;
