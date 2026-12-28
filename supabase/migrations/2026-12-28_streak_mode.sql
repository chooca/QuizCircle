-- 🔥 Streak-Modus für Solo Mixed (gemischte Themen + gemischte Schwierigkeit)
-- Rundenübergreifend: Alle 5 richtigen Antworten in Folge gibt es +25 % Extrapunkte
-- auf die Summe der 5er-Serie (als eigenes score_events-Event mit mode = 'streak_bonus').

ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS mixed_streak_current INTEGER NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS mixed_streak_points INTEGER NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS mixed_streak_best INTEGER NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS mixed_streak_count INTEGER NOT NULL DEFAULT 0;

ALTER TABLE public.score_events
  DROP CONSTRAINT IF EXISTS score_events_mode_check;

ALTER TABLE public.score_events
  ADD CONSTRAINT score_events_mode_check
  CHECK (mode IN ('single', 'mixed', 'mixed_8', 'duel_bonus', 'streak_bonus'));

-- 1. Aktuellen Streak-Status eines Spielers abrufen
CREATE OR REPLACE FUNCTION public.get_my_streak(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_user public.users%ROWTYPE;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);

  RETURN jsonb_build_object(
    'current_streak', coalesce(v_user.mixed_streak_current, 0),
    'progress_in_block', coalesce(v_user.mixed_streak_current, 0) % 5,
    'block_points', coalesce(v_user.mixed_streak_points, 0),
    'best_streak', coalesce(v_user.mixed_streak_best, 0),
    'total_streaks', coalesce(v_user.mixed_streak_count, 0)
  );
END;
$$;

-- 2. Alte Signatur von submit_answer entfernen (damit kein Overload-Konflikt entsteht)
DROP FUNCTION IF EXISTS public.submit_answer(UUID, UUID, TEXT, INTEGER, TEXT, UUID, UUID, TEXT);

CREATE OR REPLACE FUNCTION public.submit_answer(
  p_user_id UUID,
  p_question_id UUID,
  p_selected_option TEXT,
  p_elapsed_ms INTEGER,
  p_mode TEXT,
  p_topic_id UUID DEFAULT NULL,
  p_duel_id UUID DEFAULT NULL,
  p_recovery_code TEXT DEFAULT NULL,
  p_mixed_difficulty BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_user public.users%ROWTYPE;
  v_q public.questions%ROWTYPE;
  v_already_answered BOOLEAN := FALSE;
  v_is_correct BOOLEAN;
  v_base_points INTEGER;
  v_multiplier NUMERIC;
  v_speed_bonus INTEGER := 0;
  v_points_earned INTEGER := 0;
  v_streak_eligible BOOLEAN := FALSE;
  v_streak_current INTEGER := 0;
  v_streak_points INTEGER := 0;
  v_streak_best INTEGER := 0;
  v_streak_count INTEGER := 0;
  v_streak_bonus INTEGER := 0;
  v_streak_triggered BOOLEAN := FALSE;
  v_streak_progress INTEGER := 0;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
  v_elapsed INTEGER := greatest(0, least(coalesce(p_elapsed_ms, 45000), 45000));
  v_selected TEXT := upper(coalesce(p_selected_option, ''));
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);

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
      'already_answered', TRUE,
      'streak_current', coalesce(v_user.mixed_streak_current, 0),
      'streak_progress', coalesce(v_user.mixed_streak_current, 0) % 5,
      'streak_bonus', 0,
      'streak_triggered', FALSE,
      'streak_best', coalesce(v_user.mixed_streak_best, 0),
      'streak_count', coalesce(v_user.mixed_streak_count, 0)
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

  -- 🔥 Streak-Logik: Nur Solo + Mixed (alle Themen) + gemischte Schwierigkeit
  v_streak_eligible := (v_safe_mode = 'mixed') AND (p_duel_id IS NULL) AND coalesce(p_mixed_difficulty, FALSE);
  v_streak_current := coalesce(v_user.mixed_streak_current, 0);
  v_streak_points := coalesce(v_user.mixed_streak_points, 0);
  v_streak_best := coalesce(v_user.mixed_streak_best, 0);
  v_streak_count := coalesce(v_user.mixed_streak_count, 0);

  IF v_streak_eligible THEN
    IF v_is_correct THEN
      v_streak_current := v_streak_current + 1;
      v_streak_points := v_streak_points + v_points_earned;
      IF v_streak_current > v_streak_best THEN
        v_streak_best := v_streak_current;
      END IF;

      IF (v_streak_current % 5) = 0 THEN
        v_streak_triggered := TRUE;
        v_streak_progress := 5;
        v_streak_bonus := greatest(1, round(v_streak_points * 0.25)::int);
        v_streak_count := v_streak_count + 1;
        v_streak_points := 0;

        INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
        VALUES (p_user_id, v_streak_bonus, 'streak_bonus', NULL, NULL, NOW());
      ELSE
        v_streak_progress := v_streak_current % 5;
      END IF;
    ELSE
      v_streak_current := 0;
      v_streak_points := 0;
      v_streak_progress := 0;
    END IF;

    UPDATE public.users
    SET mixed_streak_current = v_streak_current,
        mixed_streak_points = v_streak_points,
        mixed_streak_best = v_streak_best,
        mixed_streak_count = v_streak_count,
        last_active_at = NOW()
    WHERE id = p_user_id;
  ELSE
    v_streak_progress := v_streak_current % 5;
    UPDATE public.users SET last_active_at = NOW() WHERE id = p_user_id;
  END IF;

  RETURN jsonb_build_object(
    'is_correct', v_is_correct,
    'correct_option', v_q.correct_option,
    'explanation', v_q.explanation,
    'base_points', v_base_points,
    'multiplier', v_multiplier,
    'speed_bonus', v_speed_bonus,
    'points_earned', v_points_earned,
    'streak_current', v_streak_current,
    'streak_progress', v_streak_progress,
    'streak_bonus', v_streak_bonus,
    'streak_triggered', v_streak_triggered,
    'streak_best', v_streak_best,
    'streak_count', v_streak_count
  );
END;
$$;
