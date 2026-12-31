-- Umfragen / Voting-System für QuizCircle
-- Tabellen: public.polls, public.poll_votes (RLS aktiv, 0 direkte Tabellenrechte)
-- Admin legt fest, ob Einfach- oder Mehrfachauswahl erlaubt ist.

BEGIN;

CREATE TABLE IF NOT EXISTS public.polls (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  question text NOT NULL CHECK (char_length(trim(question)) BETWEEN 3 AND 220),
  options jsonb NOT NULL CHECK (jsonb_typeof(options) = 'array' AND jsonb_array_length(options) BETWEEN 2 AND 6),
  allow_multiple boolean NOT NULL DEFAULT FALSE,
  hide_results_until_voted boolean NOT NULL DEFAULT FALSE,
  is_open boolean NOT NULL DEFAULT TRUE,
  ends_at timestamptz NULL,
  created_at timestamptz NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.poll_votes (
  poll_id uuid NOT NULL REFERENCES public.polls(id) ON DELETE CASCADE,
  user_id uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  option_index integer NOT NULL CHECK (option_index >= 0 AND option_index < 6),
  voted_at timestamptz NOT NULL DEFAULT NOW(),
  PRIMARY KEY (poll_id, user_id, option_index)
);

CREATE INDEX IF NOT EXISTS poll_votes_poll_id_idx ON public.poll_votes (poll_id);
CREATE INDEX IF NOT EXISTS poll_votes_user_id_idx ON public.poll_votes (user_id);

ALTER TABLE public.polls ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.poll_votes ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.polls FROM PUBLIC, anon, authenticated;
REVOKE ALL ON TABLE public.poll_votes FROM PUBLIC, anon, authenticated;

-- Hilfsfunktion: baut JSON-Antwort für eine Umfrage aus Spielersicht (anonymisiert)
CREATE OR REPLACE FUNCTION public._build_poll_json(
  p_poll public.polls,
  p_user_id uuid,
  p_is_admin boolean DEFAULT FALSE
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_opt_count integer := jsonb_array_length(p_poll.options);
  v_my_votes jsonb := '[]'::jsonb;
  v_has_voted boolean := FALSE;
  v_effectively_open boolean := p_poll.is_open AND (p_poll.ends_at IS NULL OR p_poll.ends_at > NOW());
  v_hide_counts boolean := FALSE;
  v_total_voters integer := 0;
  v_total_votes integer := 0;
  v_counts jsonb := '[]'::jsonb;
BEGIN
  IF p_user_id IS NOT NULL THEN
    SELECT COALESCE(jsonb_agg(pv.option_index ORDER BY pv.option_index), '[]'::jsonb)
    INTO v_my_votes
    FROM public.poll_votes pv
    WHERE pv.poll_id = p_poll.id
      AND pv.user_id = p_user_id;
    v_has_voted := (jsonb_array_length(v_my_votes) > 0);
  END IF;

  SELECT
    COUNT(DISTINCT pv.user_id)::int,
    COUNT(*)::int
  INTO v_total_voters, v_total_votes
  FROM public.poll_votes pv
  WHERE pv.poll_id = p_poll.id;

  v_hide_counts := (NOT p_is_admin)
    AND p_poll.hide_results_until_voted
    AND v_effectively_open
    AND (NOT v_has_voted);

  IF v_hide_counts THEN
    SELECT COALESCE(jsonb_agg(0 ORDER BY idx), '[]'::jsonb)
    INTO v_counts
    FROM generate_series(0, v_opt_count - 1) AS idx;
  ELSE
    SELECT COALESCE(
      jsonb_agg(
        COALESCE((
          SELECT COUNT(*)::int
          FROM public.poll_votes pv
          WHERE pv.poll_id = p_poll.id AND pv.option_index = idx
        ), 0)
        ORDER BY idx
      ),
      '[]'::jsonb
    )
    INTO v_counts
    FROM generate_series(0, v_opt_count - 1) AS idx;
  END IF;

  RETURN jsonb_build_object(
    'id', p_poll.id,
    'question', p_poll.question,
    'options', p_poll.options,
    'allow_multiple', p_poll.allow_multiple,
    'hide_results_until_voted', p_poll.hide_results_until_voted,
    'is_open', v_effectively_open,
    'is_open_flag', p_poll.is_open,
    'ends_at', p_poll.ends_at,
    'created_at', p_poll.created_at,
    'my_votes', v_my_votes,
    'total_voters', v_total_voters,
    'total_votes', v_total_votes,
    'results_hidden', v_hide_counts,
    'counts', v_counts
  );
END;
$function$;

REVOKE ALL ON FUNCTION public._build_poll_json(public.polls, uuid, boolean) FROM PUBLIC, anon, authenticated;

-- Spieler: aktive (und kürzlich beendete) Umfragen laden
CREATE OR REPLACE FUNCTION public.get_active_polls(
  p_user_id uuid,
  p_recovery_code text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  RETURN COALESCE(
    (
      SELECT jsonb_agg(
        public._build_poll_json(p, p_user_id, FALSE)
        ORDER BY
          (p.is_open AND (p.ends_at IS NULL OR p.ends_at > NOW())) DESC,
          p.created_at DESC
      )
      FROM public.polls p
      WHERE (p.is_open AND (p.ends_at IS NULL OR p.ends_at > NOW()))
         OR COALESCE(p.ends_at, p.created_at) >= NOW() - INTERVAL '2 days'
    ),
    '[]'::jsonb
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.get_active_polls(uuid, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_active_polls(uuid, text) TO anon, authenticated;

-- Spieler: Stimme(n) abgeben oder ändern
CREATE OR REPLACE FUNCTION public.cast_poll_vote(
  p_user_id uuid,
  p_recovery_code text,
  p_poll_id uuid,
  p_option_indices integer[]
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_poll public.polls%ROWTYPE;
  v_opt_count integer;
  v_clean_indices integer[];
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_poll FROM public.polls WHERE id = p_poll_id FOR UPDATE;
  IF v_poll.id IS NULL THEN
    RAISE EXCEPTION 'Umfrage nicht gefunden.';
  END IF;

  IF NOT v_poll.is_open OR (v_poll.ends_at IS NOT NULL AND v_poll.ends_at <= NOW()) THEN
    RAISE EXCEPTION 'Diese Umfrage ist bereits geschlossen.';
  END IF;

  v_opt_count := jsonb_array_length(v_poll.options);

  SELECT COALESCE(array_agg(DISTINCT idx ORDER BY idx), ARRAY[]::integer[])
  INTO v_clean_indices
  FROM unnest(COALESCE(p_option_indices, ARRAY[]::integer[])) AS idx
  WHERE idx >= 0 AND idx < v_opt_count;

  IF NOT v_poll.allow_multiple AND COALESCE(array_length(v_clean_indices, 1), 0) > 1 THEN
    RAISE EXCEPTION 'Bei dieser Umfrage ist nur eine Antwort erlaubt.';
  END IF;

  DELETE FROM public.poll_votes
  WHERE poll_id = p_poll_id AND user_id = p_user_id;

  IF COALESCE(array_length(v_clean_indices, 1), 0) > 0 THEN
    INSERT INTO public.poll_votes (poll_id, user_id, option_index, voted_at)
    SELECT p_poll_id, p_user_id, idx, NOW()
    FROM unnest(v_clean_indices) AS idx;
  END IF;

  RETURN public._build_poll_json(v_poll, p_user_id, FALSE);
END;
$function$;

REVOKE ALL ON FUNCTION public.cast_poll_vote(uuid, text, uuid, integer[]) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.cast_poll_vote(uuid, text, uuid, integer[]) TO anon, authenticated;

-- Admin: alle Umfragen inkl. Auswertung laden
CREATE OR REPLACE FUNCTION public.admin_list_polls(p_admin_password text)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  RETURN COALESCE(
    (
      SELECT jsonb_agg(
        public._build_poll_json(p, NULL, TRUE)
        ORDER BY p.is_open DESC, p.created_at DESC
      )
      FROM public.polls p
    ),
    '[]'::jsonb
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_list_polls(text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_list_polls(text) TO anon, authenticated;

-- Admin: neue Umfrage erstellen
CREATE OR REPLACE FUNCTION public.admin_create_poll(
  p_admin_password text,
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

  IF p_ends_at IS NOT NULL AND p_ends_at <= NOW() THEN
    RAISE EXCEPTION 'Das Enddatum muss in der Zukunft liegen.';
  END IF;

  INSERT INTO public.polls (
    question, options, allow_multiple, hide_results_until_voted, is_open, ends_at
  )
  VALUES (
    v_question,
    v_clean_opts,
    COALESCE(p_allow_multiple, FALSE),
    COALESCE(p_hide_results_until_voted, FALSE),
    TRUE,
    p_ends_at
  )
  RETURNING * INTO v_poll;

  RETURN public._build_poll_json(v_poll, NULL, TRUE);
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_create_poll(text, text, text[], boolean, boolean, timestamptz) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_create_poll(text, text, text[], boolean, boolean, timestamptz) TO anon, authenticated;

-- Admin: Umfrage schließen oder wieder öffnen
CREATE OR REPLACE FUNCTION public.admin_set_poll_open(
  p_admin_password text,
  p_poll_id uuid,
  p_is_open boolean
)
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_next boolean := COALESCE(p_is_open, FALSE);
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  UPDATE public.polls
  SET is_open = v_next
  WHERE id = p_poll_id;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Umfrage nicht gefunden.';
  END IF;

  RETURN v_next;
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_set_poll_open(text, uuid, boolean) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_set_poll_open(text, uuid, boolean) TO anon, authenticated;

-- Admin: Umfrage löschen
CREATE OR REPLACE FUNCTION public.admin_delete_poll(
  p_admin_password text,
  p_poll_id uuid
)
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  DELETE FROM public.polls WHERE id = p_poll_id;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'Umfrage nicht gefunden.';
  END IF;

  RETURN TRUE;
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_delete_poll(text, uuid) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_delete_poll(text, uuid) TO anon, authenticated;

COMMIT;
