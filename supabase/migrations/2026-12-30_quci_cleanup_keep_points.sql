-- Fairere 72-Stunden-Regel für Qu·Ci:
-- 1. Unbeantwortete Qu·Ci-Einladungen (status = 'pending', challenger = Qu·Ci) werden nach 72 Std. gelöscht.
-- 2. Aktive Duelle gegen Qu·Ci werden nach 72 Std. Inaktivität des Spielers OHNE Punktverlust abgebrochen
--    (bereits erspielte Rundenpunkte in public.score_events bleiben vollständig erhalten).

BEGIN;

CREATE OR REPLACE FUNCTION public._quci_cleanup_expired_duels()
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_bot_id UUID;
  v_pending_deleted INTEGER := 0;
  v_active_aborted INTEGER := 0;
  v_duel RECORD;
  v_human_id UUID;
BEGIN
  SELECT id INTO v_bot_id
  FROM public.users
  WHERE name = 'Qu·Ci' AND COALESCE(is_bot, FALSE) = TRUE
  LIMIT 1;

  IF v_bot_id IS NULL THEN
    RETURN jsonb_build_object(
      'pending_deleted', 0,
      'active_aborted', 0
    );
  END IF;

  -- 1. Unbeantwortete Einladungen von Qu·Ci nach 72 Stunden zurückziehen/löschen
  DELETE FROM public.duels
  WHERE status = 'pending'
    AND challenger_id = v_bot_id
    AND created_at <= (NOW() - INTERVAL '72 hours');

  GET DIAGNOSTICS v_pending_deleted = ROW_COUNT;

  -- 2. Aktive Duelle gegen Qu·Ci nach 72 Std. Inaktivität fair ohne Punktverlust abbrechen
  FOR v_duel IN
    SELECT d.id, d.challenger_id, d.opponent_id, d.challenger_score, d.opponent_score
    FROM public.duels d
    WHERE d.status = 'active'
      AND (d.challenger_id = v_bot_id OR d.opponent_id = v_bot_id)
      AND COALESCE(d.last_activity_at, d.updated_at, d.created_at) <= (NOW() - INTERVAL '72 hours')
    FOR UPDATE
  LOOP
    v_human_id := CASE
      WHEN v_duel.challenger_id = v_bot_id THEN v_duel.opponent_id
      ELSE v_duel.challenger_id
    END;

    -- Bereits erspielte Punkte in public.score_events bleiben bewusst erhalten!
    UPDATE public.duels
    SET status = 'aborted',
        forfeited_by = v_human_id,
        current_turn_user_id = NULL,
        close_announced_at = NULL,
        close_announced_by = NULL,
        close_deadline_at = NULL,
        updated_at = NOW()
    WHERE id = v_duel.id;

    v_active_aborted := v_active_aborted + 1;
  END LOOP;

  RETURN jsonb_build_object(
    'pending_deleted', v_pending_deleted,
    'active_aborted', v_active_aborted
  );
END;
$function$;

REVOKE ALL ON FUNCTION public._quci_cleanup_expired_duels() FROM PUBLIC, anon, authenticated;

COMMIT;
