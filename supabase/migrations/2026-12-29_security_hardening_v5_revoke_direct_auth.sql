-- Sicherheits-Härtung v5:
-- Direkte Ausführung der ungeschützten Auth-RPCs für PUBLIC/anon/authenticated entziehen.
-- Alle Anmeldungen und Code-Prüfungen laufen ab sofort ausschließlich über die
-- IP-rate-limitierte Edge Function `auth-gateway` (service_role -> *_ip RPCs).

BEGIN;

REVOKE ALL ON FUNCTION public.admin_login(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.verify_admin_password(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.verify_group_code(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.recover_player(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.register_player(TEXT, TEXT, TEXT, BOOLEAN, UUID) FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.admin_login(TEXT) TO service_role;
GRANT EXECUTE ON FUNCTION public.verify_admin_password(TEXT) TO service_role;
GRANT EXECUTE ON FUNCTION public.verify_group_code(TEXT) TO service_role;
GRANT EXECUTE ON FUNCTION public.recover_player(TEXT) TO service_role;
GRANT EXECUTE ON FUNCTION public.register_player(TEXT, TEXT, TEXT, BOOLEAN, UUID) TO service_role;

NOTIFY pgrst, 'reload schema';

COMMIT;
