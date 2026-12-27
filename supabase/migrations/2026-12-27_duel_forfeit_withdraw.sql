-- =============================================================================
-- MIGRATION: Duell aufgeben / abbrechen & Herausforderung zurückziehen
-- =============================================================================
-- Sicher und idempotent auf einer bestehenden Datenbank ausführbar!
-- Bestehende Spieler, Punkte und Duelle bleiben vollständig erhalten.
-- =============================================================================

-- 1. duel_id zu score_events hinzufügen (für exaktes Entfernen der Punkte bei Aufgabe)
ALTER TABLE public.score_events
  ADD COLUMN IF NOT EXISTS duel_id UUID REFERENCES public.duels(id) ON DELETE SET NULL;

CREATE INDEX IF NOT EXISTS idx_score_events_duel_user
  ON public.score_events(duel_id, user_id);

-- 2. duels erweitern: Status 'pending' (wartet auf Annahme) & 'aborted' (aufgegeben)
ALTER TABLE public.duels
  ADD COLUMN IF NOT EXISTS forfeited_by UUID REFERENCES public.users(id) ON DELETE SET NULL;

ALTER TABLE public.duels
  DROP CONSTRAINT IF EXISTS duels_status_check;

ALTER TABLE public.duels
  ADD CONSTRAINT duels_status_check
  CHECK (status IN ('pending', 'active', 'completed', 'aborted'));

-- 3. submit_answer aktualisieren (optionale p_duel_id)
DROP FUNCTION IF EXISTS public.submit_answer(UUID, UUID, TEXT, INTEGER, TEXT, UUID);

CREATE OR REPLACE FUNCTION public.submit_answer(
  p_user_id UUID,
  p_question_id UUID,
  p_selected_option TEXT,
  p_elapsed_ms INTEGER,
  p_mode TEXT,
  p_topic_id UUID DEFAULT NULL,
  p_duel_id UUID DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_q public.questions%ROWTYPE;
  v_is_correct BOOLEAN;
  v_base_points INTEGER;
  v_multiplier NUMERIC;
  v_speed_bonus INTEGER := 0;
  v_points_earned INTEGER := 0;
  v_safe_mode TEXT := CASE WHEN p_mode = 'mixed' THEN 'mixed' ELSE 'single' END;
  v_elapsed INTEGER := greatest(0, least(coalesce(p_elapsed_ms, 20000), 20000));
BEGIN
  SELECT * INTO v_q FROM public.questions WHERE id = p_question_id;
  IF v_q.id IS NULL THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  v_is_correct := upper(coalesce(p_selected_option, '')) = v_q.correct_option AND v_elapsed < 20000;
  v_base_points := public._difficulty_points(v_q.difficulty);
  v_multiplier := CASE WHEN v_safe_mode = 'mixed' THEN 1.5 ELSE 1.0 END;

  IF v_is_correct THEN
    IF v_elapsed < 5000 THEN
      v_speed_bonus := greatest(1, least(5, ceil((5000 - v_elapsed) / 1000.0)::int));
    END IF;
    v_points_earned := round(v_base_points * v_multiplier)::int + v_speed_bonus;
  END IF;

  INSERT INTO public.user_question_history (user_id, question_id, is_correct, answered_at)
  VALUES (p_user_id, p_question_id, v_is_correct, NOW())
  ON CONFLICT (user_id, question_id)
  DO UPDATE SET is_correct = EXCLUDED.is_correct, answered_at = NOW();

  INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
  VALUES (p_user_id, v_points_earned, v_safe_mode, coalesce(p_topic_id, v_q.topic_id), p_duel_id, NOW());

  RETURN jsonb_build_object(
    'is_correct', v_is_correct,
    'correct_option', v_q.correct_option,
    'explanation', v_q.explanation,
    'base_points', v_base_points,
    'multiplier', v_multiplier,
    'speed_bonus', v_speed_bonus,
    'points_earned', v_points_earned
  );
END;
$$;

-- 4. create_duel: startet als 'pending' (muss vom Gegner erst angenommen werden)
CREATE OR REPLACE FUNCTION public.create_duel(
  p_challenger_id UUID,
  p_opponent_id UUID
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
BEGIN
  IF p_challenger_id = p_opponent_id THEN
    RAISE EXCEPTION 'Du kannst dich nicht selbst herausfordern.';
  END IF;

  INSERT INTO public.duels (
    challenger_id,
    opponent_id,
    status,
    current_round,
    current_turn_user_id,
    challenger_score,
    opponent_score,
    rounds_json
  )
  VALUES (
    p_challenger_id,
    p_opponent_id,
    'pending',
    1,
    p_challenger_id,
    0,
    0,
    '[]'::jsonb
  )
  RETURNING * INTO v_duel;

  RETURN to_jsonb(v_duel);
END;
$$;

-- 5. accept_duel: Gegner nimmt die Herausforderung an -> Status 'active'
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
      updated_at = NOW()
  WHERE id = v_duel.id
  RETURNING * INTO v_duel;

  RETURN to_jsonb(v_duel);
END;
$$;

-- 6. withdraw_duel: Herausforderung zurückziehen (Herausforderer) oder ablehnen (Gegner),
--    solange sie noch nicht angenommen wurde (status = 'pending')
CREATE OR REPLACE FUNCTION public.withdraw_duel(
  p_duel_id UUID,
  p_user_id UUID
)
RETURNS BOOLEAN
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
    RAISE EXCEPTION 'Das Duell wurde bereits angenommen und kann nicht mehr zurückgezogen werden.';
  END IF;
  IF v_duel.challenger_id <> p_user_id AND v_duel.opponent_id <> p_user_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  DELETE FROM public.duels WHERE id = v_duel.id;
  RETURN TRUE;
END;
$$;

-- 7. forfeit_duel: Aktives Duell aufgeben / abbrechen.
--    Die bisher im Duell gesammelten Punkte des Aufgebenden gehen verloren;
--    der Gegenspieler behält seine Punkte!
CREATE OR REPLACE FUNCTION public.forfeit_duel(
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
  v_lost_points INTEGER := 0;
  v_deleted_points INTEGER := 0;
BEGIN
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

  -- Alle diesem Duell zugeordneten Punkte-Events des aufgebenden Spielers entfernen
  SELECT COALESCE(SUM(points), 0)::int INTO v_deleted_points
  FROM public.score_events
  WHERE duel_id = p_duel_id AND user_id = p_user_id;

  DELETE FROM public.score_events
  WHERE duel_id = p_duel_id AND user_id = p_user_id;

  -- Fallback für ältere Duelle (vor dieser Migration), deren score_events noch kein duel_id hatten
  IF v_deleted_points = 0 AND v_lost_points > 0 THEN
    INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
    VALUES (p_user_id, -v_lost_points, 'duel_bonus', NULL, p_duel_id, NOW());
  END IF;

  UPDATE public.duels
  SET status = 'aborted',
      forfeited_by = p_user_id,
      current_turn_user_id = NULL,
      challenger_score = CASE WHEN v_is_challenger THEN 0 ELSE challenger_score END,
      opponent_score = CASE WHEN v_is_challenger THEN opponent_score ELSE 0 END,
      updated_at = NOW()
  WHERE id = v_duel.id
  RETURNING * INTO v_duel;

  RETURN jsonb_build_object(
    'duel_id', v_duel.id,
    'status', v_duel.status,
    'forfeited_by', v_duel.forfeited_by,
    'lost_points', v_lost_points
  );
END;
$$;

-- 8. list_user_duels: liefert zusätzlich forfeited_by & forfeited_by_name
CREATE OR REPLACE FUNCTION public.list_user_duels(p_user_id UUID)
RETURNS JSONB
LANGUAGE sql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
  SELECT coalesce(jsonb_agg(row_to_json(sub) ORDER BY sub.sort_order ASC, sub.updated_at DESC), '[]'::jsonb)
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
      d.forfeited_by,
      uf.name AS forfeited_by_name,
      d.rounds_json,
      d.created_at,
      d.updated_at,
      CASE
        WHEN d.status = 'active' AND d.current_turn_user_id = p_user_id THEN 0
        WHEN d.status = 'pending' AND d.opponent_id = p_user_id THEN 1
        WHEN d.status = 'active' THEN 2
        WHEN d.status = 'pending' THEN 3
        ELSE 4
      END AS sort_order
    FROM public.duels d
    JOIN public.users uc ON uc.id = d.challenger_id
    JOIN public.users uo ON uo.id = d.opponent_id
    LEFT JOIN public.users uf ON uf.id = d.forfeited_by
    WHERE d.challenger_id = p_user_id OR d.opponent_id = p_user_id
    ORDER BY sort_order ASC, d.updated_at DESC
    LIMIT 40
  ) sub;
$$;

-- 9. submit_duel_round: speichert p_duel_id bei allen Antworten & beim Siegerbonus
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
  v_other_done BOOLEAN;
  v_new_challenger_score INTEGER;
  v_new_opponent_score INTEGER;
  v_new_round_num INTEGER;
  v_new_turn UUID;
  v_new_status TEXT := 'active';
  v_winner_id UUID := NULL;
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
    v_other_done := (v_round -> 'opponent_answers') IS NOT NULL AND jsonb_typeof(v_round -> 'opponent_answers') = 'array';
    v_new_challenger_score := v_duel.challenger_score + v_total_points;
    v_new_opponent_score := v_duel.opponent_score;
  ELSE
    v_round := jsonb_set(v_round, '{opponent_answers}', v_results);
    v_round := jsonb_set(v_round, '{opponent_points}', to_jsonb(v_total_points));
    v_other_done := (v_round -> 'challenger_answers') IS NOT NULL AND jsonb_typeof(v_round -> 'challenger_answers') = 'array';
    v_new_challenger_score := v_duel.challenger_score;
    v_new_opponent_score := v_duel.opponent_score + v_total_points;
  END IF;

  v_rounds := jsonb_set(v_rounds, ARRAY[v_round_idx::text], v_round);

  IF v_other_done THEN
    IF v_duel.current_round >= 4 THEN
      v_new_status := 'completed';
      v_new_round_num := 4;
      v_new_turn := NULL;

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
      v_new_round_num := v_duel.current_round + 1;
      v_new_turn := p_user_id;
    END IF;
  ELSE
    v_new_round_num := v_duel.current_round;
    v_new_turn := CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END;
  END IF;

  UPDATE public.duels
  SET rounds_json = v_rounds,
      challenger_score = v_new_challenger_score,
      opponent_score = v_new_opponent_score,
      current_round = v_new_round_num,
      current_turn_user_id = v_new_turn,
      status = v_new_status,
      updated_at = NOW()
  WHERE id = v_duel.id;

  RETURN jsonb_build_object(
    'round_points', v_total_points,
    'results', v_results,
    'status', v_new_status,
    'winner_id', v_winner_id,
    'challenger_score', v_new_challenger_score,
    'opponent_score', v_new_opponent_score
  );
END;
$$;

-- 10. Berechtigungen freigeben
GRANT EXECUTE ON FUNCTION public.submit_answer(UUID, UUID, TEXT, INTEGER, TEXT, UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.create_duel(UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.accept_duel(UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.withdraw_duel(UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.forfeit_duel(UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.list_user_duels(UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_duel_round(UUID, UUID, INTEGER, JSONB) TO anon, authenticated;

-- Schema-Cache von PostgREST/Supabase sofort neu laden
NOTIFY pgrst, 'reload schema';
