-- =============================================================================
-- MIGRATION: Komplett asynchrone Duelle (kein Warten pro Runde)
--            + 48h-Frist, Abschluss-Ankündigung & 24h-Nachfrist
-- =============================================================================
-- Idempotent & abwärtskompatibel: Alle bestehenden Spieler, Punkte und Duelle
-- bleiben vollständig erhalten.
-- =============================================================================

-- 1. Neue Spalten für unabhängigen Fortschritt & Abschluss-Ankündigung
ALTER TABLE public.duels
  ADD COLUMN IF NOT EXISTS challenger_completed_at TIMESTAMPTZ,
  ADD COLUMN IF NOT EXISTS opponent_completed_at TIMESTAMPTZ,
  ADD COLUMN IF NOT EXISTS last_activity_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  ADD COLUMN IF NOT EXISTS close_announced_at TIMESTAMPTZ,
  ADD COLUMN IF NOT EXISTS close_announced_by UUID REFERENCES public.users(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS close_deadline_at TIMESTAMPTZ;

-- Bestehende Duelle initialisieren: last_activity_at = updated_at
UPDATE public.duels
SET last_activity_at = COALESCE(updated_at, created_at, NOW())
WHERE last_activity_at IS NULL;

-- 2. Hilfsfunktion: nächste ungespielte Runde eines Spielers ermitteln (1..4, oder NULL wenn fertig)
CREATE OR REPLACE FUNCTION public._duel_player_next_round(
  p_duel public.duels,
  p_user_id UUID
)
RETURNS INTEGER
LANGUAGE plpgsql
IMMUTABLE
AS $$
DECLARE
  v_is_challenger BOOLEAN := (p_user_id = p_duel.challenger_id);
  v_rounds JSONB := coalesce(p_duel.rounds_json, '[]'::jsonb);
  v_r INTEGER;
  v_idx INTEGER;
  v_round JSONB;
  v_ans JSONB;
BEGIN
  FOR v_r IN 1..4 LOOP
    v_round := NULL;
    FOR v_idx IN 0..(jsonb_array_length(v_rounds) - 1) LOOP
      IF (v_rounds -> v_idx ->> 'round_number')::int = v_r THEN
        v_round := v_rounds -> v_idx;
        EXIT;
      END IF;
    END LOOP;

    IF v_round IS NULL THEN
      RETURN v_r;
    END IF;

    v_ans := CASE WHEN v_is_challenger THEN v_round -> 'challenger_answers' ELSE v_round -> 'opponent_answers' END;
    IF v_ans IS NULL OR jsonb_typeof(v_ans) <> 'array' THEN
      RETURN v_r;
    END IF;
  END LOOP;

  RETURN NULL;
END;
$$;

-- 3. Hilfsfunktion: Abgelaufene 24h-Nachfrist automatisch abschließen
--    (entfernt Punkte des inaktiven Gegners, der Ankündigende behält seine Punkte!)
CREATE OR REPLACE FUNCTION public.finalize_expired_duel(p_duel_id UUID)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_inactive_id UUID;
  v_is_challenger_inactive BOOLEAN;
  v_lost_points INTEGER := 0;
  v_deleted_points INTEGER := 0;
BEGIN
  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RETURN jsonb_build_object('status', v_duel.status, 'finalized', FALSE);
  END IF;
  IF v_duel.close_deadline_at IS NULL OR v_duel.close_deadline_at > NOW() THEN
    RAISE EXCEPTION 'Die 24-Stunden-Nachfrist ist noch nicht abgelaufen.';
  END IF;

  v_inactive_id := CASE
    WHEN v_duel.close_announced_by = v_duel.challenger_id THEN v_duel.opponent_id
    ELSE v_duel.challenger_id
  END;
  v_is_challenger_inactive := (v_inactive_id = v_duel.challenger_id);

  v_lost_points := CASE WHEN v_is_challenger_inactive THEN v_duel.challenger_score ELSE v_duel.opponent_score END;

  SELECT COALESCE(SUM(points), 0)::int INTO v_deleted_points
  FROM public.score_events
  WHERE duel_id = p_duel_id AND user_id = v_inactive_id;

  DELETE FROM public.score_events
  WHERE duel_id = p_duel_id AND user_id = v_inactive_id;

  IF v_deleted_points = 0 AND v_lost_points > 0 THEN
    INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
    VALUES (v_inactive_id, -v_lost_points, 'duel_bonus', NULL, p_duel_id, NOW());
  END IF;

  UPDATE public.duels
  SET status = 'aborted',
      forfeited_by = v_inactive_id,
      current_turn_user_id = NULL,
      challenger_score = CASE WHEN v_is_challenger_inactive THEN 0 ELSE challenger_score END,
      opponent_score = CASE WHEN v_is_challenger_inactive THEN opponent_score ELSE 0 END,
      updated_at = NOW()
  WHERE id = v_duel.id
  RETURNING * INTO v_duel;

  RETURN jsonb_build_object(
    'duel_id', v_duel.id,
    'status', v_duel.status,
    'forfeited_by', v_inactive_id,
    'lost_points', v_lost_points,
    'finalized', TRUE
  );
END;
$$;

-- 4. Abschluss eines Duells nach 48h Inaktivität ankündigen -> 24h Nachfrist für den Gegner
CREATE OR REPLACE FUNCTION public.announce_duel_close(
  p_duel_id UUID,
  p_user_id UUID
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_is_challenger BOOLEAN;
  v_my_next_round INTEGER;
  v_opp_next_round INTEGER;
  v_deadline TIMESTAMPTZ;
BEGIN
  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RAISE EXCEPTION 'Nur laufende Duelle können zum Abschluss angekündigt werden.';
  END IF;

  v_is_challenger := (p_user_id = v_duel.challenger_id);
  IF NOT v_is_challenger AND p_user_id <> v_duel.opponent_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  IF v_duel.close_announced_at IS NOT NULL THEN
    RAISE EXCEPTION 'Der Abschluss dieses Duells wurde bereits angekündigt.';
  END IF;

  v_my_next_round := public._duel_player_next_round(
    v_duel,
    p_user_id
  );
  v_opp_next_round := public._duel_player_next_round(
    v_duel,
    CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END
  );

  IF v_opp_next_round IS NULL THEN
    RAISE EXCEPTION 'Dein Gegner hat bereits alle Runden abgeschlossen.';
  END IF;

  IF v_my_next_round IS NOT NULL AND v_my_next_round <= v_opp_next_round THEN
    RAISE EXCEPTION 'Du musst zuerst selbst weiter sein als dein Gegner (oder alle 4 Runden beendet haben).';
  END IF;

  IF COALESCE(v_duel.last_activity_at, v_duel.updated_at, v_duel.created_at) > NOW() - INTERVAL '48 hours' THEN
    RAISE EXCEPTION 'Der Abschluss kann erst nach 48 Stunden Inaktivität angekündigt werden.';
  END IF;

  v_deadline := NOW() + INTERVAL '24 hours';

  UPDATE public.duels
  SET close_announced_at = NOW(),
      close_announced_by = p_user_id,
      close_deadline_at = v_deadline,
      updated_at = NOW()
  WHERE id = v_duel.id
  RETURNING * INTO v_duel;

  RETURN jsonb_build_object(
    'duel_id', v_duel.id,
    'close_announced_at', v_duel.close_announced_at,
    'close_announced_by', v_duel.close_announced_by,
    'close_deadline_at', v_duel.close_deadline_at
  );
END;
$$;

-- 5. start_duel_round: erlaubt beiden Spielern unabhängiges Durchspielen aller 4 Runden!
CREATE OR REPLACE FUNCTION public.start_duel_round(
  p_duel_id UUID,
  p_user_id UUID,
  p_topic_id UUID DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_rounds JSONB;
  v_next_round INTEGER;
  v_existing_round JSONB := NULL;
  v_round_idx INTEGER;
  v_question_ids JSONB;
  v_questions JSONB;
  v_topic_name TEXT := 'Gemischte Fragen';
  v_mode TEXT := 'mixed';
  v_pool JSONB;
  v_pool_reset BOOLEAN := FALSE;
  v_new_round JSONB;
BEGIN
  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RAISE EXCEPTION 'Dieses Duell ist bereits beendet.';
  END IF;
  IF p_user_id <> v_duel.challenger_id AND p_user_id <> v_duel.opponent_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  v_next_round := public._duel_player_next_round(v_duel, p_user_id);
  IF v_next_round IS NULL THEN
    RAISE EXCEPTION 'Du hast bereits alle 4 Runden in diesem Duell abgeschlossen.';
  END IF;

  v_rounds := coalesce(v_duel.rounds_json, '[]'::jsonb);

  FOR v_round_idx IN 0..(jsonb_array_length(v_rounds) - 1) LOOP
    IF (v_rounds -> v_round_idx ->> 'round_number')::int = v_next_round THEN
      v_existing_round := v_rounds -> v_round_idx;
      EXIT;
    END IF;
  END LOOP;

  IF v_existing_round IS NOT NULL THEN
    -- Runde existiert bereits: exakt dieselben 3 Fragen liefern
    v_question_ids := v_existing_round -> 'question_ids';
    v_mode := coalesce(v_existing_round ->> 'mode', 'mixed');
    v_topic_name := coalesce(v_existing_round ->> 'topic_name', 'Gemischte Fragen');

    SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
    INTO v_questions
    FROM (
      SELECT
        q.id,
        q.topic_id,
        t.name AS topic_name,
        q.question_text,
        q.option_a,
        q.option_b,
        q.option_c,
        q.option_d,
        q.difficulty
      FROM jsonb_array_elements_text(v_question_ids) WITH ORDINALITY AS x(qid, ord)
      JOIN public.questions q ON q.id = x.qid::uuid
      JOIN public.topics t ON t.id = q.topic_id
      ORDER BY x.ord ASC
    ) sub;

    RETURN jsonb_build_object(
      'duel_id', v_duel.id,
      'round_number', v_next_round,
      'topic_id', NULLIF(v_existing_round ->> 'topic_id', '')::uuid,
      'topic_name', v_topic_name,
      'mode', v_mode,
      'pool_reset', FALSE,
      'questions', v_questions
    );
  END IF;

  -- Neue Runde anlegen: Fragen aus Pool ziehen
  IF p_topic_id IS NOT NULL THEN
    SELECT name INTO v_topic_name FROM public.topics WHERE id = p_topic_id;
    v_mode := 'single';
  END IF;

  v_pool := public.get_unplayed_questions(p_user_id, p_topic_id, 3);
  v_questions := v_pool -> 'questions';
  v_pool_reset := coalesce((v_pool ->> 'pool_reset')::boolean, FALSE);

  SELECT coalesce(jsonb_agg(q ->> 'id'), '[]'::jsonb)
  INTO v_question_ids
  FROM jsonb_array_elements(v_questions) AS q;

  IF jsonb_array_length(v_question_ids) < 3 THEN
    RAISE EXCEPTION 'Zu wenige Fragen in dieser Kategorie für eine Duellrunde (mind. 3 benötigt).';
  END IF;

  v_new_round := jsonb_build_object(
    'round_number', v_next_round,
    'picker_id', p_user_id,
    'topic_id', p_topic_id,
    'topic_name', v_topic_name,
    'mode', v_mode,
    'question_ids', v_question_ids,
    'challenger_answers', NULL,
    'opponent_answers', NULL,
    'challenger_points', 0,
    'opponent_points', 0
  );

  v_rounds := v_rounds || jsonb_build_array(v_new_round);

  UPDATE public.duels
  SET rounds_json = v_rounds,
      updated_at = NOW()
  WHERE id = v_duel.id;

  RETURN jsonb_build_object(
    'duel_id', v_duel.id,
    'round_number', v_next_round,
    'topic_id', p_topic_id,
    'topic_name', v_topic_name,
    'mode', v_mode,
    'pool_reset', v_pool_reset,
    'questions', v_questions
  );
END;
$$;

-- 6. submit_duel_round: unabhängiges Fortschreiten, Siegerbonus sobald BEIDE alle 4 Runden fertig haben
CREATE OR REPLACE FUNCTION public.submit_duel_round(
  p_duel_id UUID,
  p_user_id UUID,
  p_round_number INTEGER,
  p_answers JSONB
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_rounds JSONB;
  v_round_idx INTEGER := -1;
  v_round JSONB;
  v_mode TEXT;
  v_topic_id UUID;
  v_ans JSONB;
  v_res JSONB;
  v_results JSONB := '[]'::jsonb;
  v_total_points INTEGER := 0;
  v_is_challenger BOOLEAN;
  v_new_challenger_score INTEGER;
  v_new_opponent_score INTEGER;
  v_my_next_round INTEGER;
  v_opp_next_round INTEGER;
  v_new_status TEXT := 'active';
  v_winner_id UUID := NULL;
  v_new_turn UUID := NULL;
  v_new_round_num INTEGER;
  v_challenger_done_at TIMESTAMPTZ;
  v_opponent_done_at TIMESTAMPTZ;
  v_close_announced_at TIMESTAMPTZ;
  v_close_announced_by UUID;
  v_close_deadline_at TIMESTAMPTZ;
  i INTEGER;
BEGIN
  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RAISE EXCEPTION 'Dieses Duell ist bereits abgeschlossen oder wurde aufgegeben.';
  END IF;

  v_is_challenger := (p_user_id = v_duel.challenger_id);
  IF NOT v_is_challenger AND p_user_id <> v_duel.opponent_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  v_rounds := coalesce(v_duel.rounds_json, '[]'::jsonb);
  FOR i IN 0..(jsonb_array_length(v_rounds) - 1) LOOP
    IF (v_rounds -> i ->> 'round_number')::int = p_round_number THEN
      v_round_idx := i;
      v_round := v_rounds -> i;
      EXIT;
    END IF;
  END LOOP;

  IF v_round_idx < 0 THEN
    RAISE EXCEPTION 'Duellrunde nicht gefunden.';
  END IF;

  -- Doppelabgabe derselben Runde verhindern
  IF v_is_challenger AND jsonb_typeof(v_round -> 'challenger_answers') = 'array' THEN
    RAISE EXCEPTION 'Du hast diese Runde bereits gespielt.';
  END IF;
  IF NOT v_is_challenger AND jsonb_typeof(v_round -> 'opponent_answers') = 'array' THEN
    RAISE EXCEPTION 'Du hast diese Runde bereits gespielt.';
  END IF;

  v_mode := coalesce(v_round ->> 'mode', 'mixed');
  v_topic_id := NULLIF(v_round ->> 'topic_id', '')::uuid;

  FOR v_ans IN SELECT * FROM jsonb_array_elements(coalesce(p_answers, '[]'::jsonb)) LOOP
    v_res := public.submit_answer(
      p_user_id,
      (v_ans ->> 'question_id')::uuid,
      v_ans ->> 'selected_option',
      coalesce((v_ans ->> 'elapsed_ms')::int, 20000),
      v_mode,
      v_topic_id,
      p_duel_id
    );
    v_total_points := v_total_points + coalesce((v_res ->> 'points_earned')::int, 0);
    v_results := v_results || jsonb_build_array(
      jsonb_build_object(
        'question_id', v_ans ->> 'question_id',
        'selected_option', v_ans ->> 'selected_option',
        'is_correct', v_res -> 'is_correct',
        'correct_option', v_res -> 'correct_option',
        'explanation', v_res -> 'explanation',
        'points_earned', v_res -> 'points_earned',
        'speed_bonus', v_res -> 'speed_bonus'
      )
    );
  END LOOP;

  IF v_is_challenger THEN
    v_round := jsonb_set(v_round, '{challenger_answers}', v_results);
    v_round := jsonb_set(v_round, '{challenger_points}', to_jsonb(v_total_points));
    v_new_challenger_score := v_duel.challenger_score + v_total_points;
    v_new_opponent_score := v_duel.opponent_score;
  ELSE
    v_round := jsonb_set(v_round, '{opponent_answers}', v_results);
    v_round := jsonb_set(v_round, '{opponent_points}', to_jsonb(v_total_points));
    v_new_challenger_score := v_duel.challenger_score;
    v_new_opponent_score := v_duel.opponent_score + v_total_points;
  END IF;

  v_rounds := jsonb_set(v_rounds, ARRAY[v_round_idx::text], v_round);

  -- Fortschritt beider Spieler neu berechnen
  v_duel.rounds_json := v_rounds;
  v_my_next_round := public._duel_player_next_round(v_duel, p_user_id);
  v_opp_next_round := public._duel_player_next_round(
    v_duel,
    CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END
  );

  v_challenger_done_at := v_duel.challenger_completed_at;
  v_opponent_done_at := v_duel.opponent_completed_at;
  IF v_is_challenger AND v_my_next_round IS NULL AND v_challenger_done_at IS NULL THEN
    v_challenger_done_at := NOW();
  END IF;
  IF NOT v_is_challenger AND v_my_next_round IS NULL AND v_opponent_done_at IS NULL THEN
    v_opponent_done_at := NOW();
  END IF;

  v_close_announced_at := v_duel.close_announced_at;
  v_close_announced_by := v_duel.close_announced_by;
  v_close_deadline_at := v_duel.close_deadline_at;

  IF v_my_next_round IS NULL AND v_opp_next_round IS NULL THEN
    -- Beide Spieler haben alle 4 Runden abgeschlossen!
    v_new_status := 'completed';
    v_new_round_num := 4;
    v_new_turn := NULL;
    v_close_announced_at := NULL;
    v_close_announced_by := NULL;
    v_close_deadline_at := NULL;

    IF v_new_challenger_score > v_new_opponent_score THEN
      v_winner_id := v_duel.challenger_id;
    ELSIF v_new_opponent_score > v_new_challenger_score THEN
      v_winner_id := v_duel.opponent_id;
    END IF;

    IF v_winner_id IS NOT NULL THEN
      INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
      VALUES (v_winner_id, 25, 'duel_bonus', NULL, p_duel_id, NOW());
    END IF;
  ELSE
    v_new_round_num := LEAST(4, GREATEST(COALESCE(v_my_next_round, 4), COALESCE(v_opp_next_round, 4)));
    IF v_my_next_round IS NULL THEN
      v_new_turn := CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END;
    ELSE
      v_new_turn := p_user_id;
    END IF;
  END IF;

  UPDATE public.duels
  SET rounds_json = v_rounds,
      challenger_score = v_new_challenger_score,
      opponent_score = v_new_opponent_score,
      challenger_completed_at = v_challenger_done_at,
      opponent_completed_at = v_opponent_done_at,
      current_round = v_new_round_num,
      current_turn_user_id = v_new_turn,
      status = v_new_status,
      last_activity_at = NOW(),
      close_announced_at = v_close_announced_at,
      close_announced_by = v_close_announced_by,
      close_deadline_at = v_close_deadline_at,
      updated_at = NOW()
  WHERE id = v_duel.id;

  RETURN jsonb_build_object(
    'round_points', v_total_points,
    'results', v_results,
    'status', v_new_status,
    'winner_id', v_winner_id,
    'challenger_score', v_new_challenger_score,
    'opponent_score', v_new_opponent_score,
    'next_round', v_my_next_round,
    'opponent_done', (v_opp_next_round IS NULL)
  );
END;
$$;

-- 7. list_user_duels: bereinigt abgelaufene 24h-Nachfristen automatisch & liefert alle Frist-Infos
CREATE OR REPLACE FUNCTION public.list_user_duels(p_user_id UUID)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_expired RECORD;
  v_result JSONB;
BEGIN
  -- Abgelaufene 24h-Ankündigungen für diesen Spieler automatisch abschließen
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
      uc.name AS challenger_name,
      d.opponent_id,
      uo.name AS opponent_name,
      d.status,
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
      uf.name AS forfeited_by_name,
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
    JOIN public.users uc ON uc.id = d.challenger_id
    JOIN public.users uo ON uo.id = d.opponent_id
    LEFT JOIN public.users uf ON uf.id = d.forfeited_by
    LEFT JOIN public.users ua ON ua.id = d.close_announced_by
    WHERE d.challenger_id = p_user_id OR d.opponent_id = p_user_id
    ORDER BY sort_order ASC, d.updated_at DESC
    LIMIT 40
  ) sub;

  RETURN v_result;
END;
$$;

-- 8. accept_duel aktualisieren: setzt last_activity_at = NOW()
CREATE OR REPLACE FUNCTION public.accept_duel(
  p_duel_id UUID,
  p_user_id UUID
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
BEGIN
  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'pending' THEN
    RAISE EXCEPTION 'Diese Duell-Aufforderung kann nicht mehr angenommen werden.';
  END IF;
  IF v_duel.opponent_id <> p_user_id THEN
    RAISE EXCEPTION 'Nur der herausgeforderte Spieler kann das Duell annehmen.';
  END IF;

  UPDATE public.duels
  SET status = 'active',
      current_turn_user_id = v_duel.challenger_id,
      last_activity_at = NOW(),
      updated_at = NOW()
  WHERE id = v_duel.id
  RETURNING * INTO v_duel;

  RETURN to_jsonb(v_duel);
END;
$$;

GRANT EXECUTE ON FUNCTION public.finalize_expired_duel(UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.announce_duel_close(UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.start_duel_round(UUID, UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_duel_round(UUID, UUID, INTEGER, JSONB) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.list_user_duels(UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.accept_duel(UUID, UUID) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
