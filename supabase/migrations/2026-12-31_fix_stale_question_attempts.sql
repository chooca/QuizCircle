-- Behebt hängende / veraltete unbeantwortete Frageversuche (z. B. nach Tab-Wechsel oder Deploy):
-- Wenn ein unbeantworteter question_attempts-Eintrag älter als 5 Minuten ist, wird issued_at
-- bei mark_question_issued() sauber auf NOW() zurückgesetzt, damit der Spieler keinen
-- automatischen Timeout (0 Punkte) kassiert.

BEGIN;

CREATE OR REPLACE FUNCTION public.mark_question_issued(
  p_user_id uuid,
  p_question_id uuid,
  p_recovery_code text,
  p_duel_id uuid DEFAULT NULL::uuid,
  p_mode text DEFAULT 'single'::text
)
RETURNS timestamp with time zone
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_issued_at TIMESTAMPTZ;
  v_duel public.duels%ROWTYPE;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  IF NOT EXISTS (SELECT 1 FROM public.questions WHERE id = p_question_id) THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  IF p_duel_id IS NULL THEN
    INSERT INTO public.question_attempts (user_id, question_id, duel_id, mode, issued_at)
    VALUES (p_user_id, p_question_id, NULL, v_safe_mode, NOW())
    ON CONFLICT (user_id, question_id) WHERE (duel_id IS NULL AND answered_at IS NULL)
    DO UPDATE SET
      issued_at = CASE
        WHEN public.question_attempts.issued_at < NOW() - INTERVAL '5 minutes' THEN NOW()
        ELSE public.question_attempts.issued_at
      END,
      mode = CASE
        WHEN public.question_attempts.issued_at < NOW() - INTERVAL '5 minutes' THEN EXCLUDED.mode
        ELSE public.question_attempts.mode
      END,
      time_joker_used = CASE
        WHEN public.question_attempts.issued_at < NOW() - INTERVAL '5 minutes' THEN FALSE
        ELSE public.question_attempts.time_joker_used
      END;

    SELECT issued_at INTO v_issued_at
    FROM public.question_attempts
    WHERE user_id = p_user_id AND question_id = p_question_id AND duel_id IS NULL AND answered_at IS NULL
    LIMIT 1;
  ELSE
    SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id;
    IF v_duel.id IS NULL THEN
      RAISE EXCEPTION 'Duell nicht gefunden.';
    END IF;
    IF v_duel.status <> 'active' THEN
      RAISE EXCEPTION 'Dieses Duell ist nicht mehr aktiv.';
    END IF;
    IF p_user_id <> v_duel.challenger_id AND p_user_id <> v_duel.opponent_id THEN
      RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
    END IF;

    INSERT INTO public.question_attempts (user_id, question_id, duel_id, mode, issued_at)
    VALUES (p_user_id, p_question_id, p_duel_id, v_safe_mode, NOW())
    ON CONFLICT (user_id, question_id, duel_id) WHERE (duel_id IS NOT NULL AND answered_at IS NULL)
    DO UPDATE SET
      issued_at = CASE
        WHEN public.question_attempts.issued_at < NOW() - INTERVAL '5 minutes' THEN NOW()
        ELSE public.question_attempts.issued_at
      END,
      mode = CASE
        WHEN public.question_attempts.issued_at < NOW() - INTERVAL '5 minutes' THEN EXCLUDED.mode
        ELSE public.question_attempts.mode
      END,
      time_joker_used = CASE
        WHEN public.question_attempts.issued_at < NOW() - INTERVAL '5 minutes' THEN FALSE
        ELSE public.question_attempts.time_joker_used
      END;

    SELECT issued_at INTO v_issued_at
    FROM public.question_attempts
    WHERE user_id = p_user_id AND question_id = p_question_id AND duel_id = p_duel_id AND answered_at IS NULL
    LIMIT 1;
  END IF;

  RETURN coalesce(v_issued_at, NOW());
END;
$function$;

REVOKE ALL ON FUNCTION public.mark_question_issued(uuid, uuid, text, uuid, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.mark_question_issued(uuid, uuid, text, uuid, text) TO anon, authenticated;

COMMIT;
