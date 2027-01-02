-- Daily Bonus Question (1 / day / player, first Solo round of the day):
-- - Random active standard topic & random difficulty
-- - Flat +60 extra points on correct answer (independent of difficulty/multiplier/Doppelnjoker)
-- - Anti-reroll: users.last_bonus_date = today (Europe/Berlin) is set immediately when displayed
-- - Swap joker forfeits the bonus (marker stays on the original question)
-- - Player stats & admin stats (total, correct, wrong, swapped)

ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS last_bonus_date date;

CREATE TABLE IF NOT EXISTS public.daily_bonus_questions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  bonus_date date NOT NULL,
  question_id uuid NOT NULL REFERENCES public.questions(id) ON DELETE CASCADE,
  status text NOT NULL DEFAULT 'shown' CHECK (status IN ('shown', 'correct', 'wrong', 'swapped')),
  bonus_points integer NOT NULL DEFAULT 0,
  shown_at timestamptz NOT NULL DEFAULT NOW(),
  resolved_at timestamptz,
  UNIQUE (user_id, bonus_date)
);

CREATE INDEX IF NOT EXISTS idx_daily_bonus_questions_user ON public.daily_bonus_questions (user_id, bonus_date DESC);
CREATE INDEX IF NOT EXISTS idx_daily_bonus_questions_status ON public.daily_bonus_questions (status);

ALTER TABLE public.daily_bonus_questions ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.daily_bonus_questions FROM PUBLIC, anon, authenticated;

ALTER TABLE public.score_events DROP CONSTRAINT IF EXISTS score_events_mode_check;
ALTER TABLE public.score_events
  ADD CONSTRAINT score_events_mode_check CHECK (
    mode = ANY (ARRAY[
      'single'::text,
      'mixed'::text,
      'mixed_8'::text,
      'duel_bonus'::text,
      'streak_bonus'::text,
      'daily'::text,
      'daily_bonus'::text,
      'bonus_question'::text
    ])
  );

-- 1. Candidate question for today's Solo bonus question (random standard topic & random difficulty)
CREATE OR REPLACE FUNCTION public.get_daily_bonus_candidate(
  p_user_id uuid,
  p_recovery_code text,
  p_exclude_ids uuid[] DEFAULT ARRAY[]::uuid[]
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_today date := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_user public.users%ROWTYPE;
  v_q RECORD;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);

  IF v_user.last_bonus_date = v_today OR EXISTS (
    SELECT 1 FROM public.daily_bonus_questions
    WHERE user_id = p_user_id AND bonus_date = v_today
  ) THEN
    RETURN jsonb_build_object('available', FALSE, 'question', NULL);
  END IF;

  SELECT q.id, q.topic_id, t.name AS topic_name, q.question_text,
         q.option_a, q.option_b, q.option_c, q.option_d, q.difficulty
  INTO v_q
  FROM public.questions q
  JOIN public.topics t ON t.id = q.topic_id
  LEFT JOIN public.user_question_history h
    ON h.user_id = p_user_id AND h.question_id = q.id
  WHERE t.is_active = TRUE
    AND COALESCE(t.is_special, FALSE) = FALSE
    AND NOT (q.id = ANY(COALESCE(p_exclude_ids, ARRAY[]::uuid[])))
  ORDER BY (h.question_id IS NULL) DESC, random()
  LIMIT 1;

  -- Fallback if exclude list filtered everything out
  IF v_q.id IS NULL THEN
    SELECT q.id, q.topic_id, t.name AS topic_name, q.question_text,
           q.option_a, q.option_b, q.option_c, q.option_d, q.difficulty
    INTO v_q
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND COALESCE(t.is_special, FALSE) = FALSE
    ORDER BY random()
    LIMIT 1;
  END IF;

  IF v_q.id IS NULL THEN
    RETURN jsonb_build_object('available', FALSE, 'question', NULL);
  END IF;

  RETURN jsonb_build_object(
    'available', TRUE,
    'question', jsonb_build_object(
      'id', v_q.id,
      'topic_id', v_q.topic_id,
      'topic_name', v_q.topic_name,
      'question_text', v_q.question_text,
      'option_a', v_q.option_a,
      'option_b', v_q.option_b,
      'option_c', v_q.option_c,
      'option_d', v_q.option_d,
      'difficulty', v_q.difficulty
    )
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_daily_bonus_candidate(uuid, text, uuid[]) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_daily_bonus_candidate(uuid, text, uuid[]) TO anon, authenticated;

-- 2. Anti-reroll claim: called immediately when the bonus question is displayed
CREATE OR REPLACE FUNCTION public.claim_daily_bonus_question(
  p_user_id uuid,
  p_recovery_code text,
  p_question_id uuid
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_today date := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_user public.users%ROWTYPE;
  v_existing public.daily_bonus_questions%ROWTYPE;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);
  SELECT * INTO v_user FROM public.users WHERE id = p_user_id FOR UPDATE;

  SELECT * INTO v_existing
  FROM public.daily_bonus_questions
  WHERE user_id = p_user_id AND bonus_date = v_today
  LIMIT 1;

  IF v_existing.id IS NOT NULL THEN
    RETURN jsonb_build_object(
      'claimed', (v_existing.question_id = p_question_id AND v_existing.status = 'shown'),
      'already_claimed', TRUE,
      'status', v_existing.status
    );
  END IF;

  IF v_user.last_bonus_date = v_today THEN
    RETURN jsonb_build_object(
      'claimed', FALSE,
      'already_claimed', TRUE,
      'status', 'used'
    );
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.questions WHERE id = p_question_id) THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  UPDATE public.users
  SET last_bonus_date = v_today
  WHERE id = p_user_id;

  INSERT INTO public.daily_bonus_questions (user_id, bonus_date, question_id, status, bonus_points, shown_at)
  VALUES (p_user_id, v_today, p_question_id, 'shown', 0, NOW())
  ON CONFLICT (user_id, bonus_date) DO NOTHING;

  RETURN jsonb_build_object(
    'claimed', TRUE,
    'already_claimed', FALSE,
    'status', 'shown'
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.claim_daily_bonus_question(uuid, text, uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.claim_daily_bonus_question(uuid, text, uuid) TO anon, authenticated;

-- 3. Player bonus question stats
CREATE OR REPLACE FUNCTION public.get_my_bonus_question_stats(
  p_user_id uuid,
  p_recovery_code text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_today date := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_total integer := 0;
  v_correct integer := 0;
  v_wrong integer := 0;
  v_swapped integer := 0;
  v_played_today boolean := FALSE;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT
    COUNT(*)::int,
    COUNT(*) FILTER (WHERE status = 'correct')::int,
    COUNT(*) FILTER (WHERE status = 'wrong')::int,
    COUNT(*) FILTER (WHERE status = 'swapped')::int,
    COALESCE(BOOL_OR(bonus_date = v_today), FALSE)
  INTO v_total, v_correct, v_wrong, v_swapped, v_played_today
  FROM public.daily_bonus_questions
  WHERE user_id = p_user_id;

  RETURN jsonb_build_object(
    'total', v_total,
    'correct', v_correct,
    'wrong', v_wrong,
    'swapped', v_swapped,
    'played_today', v_played_today
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_bonus_question_stats(uuid, text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_bonus_question_stats(uuid, text) TO anon, authenticated;

-- 4. Update use_swap_joker: swapping the bonus question forfeits the +60 extra points
CREATE OR REPLACE FUNCTION public.use_swap_joker(
  p_user_id uuid,
  p_question_id uuid,
  p_recovery_code text,
  p_duel_id uuid DEFAULT NULL::uuid,
  p_mode text DEFAULT 'single'::text,
  p_exclude_ids uuid[] DEFAULT ARRAY[]::uuid[]
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_today date := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_user public.users%ROWTYPE;
  v_duel public.duels%ROWTYPE;
  v_orig_q public.questions%ROWTYPE;
  v_new_q RECORD;
  v_attempt public.question_attempts%ROWTYPE;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
  v_new_count INTEGER;
  v_orig_slot_id UUID;
  v_bonus_forfeited BOOLEAN := FALSE;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);
  PERFORM public._settle_all_jokers();

  SELECT * INTO v_orig_q FROM public.questions WHERE id = p_question_id;
  IF v_orig_q.id IS NULL THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  IF p_duel_id IS NOT NULL THEN
    SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id;
    IF v_duel.id IS NULL THEN
      RAISE EXCEPTION 'Duell nicht gefunden.';
    END IF;
    IF v_duel.status <> 'active' THEN
      RAISE EXCEPTION 'Dieses Duell ist nicht mehr aktiv.';
    END IF;
    IF p_user_id <> v_duel.challenger_id AND p_user_id <> v_duel.opponent_id THEN
      RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
    END IF;
  END IF;

  SELECT * INTO v_user FROM public.users WHERE id = p_user_id FOR UPDATE;
  IF COALESCE(v_user.swap_jokers, 0) <= 0 THEN
    RAISE EXCEPTION 'Du hast aktuell keine Tauschjoker mehr.';
  END IF;

  IF p_duel_id IS NULL THEN
    INSERT INTO public.question_attempts (user_id, question_id, duel_id, mode, issued_at)
    VALUES (p_user_id, p_question_id, NULL, v_safe_mode, NOW())
    ON CONFLICT (user_id, question_id) WHERE (duel_id IS NULL AND answered_at IS NULL)
    DO NOTHING;
  ELSE
    INSERT INTO public.question_attempts (user_id, question_id, duel_id, mode, issued_at)
    VALUES (p_user_id, p_question_id, p_duel_id, v_safe_mode, NOW())
    ON CONFLICT (user_id, question_id, duel_id) WHERE (duel_id IS NOT NULL AND answered_at IS NULL)
    DO NOTHING;
  END IF;

  SELECT * INTO v_attempt
  FROM public.question_attempts
  WHERE user_id = p_user_id
    AND question_id = p_question_id
    AND (
      (p_duel_id IS NULL AND duel_id IS NULL)
      OR (p_duel_id IS NOT NULL AND duel_id = p_duel_id)
    )
  ORDER BY issued_at DESC
  LIMIT 1
  FOR UPDATE;

  IF v_attempt.id IS NULL THEN
    RAISE EXCEPTION 'Frageversuch nicht gefunden.';
  END IF;
  IF v_attempt.answered_at IS NOT NULL THEN
    RAISE EXCEPTION 'Diese Frage wurde bereits beantwortet.';
  END IF;
  IF COALESCE(v_attempt.eliminate_joker_used, FALSE) THEN
    RAISE EXCEPTION 'Der Ausschlussjoker wurde für diese Frage bereits aktiviert. Bitte erst tauschen, dann ausschließen.';
  END IF;
  IF COALESCE(v_attempt.time_joker_used, FALSE) OR COALESCE(v_attempt.double_joker_used, FALSE) THEN
    RAISE EXCEPTION 'Pro Quiz ist regulär nur ein Joker einsetzbar.';
  END IF;

  -- If the player swaps today's Bonus-Frage, the bonus marker stays on the original question and the +60 points are forfeited
  IF p_duel_id IS NULL THEN
    UPDATE public.daily_bonus_questions
    SET status = 'swapped',
        bonus_points = 0,
        resolved_at = NOW()
    WHERE user_id = p_user_id
      AND bonus_date = v_today
      AND question_id = p_question_id
      AND status = 'shown';
    IF FOUND THEN
      v_bonus_forfeited := TRUE;
    END IF;
  END IF;

  -- Neue zufällige Frage aus Standardthemen bei gleichem Schwierigkeitsgrad (ungespielt bevorzugt)
  SELECT q.id, q.topic_id, t.name AS topic_name, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.difficulty
  INTO v_new_q
  FROM public.questions q
  JOIN public.topics t ON t.id = q.topic_id
  LEFT JOIN public.user_question_history h
    ON h.user_id = p_user_id AND h.question_id = q.id
  WHERE t.is_active = TRUE
    AND COALESCE(t.is_special, FALSE) = FALSE
    AND q.difficulty = v_orig_q.difficulty
    AND q.id <> p_question_id
    AND NOT (q.id = ANY(COALESCE(p_exclude_ids, ARRAY[]::uuid[])))
  ORDER BY (h.question_id IS NULL) DESC, random()
  LIMIT 1;

  IF v_new_q.id IS NULL THEN
    RAISE EXCEPTION 'Aktuell keine passende Ersatzfrage in den Standardthemen gefunden.';
  END IF;

  v_orig_slot_id := COALESCE(v_attempt.swapped_from_question_id, p_question_id);

  DELETE FROM public.question_attempts WHERE id = v_attempt.id;

  IF p_duel_id IS NULL THEN
    INSERT INTO public.question_attempts (
      user_id, question_id, duel_id, mode, issued_at, swap_joker_used, swapped_from_question_id
    )
    VALUES (
      p_user_id, v_new_q.id, NULL, v_attempt.mode, NOW(), TRUE, v_orig_slot_id
    )
    ON CONFLICT (user_id, question_id) WHERE (duel_id IS NULL AND answered_at IS NULL)
    DO UPDATE SET
      issued_at = NOW(),
      mode = EXCLUDED.mode,
      swap_joker_used = TRUE,
      swapped_from_question_id = EXCLUDED.swapped_from_question_id,
      time_joker_used = FALSE,
      double_joker_used = FALSE,
      eliminate_joker_used = FALSE,
      eliminated_option = NULL;
  ELSE
    INSERT INTO public.question_attempts (
      user_id, question_id, duel_id, mode, issued_at, swap_joker_used, swapped_from_question_id
    )
    VALUES (
      p_user_id, v_new_q.id, p_duel_id, v_attempt.mode, NOW(), TRUE, v_orig_slot_id
    )
    ON CONFLICT (user_id, question_id, duel_id) WHERE (duel_id IS NOT NULL AND answered_at IS NULL)
    DO UPDATE SET
      issued_at = NOW(),
      mode = EXCLUDED.mode,
      swap_joker_used = TRUE,
      swapped_from_question_id = EXCLUDED.swapped_from_question_id,
      time_joker_used = FALSE,
      double_joker_used = FALSE,
      eliminate_joker_used = FALSE,
      eliminated_option = NULL;
  END IF;

  v_new_count := GREATEST(0, COALESCE(v_user.swap_jokers, 0) - 1);

  UPDATE public.users
  SET swap_jokers = v_new_count,
      last_active_at = NOW()
  WHERE id = p_user_id;

  RETURN jsonb_build_object(
    'success', TRUE,
    'swap_jokers_left', v_new_count,
    'max_swap_jokers', 3,
    'bonus_forfeited', v_bonus_forfeited,
    'question', jsonb_build_object(
      'id', v_new_q.id,
      'topic_id', v_new_q.topic_id,
      'topic_name', v_new_q.topic_name,
      'question_text', v_new_q.question_text,
      'option_a', v_new_q.option_a,
      'option_b', v_new_q.option_b,
      'option_c', v_new_q.option_c,
      'option_d', v_new_q.option_d,
      'difficulty', v_new_q.difficulty
    )
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.use_swap_joker(uuid, uuid, text, uuid, text, uuid[]) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.use_swap_joker(uuid, uuid, text, uuid, text, uuid[]) TO anon, authenticated;

-- 5. Update _submit_answer_internal: award +60 extra points when today's bonus question is answered correctly
-- (preserving duel streak mode and base-only Doppelnjoker rule)
CREATE OR REPLACE FUNCTION public._submit_answer_internal(
  p_user_id uuid,
  p_question_id uuid,
  p_selected_option text,
  p_elapsed_ms integer,
  p_mode text,
  p_topic_id uuid DEFAULT NULL::uuid,
  p_duel_id uuid DEFAULT NULL::uuid,
  p_recovery_code text DEFAULT NULL::text,
  p_mixed_difficulty boolean DEFAULT false
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_today date := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_user public.users%ROWTYPE;
  v_q public.questions%ROWTYPE;
  v_topic_is_special BOOLEAN := FALSE;
  v_attempt public.question_attempts%ROWTYPE;
  v_already_answered BOOLEAN := FALSE;
  v_is_correct BOOLEAN;
  v_base_points INTEGER;
  v_multiplier NUMERIC;
  v_speed_bonus INTEGER := 0;
  v_points_earned INTEGER := 0;
  v_double_applied BOOLEAN := FALSE;
  v_is_bonus_question BOOLEAN := FALSE;
  v_bonus_question_points INTEGER := 0;
  v_bonus_row public.daily_bonus_questions%ROWTYPE;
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
  v_elapsed INTEGER;
  v_timeout_limit_ms INTEGER := 47000;
  v_selected TEXT := upper(trim(coalesce(p_selected_option, '')));
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  SELECT * INTO v_user FROM public.users WHERE id = p_user_id FOR UPDATE;

  IF v_selected NOT IN ('', 'A', 'B', 'C', 'D') THEN
    v_selected := '';
  END IF;

  SELECT * INTO v_q FROM public.questions WHERE id = p_question_id;
  IF v_q.id IS NULL THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  SELECT COALESCE(t.is_special, FALSE) INTO v_topic_is_special
  FROM public.topics t
  WHERE t.id = v_q.topic_id;

  SELECT * INTO v_attempt
  FROM public.question_attempts
  WHERE user_id = p_user_id
    AND question_id = p_question_id
    AND (
      (p_duel_id IS NULL AND duel_id IS NULL)
      OR (p_duel_id IS NOT NULL AND duel_id = p_duel_id)
    )
  ORDER BY issued_at DESC
  LIMIT 1
  FOR UPDATE;

  IF v_attempt.id IS NULL THEN
    RAISE EXCEPTION 'Kein serverseitiger Frageversuch gefunden. Bitte lade die Seite neu.';
  END IF;

  IF p_duel_id IS NULL AND v_attempt.mode IN ('single', 'mixed', 'mixed_8') THEN
    v_safe_mode := v_attempt.mode;
  END IF;

  IF v_safe_mode = 'mixed' AND v_topic_is_special THEN
    v_safe_mode := 'single';
  END IF;

  IF COALESCE(v_attempt.time_joker_used, FALSE) THEN
    v_timeout_limit_ms := 67000;
  END IF;

  IF v_attempt.answered_at IS NOT NULL AND v_attempt.elapsed_ms_server IS NOT NULL THEN
    v_elapsed := GREATEST(0, v_attempt.elapsed_ms_server);
    IF v_attempt.selected_option IS NOT NULL THEN
      v_selected := v_attempt.selected_option;
    END IF;
  ELSE
    v_elapsed := GREATEST(0, (EXTRACT(EPOCH FROM (NOW() - v_attempt.issued_at)) * 1000)::int);
    UPDATE public.question_attempts
    SET selected_option = v_selected,
        answered_at = NOW(),
        elapsed_ms_server = v_elapsed
    WHERE id = v_attempt.id;
  END IF;

  v_is_correct := (v_selected <> '') AND (v_selected = v_q.correct_option) AND (v_elapsed <= v_timeout_limit_ms);
  v_base_points := public._difficulty_points(v_q.difficulty);
  v_multiplier := CASE
    WHEN v_safe_mode = 'mixed' THEN 1.5
    WHEN v_safe_mode = 'mixed_8' THEN 1.2
    ELSE 1.0
  END;

  IF p_duel_id IS NULL THEN
    SELECT * INTO v_bonus_row
    FROM public.daily_bonus_questions
    WHERE user_id = p_user_id
      AND bonus_date = v_today
      AND question_id = p_question_id
      AND status = 'shown'
    LIMIT 1
    FOR UPDATE;

    IF v_bonus_row.id IS NOT NULL THEN
      v_is_bonus_question := TRUE;
    END IF;
  END IF;

  -- Bonus question may be a question the player saw before; do NOT suppress it via already_answered
  IF p_duel_id IS NULL AND NOT v_is_bonus_question THEN
    SELECT EXISTS(
      SELECT 1 FROM public.user_question_history
      WHERE user_id = p_user_id AND question_id = p_question_id
    ) INTO v_already_answered;
  END IF;

  IF v_already_answered THEN
    RETURN jsonb_build_object(
      'selected_option', v_selected,
      'is_correct', v_is_correct,
      'correct_option', v_q.correct_option,
      'explanation', v_q.explanation,
      'base_points', v_base_points,
      'multiplier', v_multiplier,
      'speed_bonus', 0,
      'points_earned', 0,
      'double_joker_used', COALESCE(v_attempt.double_joker_used, FALSE),
      'is_bonus_question', FALSE,
      'bonus_question_points', 0,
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
    IF v_elapsed < 10500 THEN
      v_speed_bonus := GREATEST(1, LEAST(5, CEIL((10500 - v_elapsed) / 2000.0)::int));
    END IF;
    IF COALESCE(v_attempt.double_joker_used, FALSE) THEN
      v_points_earned := (v_base_points * 2) + (round(v_base_points * v_multiplier)::int - v_base_points) + v_speed_bonus;
      v_double_applied := TRUE;
    ELSE
      v_points_earned := round(v_base_points * v_multiplier)::int + v_speed_bonus;
    END IF;
  END IF;

  INSERT INTO public.user_question_history (user_id, question_id, is_correct, answered_at)
  VALUES (p_user_id, p_question_id, v_is_correct, NOW())
  ON CONFLICT (user_id, question_id)
  DO UPDATE SET is_correct = EXCLUDED.is_correct, answered_at = NOW();

  INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
  VALUES (p_user_id, v_points_earned, v_safe_mode, coalesce(p_topic_id, v_q.topic_id), p_duel_id, NOW());

  -- Resolve daily bonus question (flat +60 extra points on correct answer)
  IF v_is_bonus_question THEN
    IF v_is_correct THEN
      v_bonus_question_points := 60;
      UPDATE public.daily_bonus_questions
      SET status = 'correct',
          bonus_points = 60,
          resolved_at = NOW()
      WHERE id = v_bonus_row.id;

      INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
      VALUES (p_user_id, 60, 'bonus_question', v_q.topic_id, NULL, NOW());
    ELSE
      UPDATE public.daily_bonus_questions
      SET status = 'wrong',
          bonus_points = 0,
          resolved_at = NOW()
      WHERE id = v_bonus_row.id;
    END IF;
  END IF;

  v_streak_eligible := (v_safe_mode = 'mixed') AND (NOT v_topic_is_special) AND coalesce(p_mixed_difficulty, FALSE);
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
    'selected_option', v_selected,
    'is_correct', v_is_correct,
    'correct_option', v_q.correct_option,
    'explanation', v_q.explanation,
    'base_points', v_base_points,
    'multiplier', v_multiplier,
    'speed_bonus', v_speed_bonus,
    'points_earned', v_points_earned,
    'double_joker_used', v_double_applied,
    'is_bonus_question', v_is_bonus_question,
    'bonus_question_points', v_bonus_question_points,
    'streak_current', v_streak_current,
    'streak_progress', v_streak_progress,
    'streak_bonus', v_streak_bonus,
    'streak_triggered', v_streak_triggered,
    'streak_best', v_streak_best,
    'streak_count', v_streak_count
  );
END;
$function$;
REVOKE ALL ON FUNCTION public._submit_answer_internal(uuid, uuid, text, integer, text, uuid, uuid, text, boolean) FROM PUBLIC, anon, authenticated;

-- 6. Update get_my_points_history to display bonus_question events
CREATE OR REPLACE FUNCTION public.get_my_points_history(p_user_id uuid, p_recovery_code text, p_days integer DEFAULT 7)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_days integer;
  v_since_utc timestamptz;
  v_total_points bigint := 0;
  v_items jsonb := '[]'::jsonb;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  v_days := GREATEST(1, LEAST(30, COALESCE(p_days, 7)));
  v_since_utc := (
    date_trunc('day', NOW() AT TIME ZONE 'Europe/Berlin')
    - make_interval(days => v_days - 1)
  ) AT TIME ZONE 'Europe/Berlin';

  SELECT COALESCE(SUM(se.points), 0)::bigint
  INTO v_total_points
  FROM public.score_events se
  WHERE se.user_id = v_user.id
    AND se.earned_at >= v_since_utc
    AND se.points > 0;

  WITH raw_events AS (
    SELECT
      se.id,
      (se.earned_at AT TIME ZONE 'Europe/Berlin')::date AS berlin_day,
      se.earned_at,
      se.points,
      se.mode,
      se.duel_id,
      t.name AS topic_name,
      CASE
        WHEN se.duel_id IS NULL THEN NULL
        WHEN d.challenger_id = v_user.id THEN opp.name
        WHEN d.opponent_id = v_user.id THEN ch.name
        ELSE NULL
      END AS opponent_name,
      CASE
        WHEN se.mode = 'duel_bonus' THEN 'duel_bonus'
        WHEN se.mode = 'daily_bonus' THEN 'daily_bonus'
        WHEN se.mode = 'streak_bonus' THEN 'streak_bonus'
        WHEN se.mode = 'bonus_question' THEN 'bonus_question'
        WHEN se.mode = 'daily' THEN 'daily'
        WHEN se.duel_id IS NOT NULL THEN 'duel'
        WHEN se.mode = 'single' THEN 'solo_single'
        WHEN se.mode = 'mixed' THEN 'solo_mixed'
        WHEN se.mode = 'mixed_8' THEN 'solo_mixed_8'
        ELSE 'other'
      END AS kind,
      CASE
        WHEN se.mode IN ('single', 'mixed', 'mixed_8', 'daily') THEN true
        ELSE false
      END AS is_question
    FROM public.score_events se
    LEFT JOIN public.topics t ON t.id = se.topic_id
    LEFT JOIN public.duels d ON d.id = se.duel_id
    LEFT JOIN public.users ch ON ch.id = d.challenger_id
    LEFT JOIN public.users opp ON opp.id = d.opponent_id
    WHERE se.user_id = v_user.id
      AND se.earned_at >= v_since_utc
  ),
  grouped AS (
    SELECT
      re.berlin_day,
      re.kind,
      CASE WHEN re.kind IN ('duel', 'duel_bonus') THEN re.duel_id ELSE NULL END AS grp_duel_id,
      CASE WHEN re.kind = 'solo_single' THEN re.topic_name ELSE NULL END AS grp_topic_name,
      CASE
        WHEN re.kind IN ('duel_bonus', 'daily_bonus', 'streak_bonus', 'bonus_question') THEN re.id::text
        ELSE ''
      END AS grp_event_id,
      MAX(re.opponent_name) AS opponent_name,
      SUM(re.points)::bigint AS points,
      COUNT(*) FILTER (WHERE re.is_question)::integer AS questions_count,
      COUNT(*) FILTER (WHERE re.is_question AND re.points > 0)::integer AS correct_count,
      MAX(re.earned_at) AS last_earned_at
    FROM raw_events re
    GROUP BY
      re.berlin_day,
      re.kind,
      grp_duel_id,
      grp_topic_name,
      grp_event_id
    HAVING SUM(re.points) > 0
  )
  SELECT COALESCE(
    jsonb_agg(
      jsonb_build_object(
        'day', to_char(g.berlin_day, 'YYYY-MM-DD'),
        'kind', g.kind,
        'points', g.points,
        'questions_count', g.questions_count,
        'correct_count', g.correct_count,
        'topic_name', g.grp_topic_name,
        'opponent_name', g.opponent_name,
        'last_earned_at', g.last_earned_at
      )
      ORDER BY g.berlin_day DESC, g.last_earned_at DESC
    ),
    '[]'::jsonb
  )
  INTO v_items
  FROM grouped g;

  RETURN jsonb_build_object(
    'days', v_days,
    'total_points', v_total_points,
    'items', v_items
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_points_history(uuid, text, integer) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_points_history(uuid, text, integer) TO anon, authenticated;

-- 7. Update admin_get_stats with bonus question overview (all non-bot players)
CREATE OR REPLACE FUNCTION public.admin_get_stats(p_admin_password text)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_result jsonb;
  v_prev_year DATE := (date_trunc('year', NOW() AT TIME ZONE 'Europe/Berlin') - INTERVAL '1 year')::date;
BEGIN
  PERFORM public._assert_admin(p_admin_password);
  PERFORM public._settle_all_jokers();

  WITH non_bot_users AS (
    SELECT
      u.id,
      u.name,
      u.last_active_at,
      COALESCE(u.time_jokers, 0) AS time_jokers,
      COALESCE(u.swap_jokers, 0) AS swap_jokers,
      COALESCE(u.double_jokers, 0) AS double_jokers
    FROM public.users u
    WHERE COALESCE(u.is_bot, FALSE) = FALSE
  ),
  bot_users AS (
    SELECT u.id
    FROM public.users u
    WHERE COALESCE(u.is_bot, FALSE) = TRUE
  ),
  answer_events AS (
    SELECT se.user_id, se.topic_id, se.mode, se.points, se.earned_at
    FROM public.score_events se
    JOIN non_bot_users u ON u.id = se.user_id
    WHERE se.mode IN ('single', 'mixed', 'mixed_8', 'daily')
  ),
  duel_user_rows AS (
    SELECT d.id AS duel_id, d.status, d.challenger_id, d.opponent_id, d.challenger_score, d.opponent_score, d.forfeited_by
    FROM public.duels d
  ),
  user_duel_counts AS (
    SELECT u_id AS user_id, COUNT(DISTINCT duel_id) AS duels_played
    FROM (
      SELECT challenger_id AS u_id, duel_id FROM duel_user_rows
      UNION ALL
      SELECT opponent_id AS u_id, duel_id FROM duel_user_rows
    ) s
    JOIN non_bot_users nbu ON nbu.id = s.u_id
    GROUP BY u_id
  ),
  top_active AS (
    SELECT
      u.id AS user_id,
      u.name,
      COUNT(ae.*)::int AS total_answers,
      COALESCE((SELECT SUM(se2.points) FROM public.score_events se2 WHERE se2.user_id = u.id), 0)::bigint AS total_points,
      COALESCE(udc.duels_played, 0)::int AS duels_played,
      u.last_active_at
    FROM non_bot_users u
    LEFT JOIN answer_events ae ON ae.user_id = u.id
    LEFT JOIN user_duel_counts udc ON udc.user_id = u.id
    GROUP BY u.id, u.name, u.last_active_at, udc.duels_played
    ORDER BY total_answers DESC, total_points DESC, u.last_active_at DESC NULLS LAST
    LIMIT 3
  ),
  quci_duels AS (
    SELECT
      d.id,
      d.status,
      CASE WHEN d.challenger_id IN (SELECT id FROM bot_users) THEN d.opponent_id ELSE d.challenger_id END AS human_id,
      CASE WHEN d.challenger_id IN (SELECT id FROM bot_users) THEN d.opponent_score ELSE d.challenger_score END AS human_score,
      CASE WHEN d.challenger_id IN (SELECT id FROM bot_users) THEN d.challenger_score ELSE d.opponent_score END AS bot_score
    FROM public.duels d
    WHERE (d.challenger_id IN (SELECT id FROM bot_users) OR d.opponent_id IN (SELECT id FROM bot_users))
      AND d.status <> 'cancelled'
  ),
  top_quci AS (
    SELECT
      u.id AS user_id,
      u.name,
      COUNT(*)::int AS duels_count,
      COUNT(*) FILTER (WHERE qd.status = 'completed')::int AS completed_count,
      COUNT(*) FILTER (WHERE qd.status = 'completed' AND qd.human_score > qd.bot_score)::int AS wins,
      COUNT(*) FILTER (WHERE qd.status = 'completed' AND qd.human_score < qd.bot_score)::int AS losses,
      COUNT(*) FILTER (WHERE qd.status = 'completed' AND qd.human_score = qd.bot_score)::int AS draws
    FROM quci_duels qd
    JOIN non_bot_users u ON u.id = qd.human_id
    GROUP BY u.id, u.name
    ORDER BY duels_count DESC, completed_count DESC, wins DESC, u.name ASC
    LIMIT 3
  ),
  top_topics AS (
    SELECT
      t.id AS topic_id,
      t.name AS topic_name,
      COALESCE(t.is_special, FALSE) AS is_special,
      COUNT(*)::int AS plays_count,
      COUNT(DISTINCT ae.user_id)::int AS unique_players
    FROM answer_events ae
    JOIN public.topics t ON t.id = ae.topic_id
    WHERE ae.mode = 'single' AND ae.topic_id IS NOT NULL
    GROUP BY t.id, t.name, t.is_special
    ORDER BY plays_count DESC, unique_players DESC, t.name ASC
    LIMIT 3
  ),
  top_kids AS (
    SELECT
      u.id AS user_id,
      u.name,
      COUNT(*)::int AS total_answers,
      COUNT(*) FILTER (WHERE ae.points > 0)::int AS correct_answers,
      COALESCE(SUM(ae.points), 0)::bigint AS total_points,
      ROUND((COUNT(*) FILTER (WHERE ae.points > 0)::numeric * 100.0) / GREATEST(COUNT(*), 1), 1)::float AS accuracy_pct
    FROM answer_events ae
    JOIN public.topics t ON t.id = ae.topic_id
    JOIN non_bot_users u ON u.id = ae.user_id
    WHERE ae.topic_id IS NOT NULL
      AND (
        lower(trim(t.name)) LIKE '%kids%'
        OR lower(trim(t.name)) LIKE '%kinder%'
        OR lower(trim(t.name)) LIKE '%cleverle%'
        OR lower(trim(t.name)) LIKE '%leseratten%'
        OR lower(trim(t.name)) LIKE '%bookworms%'
      )
    GROUP BY u.id, u.name
    ORDER BY total_answers DESC, total_points DESC, correct_answers DESC, u.name ASC
    LIMIT 3
  ),
  duel_round_topics AS (
    SELECT
      NULLIF(r->>'topic_id', '') AS topic_id_text,
      NULLIF(r->>'topic_name', '') AS topic_name,
      NULLIF(r->>'picker_id', '') AS picker_id_text
    FROM public.duels d
    CROSS JOIN LATERAL jsonb_array_elements(COALESCE(d.rounds_json, '[]'::jsonb)) AS r
    WHERE r->>'mode' = 'single'
      AND COALESCE(r->>'topic_id', '') <> ''
  ),
  top_duel_topics AS (
    SELECT
      COALESCE(t.id::text, drt.topic_id_text) AS topic_id,
      COALESCE(t.name, drt.topic_name, 'Unbekannt') AS topic_name,
      COUNT(*)::int AS picks_count
    FROM duel_round_topics drt
    LEFT JOIN public.topics t ON t.id::text = drt.topic_id_text
    WHERE drt.picker_id_text IS NULL
       OR drt.picker_id_text NOT IN (SELECT id::text FROM bot_users)
    GROUP BY COALESCE(t.id::text, drt.topic_id_text), COALESCE(t.name, drt.topic_name, 'Unbekannt')
    ORDER BY picks_count DESC, topic_name ASC
    LIMIT 3
  ),
  top_accuracy AS (
    SELECT
      u.id AS user_id,
      u.name,
      COUNT(*)::int AS total_answers,
      COUNT(*) FILTER (WHERE ae.points > 0)::int AS correct_answers,
      ROUND((COUNT(*) FILTER (WHERE ae.points > 0)::numeric * 100.0) / GREATEST(COUNT(*), 1), 1)::float AS accuracy_pct
    FROM answer_events ae
    JOIN non_bot_users u ON u.id = ae.user_id
    GROUP BY u.id, u.name
    HAVING COUNT(*) >= 20
    ORDER BY accuracy_pct DESC, correct_answers DESC, total_answers DESC
    LIMIT 3
  ),
  top_hearts AS (
    SELECT
      u.id AS user_id,
      u.name,
      COUNT(*)::int AS hearts_count
    FROM public.player_hearts ph
    JOIN non_bot_users u ON u.id = ph.recipient_id
    GROUP BY u.id, u.name
    ORDER BY hearts_count DESC, u.name ASC
    LIMIT 3
  ),
  top_jokers AS (
    SELECT
      u.id AS user_id,
      u.name,
      (SELECT COUNT(*)::int FROM public.daily_joker_awards dja WHERE dja.user_id = u.id) AS jokers_won,
      (SELECT COUNT(*)::int FROM public.weekly_joker_awards wja WHERE wja.user_id = u.id) AS weekly_wins,
      (SELECT COUNT(*)::int FROM public.monthly_joker_awards mja WHERE mja.user_id = u.id) AS monthly_wins,
      (SELECT COUNT(*)::int FROM public.yearly_joker_awards yja WHERE yja.user_id = u.id) AS yearly_wins,
      u.time_jokers::int AS current_jokers,
      u.swap_jokers::int AS swap_jokers,
      u.double_jokers::int AS double_jokers
    FROM non_bot_users u
    WHERE (
      (SELECT COUNT(*) FROM public.daily_joker_awards dja WHERE dja.user_id = u.id) +
      (SELECT COUNT(*) FROM public.weekly_joker_awards wja WHERE wja.user_id = u.id) +
      (SELECT COUNT(*) FROM public.monthly_joker_awards mja WHERE mja.user_id = u.id) +
      (SELECT COUNT(*) FROM public.yearly_joker_awards yja WHERE yja.user_id = u.id)
    ) > 0
    ORDER BY
      (
        (SELECT COUNT(*) FROM public.daily_joker_awards dja WHERE dja.user_id = u.id) +
        (SELECT COUNT(*) FROM public.weekly_joker_awards wja WHERE wja.user_id = u.id) +
        (SELECT COUNT(*) FROM public.monthly_joker_awards mja WHERE mja.user_id = u.id) +
        (SELECT COUNT(*) FROM public.yearly_joker_awards yja WHERE yja.user_id = u.id)
      ) DESC,
      jokers_won DESC,
      u.name ASC
    LIMIT 5
  )
  SELECT jsonb_build_object(
    'generated_at', NOW(),
    'overview', jsonb_build_object(
      'total_players', (SELECT COUNT(*)::int FROM non_bot_users),
      'active_players_7d', (SELECT COUNT(*)::int FROM non_bot_users WHERE last_active_at >= NOW() - INTERVAL '7 days'),
      'active_players_24h', (SELECT COUNT(*)::int FROM non_bot_users WHERE last_active_at >= NOW() - INTERVAL '24 hours'),
      'total_answers', (SELECT COUNT(*)::int FROM answer_events),
      'total_correct', (SELECT COUNT(*)::int FROM answer_events WHERE points > 0),
      'total_duels', (SELECT COUNT(*)::int FROM public.duels),
      'completed_duels', (SELECT COUNT(*)::int FROM public.duels WHERE status = 'completed'),
      'active_duels', (SELECT COUNT(*)::int FROM public.duels WHERE status IN ('pending', 'active')),
      'quci_duels_total', (SELECT COUNT(*)::int FROM quci_duels),
      'daily_challenges_completed', (SELECT COUNT(*)::int FROM public.daily_challenge_attempts dca JOIN non_bot_users u ON u.id = dca.user_id),
      'total_hearts', (SELECT COUNT(*)::int FROM public.player_hearts),
      'jokers_in_circulation', (SELECT COALESCE(SUM(time_jokers + swap_jokers + double_jokers), 0)::int FROM non_bot_users),
      'jokers_used', (SELECT COUNT(*)::int FROM public.question_attempts qa JOIN non_bot_users u ON u.id = qa.user_id WHERE COALESCE(qa.time_joker_used, FALSE) OR COALESCE(qa.swap_joker_used, FALSE) OR COALESCE(qa.double_joker_used, FALSE) OR COALESCE(qa.eliminate_joker_used, FALSE)),
      'time_jokers_in_circulation', (SELECT COALESCE(SUM(time_jokers), 0)::int FROM non_bot_users),
      'time_jokers_used', (SELECT COUNT(*)::int FROM public.question_attempts qa JOIN non_bot_users u ON u.id = qa.user_id WHERE COALESCE(qa.time_joker_used, FALSE)),
      'swap_jokers_in_circulation', (SELECT COALESCE(SUM(swap_jokers), 0)::int FROM non_bot_users),
      'swap_jokers_used', (SELECT COUNT(*)::int FROM public.question_attempts qa JOIN non_bot_users u ON u.id = qa.user_id WHERE COALESCE(qa.swap_joker_used, FALSE)),
      'double_jokers_in_circulation', (SELECT COALESCE(SUM(double_jokers), 0)::int FROM non_bot_users),
      'double_jokers_used', (SELECT COUNT(*)::int FROM public.question_attempts qa JOIN non_bot_users u ON u.id = qa.user_id WHERE COALESCE(qa.double_joker_used, FALSE)),
      'eliminate_jokers_used', (SELECT COUNT(*)::int FROM public.yearly_joker_weekly_uses ywu JOIN non_bot_users u ON u.id = ywu.user_id),
      'yearly_champions_count', (SELECT COUNT(*)::int FROM public.yearly_joker_awards yja JOIN non_bot_users u ON u.id = yja.user_id WHERE yja.award_year = v_prev_year),
      'bonus_questions_total', (SELECT COUNT(*)::int FROM public.daily_bonus_questions dbq JOIN non_bot_users u ON u.id = dbq.user_id),
      'bonus_questions_correct', (SELECT COUNT(*)::int FROM public.daily_bonus_questions dbq JOIN non_bot_users u ON u.id = dbq.user_id WHERE dbq.status = 'correct'),
      'bonus_questions_wrong', (SELECT COUNT(*)::int FROM public.daily_bonus_questions dbq JOIN non_bot_users u ON u.id = dbq.user_id WHERE dbq.status = 'wrong'),
      'bonus_questions_swapped', (SELECT COUNT(*)::int FROM public.daily_bonus_questions dbq JOIN non_bot_users u ON u.id = dbq.user_id WHERE dbq.status = 'swapped')
    ),
    'mode_breakdown', jsonb_build_object(
      'single', (SELECT COUNT(*)::int FROM answer_events WHERE mode = 'single'),
      'mixed', (SELECT COUNT(*)::int FROM answer_events WHERE mode = 'mixed'),
      'mixed_8', (SELECT COUNT(*)::int FROM answer_events WHERE mode = 'mixed_8'),
      'daily', (SELECT COUNT(*)::int FROM answer_events WHERE mode = 'daily')
    ),
    'top_active_players', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_active x), '[]'::jsonb),
    'top_quci_challengers', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_quci x), '[]'::jsonb),
    'top_topics', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_topics x), '[]'::jsonb),
    'top_kids_players', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_kids x), '[]'::jsonb),
    'top_duel_topics', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_duel_topics x), '[]'::jsonb),
    'top_accuracy_players', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_accuracy x), '[]'::jsonb),
    'top_hearts_received', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_hearts x), '[]'::jsonb),
    'top_joker_winners', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_jokers x), '[]'::jsonb)
  ) INTO v_result;

  RETURN v_result;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_get_stats(text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_get_stats(text) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
