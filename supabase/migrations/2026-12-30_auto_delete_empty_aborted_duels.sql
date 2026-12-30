-- Leere abgebrochene 0:0-Duelle bereinigen und künftig bei Aufgabe direkt löschen:
-- Wenn bei forfeit_duel nach Abzug der Punkte beide Spielstände 0 sind und
-- keine score_events für dieses Duell existieren, wird das Duell direkt entfernt.

BEGIN;

DELETE FROM public.duels d
WHERE d.status = 'aborted'
  AND d.challenger_score = 0
  AND d.opponent_score = 0
  AND NOT EXISTS (SELECT 1 FROM public.score_events se WHERE se.duel_id = d.id)
  AND NOT EXISTS (SELECT 1 FROM public.player_hearts ph WHERE ph.duel_id = d.id);

CREATE OR REPLACE FUNCTION public.forfeit_duel(
  p_duel_id UUID,
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_is_challenger BOOLEAN;
  v_lost_points INTEGER := 0;
  v_deleted_points INTEGER := 0;
  v_new_challenger_score INTEGER;
  v_new_opponent_score INTEGER;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RAISE EXCEPTION 'Nur laufende Duelle können aufgegeben werden.';
  END IF;

  v_is_challenger := (p_user_id = v_duel.challenger_id);
  IF NOT v_is_challenger AND p_user_id <> v_duel.opponent_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  v_lost_points := CASE WHEN v_is_challenger THEN v_duel.challenger_score ELSE v_duel.opponent_score END;

  SELECT COALESCE(SUM(points), 0)::int INTO v_deleted_points
  FROM public.score_events
  WHERE duel_id = p_duel_id AND user_id = p_user_id;

  DELETE FROM public.score_events
  WHERE duel_id = p_duel_id AND user_id = p_user_id;

  IF v_deleted_points = 0 AND v_lost_points > 0 THEN
    INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
    VALUES (p_user_id, -v_lost_points, 'duel_bonus', NULL, p_duel_id, NOW());
  END IF;

  v_new_challenger_score := CASE WHEN v_is_challenger THEN 0 ELSE v_duel.challenger_score END;
  v_new_opponent_score := CASE WHEN v_is_challenger THEN v_duel.opponent_score ELSE 0 END;

  -- Wenn es ein leeres 0:0-Duell ohne Punkte-Einträge & Herzen ist, direkt löschen
  IF v_new_challenger_score = 0
     AND v_new_opponent_score = 0
     AND v_lost_points = 0
     AND NOT EXISTS (SELECT 1 FROM public.score_events se WHERE se.duel_id = p_duel_id)
     AND NOT EXISTS (SELECT 1 FROM public.player_hearts ph WHERE ph.duel_id = p_duel_id)
  THEN
    DELETE FROM public.duels WHERE id = v_duel.id;

    RETURN jsonb_build_object(
      'duel_id', v_duel.id,
      'status', 'aborted',
      'deleted', TRUE,
      'forfeited_by', p_user_id,
      'lost_points', 0
    );
  END IF;

  UPDATE public.duels
  SET status = 'aborted',
      forfeited_by = p_user_id,
      current_turn_user_id = NULL,
      challenger_score = v_new_challenger_score,
      opponent_score = v_new_opponent_score,
      updated_at = NOW()
  WHERE id = v_duel.id
  RETURNING * INTO v_duel;

  RETURN jsonb_build_object(
    'duel_id', v_duel.id,
    'status', v_duel.status,
    'deleted', FALSE,
    'forfeited_by', v_duel.forfeited_by,
    'lost_points', v_lost_points
  );
END;
$$;

REVOKE ALL ON FUNCTION public.forfeit_duel(UUID, UUID, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.forfeit_duel(UUID, UUID, TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';

COMMIT;
