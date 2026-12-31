-- Rate-limitiertes, scraper-freies Kontaktformular für Datenschutzanfragen
-- Die Kontakt-E-Mail des Betreibers muss nicht im Frontend-JavaScript ausgeliefert werden.
-- Anfragen landen mit priority = 'high' und Prefix '[Datenschutz]' im Admin-Postfach (feedback_items).

BEGIN;

CREATE OR REPLACE FUNCTION public.submit_privacy_inquiry_ip(
  p_name text,
  p_reply_contact text,
  p_message text,
  p_client_ip_hash text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_bucket TEXT := 'privacy_inquiry:' || COALESCE(NULLIF(trim(p_client_ip_hash), ''), 'unknown');
  v_limit public.rate_limits%ROWTYPE;
  v_name TEXT := left(trim(COALESCE(p_name, '')), 60);
  v_contact TEXT := left(trim(COALESCE(p_reply_contact, '')), 120);
  v_msg TEXT := trim(COALESCE(p_message, ''));
  v_combined TEXT;
BEGIN
  IF char_length(v_msg) < 10 THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Bitte schreibe mindestens 10 Zeichen.');
  END IF;
  IF char_length(v_msg) > 900 THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Deine Nachricht darf höchstens 900 Zeichen lang sein.');
  END IF;

  -- Strenges Rate-Limit pro IP-Hash: max. 3 Anfragen innerhalb von 60 Minuten
  SELECT * INTO v_limit
  FROM public.rate_limits
  WHERE bucket = v_bucket
  FOR UPDATE;

  IF v_limit.bucket IS NOT NULL THEN
    IF v_limit.window_started_at <= (NOW() - INTERVAL '60 minutes') THEN
      UPDATE public.rate_limits
      SET failed_attempts = 1,
          window_started_at = NOW(),
          locked_until = NULL,
          updated_at = NOW()
      WHERE bucket = v_bucket;
    ELSIF v_limit.failed_attempts >= 3 THEN
      RETURN jsonb_build_object(
        'ok', FALSE,
        'error', 'Zu viele Anfragen in kurzer Zeit. Bitte versuche es in einer Stunde erneut.'
      );
    ELSE
      UPDATE public.rate_limits
      SET failed_attempts = failed_attempts + 1,
          updated_at = NOW()
      WHERE bucket = v_bucket;
    END IF;
  ELSE
    INSERT INTO public.rate_limits (bucket, failed_attempts, window_started_at, locked_until, updated_at)
    VALUES (v_bucket, 1, NOW(), NULL, NOW());
  END IF;

  v_combined := CASE
    WHEN v_contact <> '' THEN format('[Rückmeldung: %s] %s', v_contact, v_msg)
    ELSE v_msg
  END;

  INSERT INTO public.feedback_items (user_id, player_name, category, message, status, priority)
  VALUES (
    NULL,
    '[Datenschutz] ' || CASE WHEN v_name <> '' THEN v_name ELSE 'Anonym' END,
    'question',
    left(v_combined, 1000),
    'open',
    'high'
  );

  RETURN jsonb_build_object('ok', TRUE);
END;
$function$;

-- Ausschließlich über die Edge Function (service_role) aufrufbar
REVOKE ALL ON FUNCTION public.submit_privacy_inquiry_ip(text, text, text, text) FROM PUBLIC, anon, authenticated;

COMMIT;
