-- Admin kann bestehende Umfragen (Frage, Optionen, Modus, Ergebnisse, Enddatum) nachbearbeiten.
-- Bestehende Stimmen für weiterhin vorhandene Optionen-Indizes bleiben erhalten.

BEGIN;

CREATE OR REPLACE FUNCTION public.admin_update_poll(
  p_admin_password text,
  p_poll_id uuid,
  p_question text,
  p_options text[],
  p_allow_multiple boolean DEFAULT FALSE,
  p_hide_results_until_voted boolean DEFAULT FALSE,
  p_ends_at timestamptz DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_question text := trim(coalesce(p_question, ''));
  v_clean_opts jsonb;
  v_opt_count integer;
  v_poll public.polls%ROWTYPE;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT * INTO v_poll
  FROM public.polls
  WHERE id = p_poll_id
  FOR UPDATE;

  IF v_poll.id IS NULL THEN
    RAISE EXCEPTION 'Umfrage nicht gefunden.';
  END IF;

  IF char_length(v_question) < 3 OR char_length(v_question) > 220 THEN
    RAISE EXCEPTION 'Die Frage muss zwischen 3 und 220 Zeichen lang sein.';
  END IF;

  SELECT COALESCE(jsonb_agg(left(trim(o), 80)), '[]'::jsonb)
  INTO v_clean_opts
  FROM unnest(COALESCE(p_options, ARRAY[]::text[])) AS o
  WHERE trim(coalesce(o, '')) <> '';

  v_opt_count := jsonb_array_length(v_clean_opts);
  IF v_opt_count < 2 OR v_opt_count > 6 THEN
    RAISE EXCEPTION 'Bitte gib zwischen 2 und 6 Antwortoptionen an.';
  END IF;

  IF p_ends_at IS NOT NULL
     AND p_ends_at IS DISTINCT FROM v_poll.ends_at
     AND p_ends_at <= NOW()
  THEN
    RAISE EXCEPTION 'Das Enddatum muss in der Zukunft liegen.';
  END IF;

  -- Falls Optionen entfernt wurden, verwaiste Stimmen für entfernte Indizes bereinigen
  DELETE FROM public.poll_votes
  WHERE poll_id = p_poll_id
    AND option_index >= v_opt_count;

  UPDATE public.polls
  SET question = v_question,
      options = v_clean_opts,
      allow_multiple = COALESCE(p_allow_multiple, FALSE),
      hide_results_until_voted = COALESCE(p_hide_results_until_voted, FALSE),
      ends_at = p_ends_at
  WHERE id = p_poll_id
  RETURNING * INTO v_poll;

  RETURN public._build_poll_json(v_poll, NULL, TRUE);
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_update_poll(text, uuid, text, text[], boolean, boolean, timestamptz) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_update_poll(text, uuid, text, text[], boolean, boolean, timestamptz) TO anon, authenticated;

COMMIT;
