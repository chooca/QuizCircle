-- Harter Punkte-Reset im Adminbereich (abgesichert über Admin-Passwort).
-- Löscht alle score_events sowie abgeschlossene/aufgegebene Duelle (status IN ('completed', 'aborted')).
-- Optional:
--   p_delete_active_duels  = TRUE -> löscht auch offene/laufende Duelle ('pending', 'active').
--   p_reset_question_history = TRUE -> setzt user_question_history (Anti-Wiederholung) zurück.

CREATE OR REPLACE FUNCTION public.admin_hard_reset(
  p_admin_password TEXT,
  p_delete_active_duels BOOLEAN DEFAULT FALSE,
  p_reset_question_history BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_deleted_scores INTEGER := 0;
  v_deleted_duels INTEGER := 0;
  v_deleted_history INTEGER := 0;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  DELETE FROM public.score_events WHERE TRUE;
  GET DIAGNOSTICS v_deleted_scores = ROW_COUNT;

  IF coalesce(p_delete_active_duels, FALSE) THEN
    DELETE FROM public.duels WHERE TRUE;
  ELSE
    DELETE FROM public.duels WHERE status IN ('completed', 'aborted');
  END IF;
  GET DIAGNOSTICS v_deleted_duels = ROW_COUNT;

  IF coalesce(p_reset_question_history, FALSE) THEN
    DELETE FROM public.user_question_history WHERE TRUE;
    GET DIAGNOSTICS v_deleted_history = ROW_COUNT;
  END IF;

  -- Saison-Filter ebenfalls bereinigen, damit ein echter sauberer Neustart entsteht
  DELETE FROM public.app_settings WHERE key IN ('season_started_at', 'season_name');

  RETURN jsonb_build_object(
    'deleted_scores', v_deleted_scores,
    'deleted_duels', v_deleted_duels,
    'deleted_history', v_deleted_history
  );
END;
$$;

GRANT EXECUTE ON FUNCTION public.admin_hard_reset(TEXT, BOOLEAN, BOOLEAN) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
