-- Automatisches Aufräumen abgelaufener Qu·Ci-Duelle (72-Stunden-Regel):
-- 1. Unbeantwortete Qu·Ci-Einladungen (status = 'pending', challenger = Qu·Ci) werden nach 72 Std. gelöscht.
-- 2. Aktive Duelle gegen Qu·Ci, in denen der Spieler 72 Std. inaktiv ist, werden mit Punktverlust gelöscht
--    (alle in diesem Duell erspielten Punkte des Spielers aus public.score_events werden entfernt).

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
  v_active_deleted INTEGER := 0;
  v_points_removed INTEGER := 0;
  v_duel RECORD;
  v_human_id UUID;
  v_deleted_pts INTEGER;
BEGIN
  -- Bot-ID auch bei pausiertem Bot ermitteln, damit alte Duelle nicht liegen bleiben
  SELECT id INTO v_bot_id
  FROM public.users
  WHERE name = 'Qu·Ci' AND COALESCE(is_bot, FALSE) = TRUE
  LIMIT 1;

  IF v_bot_id IS NULL THEN
    RETURN jsonb_build_object(
      'pending_deleted', 0,
      'active_deleted', 0,
      'score_events_deleted', 0
    );
  END IF;

  -- 1. Unbeantwortete Einladungen von Qu·Ci nach 72 Stunden zurückziehen/löschen
  DELETE FROM public.duels
  WHERE status = 'pending'
    AND challenger_id = v_bot_id
    AND created_at <= (NOW() - INTERVAL '72 hours');

  GET DIAGNOSTICS v_pending_deleted = ROW_COUNT;

  -- 2. Aktive Duelle gegen Qu·Ci mit 72 Std. Inaktivität des Spielers mit Punktverlust löschen
  FOR v_duel IN
    SELECT d.id, d.challenger_id, d.opponent_id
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

    -- Erspielte Duell-Punkte des Spielers vor dem Löschen des Duells entfernen
    -- (score_events.duel_id hat ON DELETE SET NULL, daher zwingend zuerst löschen!)
    IF v_human_id IS NOT NULL THEN
      DELETE FROM public.score_events
      WHERE duel_id = v_duel.id
        AND user_id = v_human_id;

      GET DIAGNOSTICS v_deleted_pts = ROW_COUNT;
      v_points_removed := v_points_removed + COALESCE(v_deleted_pts, 0);
    END IF;

    DELETE FROM public.duels WHERE id = v_duel.id;
    v_active_deleted := v_active_deleted + 1;
  END LOOP;

  RETURN jsonb_build_object(
    'pending_deleted', v_pending_deleted,
    'active_deleted', v_active_deleted,
    'score_events_deleted', v_points_removed
  );
END;
$function$;

REVOKE ALL ON FUNCTION public._quci_cleanup_expired_duels() FROM PUBLIC, anon, authenticated;

-- Im bestehenden 10-Minuten-Job von Qu·Ci direkt mit ausführen
SELECT cron.unschedule(jobname)
FROM cron.job
WHERE jobname = 'quci_play_duels';

SELECT cron.schedule(
  'quci_play_duels',
  '*/10 * * * *',
  $$SELECT public._quci_cleanup_expired_duels(); SELECT public._quci_play_duels();$$
);

-- Einmal sofort prüfen
SELECT public._quci_cleanup_expired_duels();

COMMIT;
