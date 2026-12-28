-- Serverseitige Authentifizierungs-Härtung aller spielerbezogenen RPCs:
-- Jede Spieler-Aktion prüft über public._assert_player(p_user_id, p_recovery_code),
-- dass der Aufrufer den gültigen Wiederherstellungscode dieses Spielers besitzt.
-- Verhindert Identitätsmissbrauch / Manipulation fremder Duelle, Punkte oder Wünsche.

-- 0. Interne Prüf-Funktion (nicht direkt für anon/authenticated aufrufbar)
CREATE OR REPLACE FUNCTION public._assert_player(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS public.users
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_user public.users%ROWTYPE;
  v_code TEXT := upper(trim(coalesce(p_recovery_code, '')));
BEGIN
  IF p_user_id IS NULL OR v_code = '' THEN
    RAISE EXCEPTION 'Authentifizierung fehlgeschlagen: Bitte erneut anmelden.';
  END IF;

  SELECT * INTO v_user FROM public.users WHERE id = p_user_id;
  IF v_user.id IS NULL OR upper(trim(v_user.recovery_code)) <> v_code THEN
    RAISE EXCEPTION 'Authentifizierung fehlgeschlagen: Ungültiger Wiederherstellungscode.';
  END IF;

  RETURN v_user;
END;
$$;

REVOKE ALL ON FUNCTION public._assert_player(UUID, TEXT) FROM PUBLIC, anon, authenticated;

-- 1. touch_player_activity
DROP FUNCTION IF EXISTS public.touch_player_activity(UUID);

CREATE OR REPLACE FUNCTION public.touch_player_activity(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS TIMESTAMPTZ
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_now TIMESTAMPTZ := NOW();
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  UPDATE public.users
  SET last_active_at = v_now
  WHERE id = p_user_id;

  RETURN v_now;
END;
$$;

-- 2. submit_feedback
DROP FUNCTION IF EXISTS public.submit_feedback(UUID, TEXT, TEXT);

CREATE OR REPLACE FUNCTION public.submit_feedback(
  p_user_id UUID,
  p_category TEXT,
  p_message TEXT,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_user public.users%ROWTYPE;
  v_cat TEXT := lower(trim(coalesce(p_category, 'wish')));
  v_msg TEXT := trim(coalesce(p_message, ''));
  v_row public.feedback_items%ROWTYPE;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);

  IF v_cat NOT IN ('wish', 'improvement', 'bug', 'question') THEN
    v_cat := 'wish';
  END IF;

  IF char_length(v_msg) < 3 THEN
    RAISE EXCEPTION 'Bitte schreibe mindestens 3 Zeichen.';
  END IF;
  IF char_length(v_msg) > 1000 THEN
    RAISE EXCEPTION 'Deine Nachricht darf höchstens 1.000 Zeichen lang sein.';
  END IF;

  INSERT INTO public.feedback_items (user_id, player_name, category, message)
  VALUES (v_user.id, v_user.name, v_cat, v_msg)
  RETURNING * INTO v_row;

  UPDATE public.users SET last_active_at = NOW() WHERE id = v_user.id;

  RETURN to_jsonb(v_row);
END;
$$;

-- 3. get_my_feedback
DROP FUNCTION IF EXISTS public.get_my_feedback(UUID);

CREATE OR REPLACE FUNCTION public.get_my_feedback(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_result JSONB;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT coalesce(
    jsonb_agg(
      jsonb_build_object(
        'id', f.id,
        'user_id', f.user_id,
        'player_name', f.player_name,
        'category', f.category,
        'message', f.message,
        'status', f.status,
        'priority', f.priority,
        'admin_note', f.admin_note,
        'created_at', f.created_at,
        'updated_at', f.updated_at
      )
      ORDER BY f.created_at DESC
    ),
    '[]'::jsonb
  )
  INTO v_result
  FROM public.feedback_items f
  WHERE f.user_id = p_user_id;

  RETURN v_result;
END;
$$;

-- 4. get_unplayed_questions
DROP FUNCTION IF EXISTS public.get_unplayed_questions(UUID, UUID, INTEGER, TEXT, UUID[]);

CREATE OR REPLACE FUNCTION public.get_unplayed_questions(
  p_user_id UUID,
  p_topic_id UUID DEFAULT NULL,
  p_limit INTEGER DEFAULT 6,
  p_difficulty TEXT DEFAULT NULL,
  p_topic_ids UUID[] DEFAULT NULL,
  p_recovery_code TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_limit INTEGER := greatest(1, least(coalesce(p_limit, 6), 20));
  v_diff TEXT := NULLIF(lower(trim(coalesce(p_difficulty, ''))), '');
  v_has_multi BOOLEAN := (p_topic_ids IS NOT NULL AND coalesce(array_length(p_topic_ids, 1), 0) > 0);
  v_unplayed_count INTEGER;
  v_total_count INTEGER;
  v_pool_reset BOOLEAN := FALSE;
  v_questions JSONB;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  IF v_diff IS NOT NULL AND v_diff NOT IN ('easy', 'medium', 'hard') THEN
    v_diff := NULL;
  END IF;

  IF v_has_multi THEN
    SELECT COUNT(*) INTO v_total_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND q.topic_id = ANY(p_topic_ids)
      AND (v_diff IS NULL OR q.difficulty = v_diff);

    SELECT COUNT(*) INTO v_unplayed_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND q.topic_id = ANY(p_topic_ids)
      AND (v_diff IS NULL OR q.difficulty = v_diff)
      AND NOT EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      );
  ELSIF p_topic_id IS NULL THEN
    SELECT COUNT(*) INTO v_total_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND (v_diff IS NULL OR q.difficulty = v_diff);

    SELECT COUNT(*) INTO v_unplayed_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND (v_diff IS NULL OR q.difficulty = v_diff)
      AND NOT EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      );
  ELSE
    SELECT COUNT(*) INTO v_total_count
    FROM public.questions q
    WHERE q.topic_id = p_topic_id
      AND (v_diff IS NULL OR q.difficulty = v_diff);

    SELECT COUNT(*) INTO v_unplayed_count
    FROM public.questions q
    WHERE q.topic_id = p_topic_id
      AND (v_diff IS NULL OR q.difficulty = v_diff)
      AND NOT EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      );
  END IF;

  IF v_total_count = 0 THEN
    RETURN jsonb_build_object('questions', '[]'::jsonb, 'pool_reset', FALSE);
  END IF;

  IF v_unplayed_count < v_limit AND v_total_count > 0 THEN
    IF v_has_multi THEN
      DELETE FROM public.user_question_history h
      USING public.questions q, public.topics t
      WHERE h.question_id = q.id
        AND q.topic_id = t.id
        AND t.is_active = TRUE
        AND q.topic_id = ANY(p_topic_ids)
        AND (v_diff IS NULL OR q.difficulty = v_diff)
        AND h.user_id = p_user_id;
    ELSIF p_topic_id IS NULL THEN
      DELETE FROM public.user_question_history h
      USING public.questions q, public.topics t
      WHERE h.question_id = q.id
        AND q.topic_id = t.id
        AND t.is_active = TRUE
        AND (v_diff IS NULL OR q.difficulty = v_diff)
        AND h.user_id = p_user_id;
    ELSE
      DELETE FROM public.user_question_history h
      USING public.questions q
      WHERE h.question_id = q.id
        AND q.topic_id = p_topic_id
        AND (v_diff IS NULL OR q.difficulty = v_diff)
        AND h.user_id = p_user_id;
    END IF;
    v_pool_reset := TRUE;
  END IF;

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
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE (
      (v_has_multi AND t.is_active = TRUE AND q.topic_id = ANY(p_topic_ids))
      OR (NOT v_has_multi AND p_topic_id IS NULL AND t.is_active = TRUE)
      OR (NOT v_has_multi AND p_topic_id IS NOT NULL AND q.topic_id = p_topic_id)
    )
      AND (v_diff IS NULL OR q.difficulty = v_diff)
    ORDER BY
      CASE WHEN EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      ) THEN 1 ELSE 0 END ASC,
      random()
    LIMIT v_limit
  ) sub;

  RETURN jsonb_build_object(
    'questions', v_questions,
    'pool_reset', v_pool_reset
  );
END;
$$;

-- 5. submit_answer
DROP FUNCTION IF EXISTS public.submit_answer(UUID, UUID, TEXT, INTEGER, TEXT, UUID, UUID);

CREATE OR REPLACE FUNCTION public.submit_answer(
  p_user_id UUID,
  p_question_id UUID,
  p_selected_option TEXT,
  p_elapsed_ms INTEGER,
  p_mode TEXT,
  p_topic_id UUID DEFAULT NULL,
  p_duel_id UUID DEFAULT NULL,
  p_recovery_code TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_q public.questions%ROWTYPE;
  v_already_answered BOOLEAN := FALSE;
  v_is_correct BOOLEAN;
  v_base_points INTEGER;
  v_multiplier NUMERIC;
  v_speed_bonus INTEGER := 0;
  v_points_earned INTEGER := 0;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
  v_elapsed INTEGER := greatest(0, least(coalesce(p_elapsed_ms, 45000), 45000));
  v_selected TEXT := upper(coalesce(p_selected_option, ''));
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_q FROM public.questions WHERE id = p_question_id;
  IF v_q.id IS NULL THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  v_is_correct := (v_selected <> '') AND (v_selected = v_q.correct_option) AND (v_elapsed < 45000);
  v_base_points := public._difficulty_points(v_q.difficulty);
  v_multiplier := CASE
    WHEN v_safe_mode = 'mixed' THEN 1.5
    WHEN v_safe_mode = 'mixed_8' THEN 1.2
    ELSE 1.0
  END;

  IF p_duel_id IS NULL THEN
    SELECT EXISTS(
      SELECT 1 FROM public.user_question_history
      WHERE user_id = p_user_id AND question_id = p_question_id
    ) INTO v_already_answered;
  END IF;

  IF v_already_answered THEN
    RETURN jsonb_build_object(
      'is_correct', v_is_correct,
      'correct_option', v_q.correct_option,
      'explanation', v_q.explanation,
      'base_points', v_base_points,
      'multiplier', v_multiplier,
      'speed_bonus', 0,
      'points_earned', 0,
      'already_answered', TRUE
    );
  END IF;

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

  UPDATE public.users SET last_active_at = NOW() WHERE id = p_user_id;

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

-- 6. list_user_duels
DROP FUNCTION IF EXISTS public.list_user_duels(UUID);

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
      uc.name AS challenger_name,
      d.opponent_id,
      uo.name AS opponent_name,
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

-- 7. create_duel
DROP FUNCTION IF EXISTS public.create_duel(UUID, UUID, TEXT, INTEGER, INTEGER, TEXT);

CREATE OR REPLACE FUNCTION public.create_duel(
  p_challenger_id UUID,
  p_opponent_id UUID,
  p_duel_mode TEXT DEFAULT 'custom',
  p_total_rounds INTEGER DEFAULT 3,
  p_questions_per_round INTEGER DEFAULT 5,
  p_difficulty TEXT DEFAULT NULL,
  p_recovery_code TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_mode TEXT := lower(coalesce(p_duel_mode, 'custom'));
  v_diff TEXT := NULLIF(lower(trim(coalesce(p_difficulty, ''))), '');
  v_rounds INTEGER;
  v_qpr INTEGER;
  v_duel public.duels%ROWTYPE;
BEGIN
  PERFORM public._assert_player(p_challenger_id, p_recovery_code);

  IF p_challenger_id = p_opponent_id THEN
    RAISE EXCEPTION 'Du kannst dich nicht selbst herausfordern.';
  END IF;

  IF v_diff IS NOT NULL AND v_diff NOT IN ('easy', 'medium', 'hard') THEN
    v_diff := NULL;
  END IF;

  CASE v_mode
    WHEN 'custom' THEN
      v_rounds := 3;
      v_qpr := 5;
    WHEN 'random' THEN
      v_rounds := 3;
      v_qpr := 5;
    WHEN 'blitz' THEN
      v_rounds := 1;
      v_qpr := 8;
    WHEN 'classic' THEN
      v_rounds := 4;
      v_qpr := 3;
    ELSE
      v_mode := 'custom';
      v_rounds := greatest(1, least(coalesce(p_total_rounds, 3), 6));
      v_qpr := greatest(1, least(coalesce(p_questions_per_round, 5), 12));
  END CASE;

  INSERT INTO public.duels (
    challenger_id,
    opponent_id,
    status,
    duel_mode,
    difficulty,
    total_rounds,
    questions_per_round,
    current_round,
    current_turn_user_id,
    challenger_score,
    opponent_score,
    rounds_json,
    last_activity_at
  )
  VALUES (
    p_challenger_id,
    p_opponent_id,
    'pending',
    v_mode,
    v_diff,
    v_rounds,
    v_qpr,
    1,
    p_challenger_id,
    0,
    0,
    '[]'::jsonb,
    NOW()
  )
  RETURNING * INTO v_duel;

  RETURN to_jsonb(v_duel);
END;
$$;

-- 8. accept_duel
DROP FUNCTION IF EXISTS public.accept_duel(UUID, UUID);

CREATE OR REPLACE FUNCTION public.accept_duel(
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
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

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

-- 9. withdraw_duel
DROP FUNCTION IF EXISTS public.withdraw_duel(UUID, UUID);

CREATE OR REPLACE FUNCTION public.withdraw_duel(
  p_duel_id UUID,
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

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

-- 10. forfeit_duel
DROP FUNCTION IF EXISTS public.forfeit_duel(UUID, UUID);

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

-- 11. announce_duel_close
DROP FUNCTION IF EXISTS public.announce_duel_close(UUID, UUID);

CREATE OR REPLACE FUNCTION public.announce_duel_close(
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
  v_my_next_round INTEGER;
  v_opp_next_round INTEGER;
  v_deadline TIMESTAMPTZ;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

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

  v_my_next_round := public._duel_player_next_round(v_duel, p_user_id);
  v_opp_next_round := public._duel_player_next_round(
    v_duel,
    CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END
  );

  IF v_opp_next_round IS NULL THEN
    RAISE EXCEPTION 'Dein Gegner hat bereits alle Runden abgeschlossen.';
  END IF;

  IF v_my_next_round IS NOT NULL AND v_my_next_round <= v_opp_next_round THEN
    RAISE EXCEPTION 'Du musst zuerst selbst weiter sein als dein Gegner (oder alle Runden beendet haben).';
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

-- 12. start_duel_round
DROP FUNCTION IF EXISTS public.start_duel_round(UUID, UUID, UUID, UUID[]);

CREATE OR REPLACE FUNCTION public.start_duel_round(
  p_duel_id UUID,
  p_user_id UUID,
  p_topic_id UUID DEFAULT NULL,
  p_topic_ids UUID[] DEFAULT NULL,
  p_recovery_code TEXT DEFAULT NULL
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
  v_total_rounds INTEGER;
  v_q_count INTEGER;
  v_effective_topic_id UUID := NULL;
  v_effective_topic_ids UUID[] := NULL;
  v_has_multi BOOLEAN := (p_topic_ids IS NOT NULL AND coalesce(array_length(p_topic_ids, 1), 0) > 0);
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
  PERFORM public._assert_player(p_user_id, p_recovery_code);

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

  v_total_rounds := COALESCE(v_duel.total_rounds, 4);
  v_q_count := COALESCE(v_duel.questions_per_round, 3);
  v_next_round := public._duel_player_next_round(v_duel, p_user_id);

  IF v_next_round IS NULL THEN
    RAISE EXCEPTION 'Du hast bereits alle Runden in diesem Duell abgeschlossen.';
  END IF;

  v_rounds := coalesce(v_duel.rounds_json, '[]'::jsonb);

  FOR v_round_idx IN 0..(jsonb_array_length(v_rounds) - 1) LOOP
    IF (v_rounds -> v_round_idx ->> 'round_number')::int = v_next_round THEN
      v_existing_round := v_rounds -> v_round_idx;
      EXIT;
    END IF;
  END LOOP;

  IF v_existing_round IS NOT NULL THEN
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
      'difficulty', v_duel.difficulty,
      'pool_reset', FALSE,
      'questions', v_questions
    );
  END IF;

  IF v_duel.duel_mode = 'random' THEN
    v_effective_topic_id := NULL;
    v_effective_topic_ids := NULL;
    v_topic_name := 'Rundreise (Zufall)';
    v_mode := 'mixed';
  ELSIF v_has_multi THEN
    IF array_length(p_topic_ids, 1) <> 8 THEN
      RAISE EXCEPTION 'Bitte wähle genau 8 Kategorien aus.';
    END IF;
    v_effective_topic_id := NULL;
    v_effective_topic_ids := p_topic_ids;
    v_topic_name := 'Mix (8 Themen)';
    v_mode := 'mixed_8';
  ELSIF p_topic_id IS NOT NULL THEN
    v_effective_topic_id := p_topic_id;
    v_effective_topic_ids := NULL;
    SELECT name INTO v_topic_name FROM public.topics WHERE id = p_topic_id;
    v_mode := 'single';
  ELSE
    v_effective_topic_id := NULL;
    v_effective_topic_ids := NULL;
    v_topic_name := 'Gemischte Fragen';
    v_mode := 'mixed';
  END IF;

  v_pool := public.get_unplayed_questions(
    p_user_id,
    v_effective_topic_id,
    v_q_count,
    v_duel.difficulty,
    v_effective_topic_ids,
    p_recovery_code
  );
  v_questions := v_pool -> 'questions';
  v_pool_reset := coalesce((v_pool ->> 'pool_reset')::boolean, FALSE);

  SELECT coalesce(jsonb_agg(q ->> 'id'), '[]'::jsonb)
  INTO v_question_ids
  FROM jsonb_array_elements(v_questions) AS q;

  IF jsonb_array_length(v_question_ids) < v_q_count THEN
    RAISE EXCEPTION 'Zu wenige Fragen für diese Kombination aus Kategorie und Schwierigkeitsgrad (mind. % benötigt).', v_q_count;
  END IF;

  v_new_round := jsonb_build_object(
    'round_number', v_next_round,
    'picker_id', p_user_id,
    'topic_id', v_effective_topic_id,
    'topic_ids', CASE WHEN v_effective_topic_ids IS NOT NULL THEN to_jsonb(v_effective_topic_ids) ELSE NULL END,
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
    'topic_id', v_effective_topic_id,
    'topic_name', v_topic_name,
    'mode', v_mode,
    'difficulty', v_duel.difficulty,
    'pool_reset', v_pool_reset,
    'questions', v_questions
  );
END;
$$;

-- 13. submit_duel_round
DROP FUNCTION IF EXISTS public.submit_duel_round(UUID, UUID, INTEGER, JSONB);

CREATE OR REPLACE FUNCTION public.submit_duel_round(
  p_duel_id UUID,
  p_user_id UUID,
  p_round_number INTEGER,
  p_answers JSONB,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_total_rounds INTEGER;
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
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RAISE EXCEPTION 'Dieses Duell ist bereits abgeschlossen oder wurde aufgegeben.';
  END IF;

  v_total_rounds := COALESCE(v_duel.total_rounds, 4);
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
      coalesce((v_ans ->> 'elapsed_ms')::int, 45000),
      v_mode,
      v_topic_id,
      p_duel_id,
      p_recovery_code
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
    v_new_status := 'completed';
    v_new_round_num := v_total_rounds;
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
    v_new_round_num := LEAST(v_total_rounds, GREATEST(COALESCE(v_my_next_round, v_total_rounds), COALESCE(v_opp_next_round, v_total_rounds)));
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

GRANT EXECUTE ON FUNCTION public.touch_player_activity(UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_feedback(UUID, TEXT, TEXT, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_feedback(UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_unplayed_questions(UUID, UUID, INTEGER, TEXT, UUID[], TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_answer(UUID, UUID, TEXT, INTEGER, TEXT, UUID, UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.list_user_duels(UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.create_duel(UUID, UUID, TEXT, INTEGER, INTEGER, TEXT, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.accept_duel(UUID, UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.withdraw_duel(UUID, UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.forfeit_duel(UUID, UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.announce_duel_close(UUID, UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.start_duel_round(UUID, UUID, UUID, UUID[], TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_duel_round(UUID, UUID, INTEGER, JSONB, TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
