-- Security Hardening für QuizCircle (idempotent):
-- 1. Sperrt direkten anon/authenticated-Zugriff auf interne Hilfsfunktionen.
-- 2. Setzt festes search_path auf Hilfsfunktionen ohne search_path.
-- 3. Schützt submit_answer gegen nicht-existierende Spieler & wiederholtes Punkte-Farming derselben Frage.

-- 1. Direkte Ausführung interner Hilfsfunktionen entziehen
REVOKE ALL ON FUNCTION public._assert_admin(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._generate_recovery_code() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.finalize_expired_duel(UUID) FROM PUBLIC, anon, authenticated;

-- 2. Festes search_path für Hilfsfunktionen setzen (verhindert search_path-Hijacking)
ALTER FUNCTION public._difficulty_points(TEXT) SET search_path = public, extensions;
ALTER FUNCTION public._duel_player_next_round(public.duels, UUID) SET search_path = public, extensions;

-- 3. submit_answer härten:
--    - Prüft, ob p_user_id existiert.
--    - Verhindert doppeltes Punkte-Farming derselben Frage im Solo-Modus (p_duel_id IS NULL),
--      solange sie noch in user_question_history steht.
--    - Behält 45s-Zeitlimit und mixed_8 (1.2×) Multiplikator exakt bei.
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
  v_user_exists BOOLEAN;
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
  SELECT EXISTS(SELECT 1 FROM public.users WHERE id = p_user_id) INTO v_user_exists;
  IF NOT v_user_exists THEN
    RAISE EXCEPTION 'Spielerprofil nicht gefunden.';
  END IF;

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

  -- Schutz gegen doppelte Punktevergabe im Solo-Modus (Anti-Farming)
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

NOTIFY pgrst, 'reload schema';
