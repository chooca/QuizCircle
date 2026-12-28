-- Account-Löschung durch Spieler selbst + Erhalt abgeschlossener Duelle ("Spieler ausgetreten")
-- Punkte der verbleibenden Spieler bleiben vollständig erhalten.

-- 1. Fremdschlüssel auf public.duels auf ON DELETE SET NULL umstellen,
--    damit abgeschlossene/abgebrochene Duelle nicht per CASCADE gelöscht werden.
ALTER TABLE public.duels
  ALTER COLUMN challenger_id DROP NOT NULL,
  ALTER COLUMN opponent_id DROP NOT NULL;

ALTER TABLE public.duels
  DROP CONSTRAINT IF EXISTS duels_challenger_id_fkey,
  ADD CONSTRAINT duels_challenger_id_fkey
    FOREIGN KEY (challenger_id) REFERENCES public.users(id) ON DELETE SET NULL;

ALTER TABLE public.duels
  DROP CONSTRAINT IF EXISTS duels_opponent_id_fkey,
  ADD CONSTRAINT duels_opponent_id_fkey
    FOREIGN KEY (opponent_id) REFERENCES public.users(id) ON DELETE SET NULL;

-- 2. _duel_player_next_round sicher gegen NULL user_id machen
CREATE OR REPLACE FUNCTION public._duel_player_next_round(
  p_duel public.duels,
  p_user_id UUID
)
RETURNS INTEGER
LANGUAGE plpgsql
SET search_path = public, extensions
AS $$
DECLARE
  v_total INTEGER := coalesce(p_duel.total_rounds, 4);
  v_is_challenger BOOLEAN;
  v_r INTEGER;
  v_round JSONB;
  v_ans JSONB;
BEGIN
  IF p_user_id IS NULL THEN
    RETURN NULL;
  END IF;

  v_is_challenger := (p_user_id = p_duel.challenger_id);

  FOR v_r IN 1..v_total LOOP
    SELECT elem INTO v_round
    FROM jsonb_array_elements(coalesce(p_duel.rounds_json, '[]'::jsonb)) elem
    WHERE (elem->>'round_number')::int = v_r
    LIMIT 1;

    IF v_round IS NULL THEN
      RETURN v_r;
    END IF;

    v_ans := CASE WHEN v_is_challenger THEN v_round->'challenger_answers' ELSE v_round->'opponent_answers' END;
    IF v_ans IS NULL OR jsonb_typeof(v_ans) <> 'array' THEN
      RETURN v_r;
    END IF;
  END LOOP;

  RETURN NULL;
END;
$$;

-- 3. list_user_duels: LEFT JOIN auf users + Fallback "Spieler ausgetreten"
CREATE OR REPLACE FUNCTION public.list_user_duels(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_expired RECORD;
  v_result JSONB;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  FOR v_expired IN
    SELECT id FROM public.duels
    WHERE (challenger_id = p_user_id OR opponent_id = p_user_id)
      AND status = 'active'
      AND close_deadline_at IS NOT NULL
      AND close_deadline_at <= NOW()
  LOOP
    PERFORM public.finalize_expired_duel(v_expired.id);
  END LOOP;

  SELECT coalesce(jsonb_agg(row_to_json(sub) ORDER BY sub.sort_order ASC, sub.updated_at DESC), '[]'::jsonb)
  INTO v_result
  FROM (
    SELECT
      d.id,
      d.challenger_id,
      coalesce(uc.name, 'Spieler ausgetreten') AS challenger_name,
      d.opponent_id,
      coalesce(uo.name, 'Spieler ausgetreten') AS opponent_name,
      d.status,
      d.duel_mode,
      d.difficulty,
      d.total_rounds,
      d.questions_per_round,
      d.current_round,
      d.current_turn_user_id,
      d.challenger_score,
      d.opponent_score,
      d.challenger_completed_at,
      d.opponent_completed_at,
      d.last_activity_at,
      d.close_announced_at,
      d.close_announced_by,
      ua.name AS close_announced_by_name,
      d.close_deadline_at,
      d.forfeited_by,
      CASE
        WHEN uf.name IS NOT NULL THEN uf.name
        WHEN d.status = 'aborted' AND (d.challenger_id IS NULL OR d.opponent_id IS NULL) THEN 'Spieler ausgetreten'
        ELSE NULL
      END AS forfeited_by_name,
      public._duel_player_next_round(d, p_user_id) AS my_next_round,
      public._duel_player_next_round(
        d,
        CASE WHEN d.challenger_id = p_user_id THEN d.opponent_id ELSE d.challenger_id END
      ) AS opponent_next_round,
      d.rounds_json,
      d.created_at,
      d.updated_at,
      CASE
        WHEN d.status = 'active' AND d.close_deadline_at IS NOT NULL AND d.close_announced_by <> p_user_id THEN 0
        WHEN d.status = 'active' AND public._duel_player_next_round(d, p_user_id) IS NOT NULL THEN 1
        WHEN d.status = 'pending' AND d.opponent_id = p_user_id THEN 2
        WHEN d.status = 'active' THEN 3
        WHEN d.status = 'pending' THEN 4
        ELSE 5
      END AS sort_order
    FROM public.duels d
    LEFT JOIN public.users uc ON uc.id = d.challenger_id
    LEFT JOIN public.users uo ON uo.id = d.opponent_id
    LEFT JOIN public.users uf ON uf.id = d.forfeited_by
    LEFT JOIN public.users ua ON ua.id = d.close_announced_by
    WHERE d.challenger_id = p_user_id OR d.opponent_id = p_user_id
    ORDER BY sort_order ASC, d.updated_at DESC
    LIMIT 40
  ) sub;

  RETURN v_result;
END;
$$;

-- 4. Interne Hilfsfunktion für saubere Kontolöschung (genutzt von Spieler & Admin)
CREATE OR REPLACE FUNCTION public._perform_user_deletion(p_user_id UUID)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_deleted_points INTEGER := 0;
  v_deleted_hearts INTEGER := 0;
  v_deleted_pending INTEGER := 0;
  v_aborted_active INTEGER := 0;
  v_deleted_users INTEGER := 0;
BEGIN
  IF NOT EXISTS (SELECT 1 FROM public.users WHERE id = p_user_id) THEN
    RAISE EXCEPTION 'Spieler nicht gefunden.';
  END IF;

  SELECT coalesce(sum(points), 0)::int INTO v_deleted_points
  FROM public.score_events
  WHERE user_id = p_user_id;

  SELECT count(*)::int INTO v_deleted_hearts
  FROM public.player_hearts
  WHERE recipient_id = p_user_id;

  -- Unbeantwortete Einladungen löschen
  DELETE FROM public.duels
  WHERE (challenger_id = p_user_id OR opponent_id = p_user_id)
    AND status = 'pending';
  GET DIAGNOSTICS v_deleted_pending = ROW_COUNT;

  -- Laufende Duelle sauber als abgebrochen beenden (Gegner behält seine Punkte!)
  UPDATE public.duels
  SET status = 'aborted',
      forfeited_by = p_user_id,
      close_announced_at = NULL,
      close_announced_by = NULL,
      close_deadline_at = NULL,
      current_turn_user_id = NULL,
      updated_at = NOW()
  WHERE (challenger_id = p_user_id OR opponent_id = p_user_id)
    AND status = 'active';
  GET DIAGNOSTICS v_aborted_active = ROW_COUNT;

  -- Spieler endgültig löschen:
  --  - score_events, user_question_history, empfangene player_hearts -> CASCADE gelöscht
  --  - duels (completed/aborted), gesendete player_hearts, feedback_items, users.invited_by -> SET NULL
  DELETE FROM public.users WHERE id = p_user_id;
  GET DIAGNOSTICS v_deleted_users = ROW_COUNT;

  IF v_deleted_users = 0 THEN
    RAISE EXCEPTION 'Spieler konnte nicht gelöscht werden.';
  END IF;

  RETURN jsonb_build_object(
    'deleted_points', v_deleted_points,
    'deleted_hearts', v_deleted_hearts,
    'deleted_pending_duels', v_deleted_pending,
    'aborted_active_duels', v_aborted_active
  );
END;
$$;

REVOKE EXECUTE ON FUNCTION public._perform_user_deletion(UUID) FROM PUBLIC, anon, authenticated;

-- 5. Öffentlicher RPC für Spieler: eigenen Account löschen (abgesichert per Recovery-Code)
CREATE OR REPLACE FUNCTION public.delete_my_account(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);
  RETURN public._perform_user_deletion(p_user_id);
END;
$$;

-- 6. admin_delete_user nutzt dieselbe saubere Löschlogik
CREATE OR REPLACE FUNCTION public.admin_delete_user(
  p_admin_password TEXT,
  p_user_id UUID
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
BEGIN
  PERFORM public._assert_admin(p_admin_password);
  PERFORM public._perform_user_deletion(p_user_id);
  RETURN TRUE;
END;
$$;
