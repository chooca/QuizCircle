-- Konkrete automatische Löschroutinen für DSGVO-Datenminimierung:
-- 1. Abgeschlossene Datenschutz-/Kontaktanfragen (feedback_items mit '[Datenschutz] %' und status = 'done')
--    werden automatisch 30 Tage nach Abschluss gelöscht.
-- 2. Abgelaufene Einträge in public.rate_limits (pseudonymisierte IP-Hashes) werden automatisch
--    nach 24 Stunden ohne aktive Sperre gelöscht.

BEGIN;

CREATE OR REPLACE FUNCTION public._cleanup_privacy_and_rate_limits()
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_inquiries_deleted INTEGER := 0;
  v_rate_limits_deleted INTEGER := 0;
BEGIN
  -- 1. Abgeschlossene Datenschutzanfragen nach 30 Tagen automatisch löschen
  DELETE FROM public.feedback_items
  WHERE player_name LIKE '[Datenschutz] %'
    AND status = 'done'
    AND updated_at <= (NOW() - INTERVAL '30 days');

  GET DIAGNOSTICS v_inquiries_deleted = ROW_COUNT;

  -- 2. Abgelaufene Rate-Limit-Einträge (pseudonymisierte IP-Hashes) nach 24 Stunden löschen
  DELETE FROM public.rate_limits
  WHERE updated_at <= (NOW() - INTERVAL '24 hours')
    AND (locked_until IS NULL OR locked_until <= NOW());

  GET DIAGNOSTICS v_rate_limits_deleted = ROW_COUNT;

  RETURN jsonb_build_object(
    'privacy_inquiries_deleted', v_inquiries_deleted,
    'rate_limits_deleted', v_rate_limits_deleted
  );
END;
$function$;

REVOKE ALL ON FUNCTION public._cleanup_privacy_and_rate_limits() FROM PUBLIC, anon, authenticated;

-- Täglicher Bereinigungsjob (03:00 UTC / 04:00 MEZ)
SELECT cron.unschedule(jobname)
FROM cron.job
WHERE jobname = 'privacy_retention_cleanup';

SELECT cron.schedule(
  'privacy_retention_cleanup',
  '0 3 * * *',
  $$SELECT public._cleanup_privacy_and_rate_limits();$$
);

-- Einmal sofort ausführen
SELECT public._cleanup_privacy_and_rate_limits();

COMMIT;
