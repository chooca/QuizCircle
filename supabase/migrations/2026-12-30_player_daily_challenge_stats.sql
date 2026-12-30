-- Eigene Statistik für die Tägliche Quiz-Challenge (Teilnahmen, 3er-Serien, Bonus-Punkte, Richtige, aktueller Streak)
-- Direkt aus public.daily_challenge_attempts berechnet, abgesichert durch _assert_player.

BEGIN;

CREATE OR REPLACE FUNCTION public.get_my_daily_challenge_stats(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_today DATE := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_yesterday DATE := v_today - 1;
  v_participations INTEGER := 0;
  v_completed_streaks INTEGER := 0;
  v_total_bonus_points INTEGER := 0;
  v_total_correct INTEGER := 0;
  v_today_streak INTEGER := NULL;
  v_yesterday_streak INTEGER := NULL;
  v_current_streak INTEGER := 0;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT
    COUNT(*)::int,
    COUNT(*) FILTER (WHERE bonus_awarded > 0)::int,
    COALESCE(SUM(bonus_awarded), 0)::int,
    COALESCE(SUM(correct_count), 0)::int
  INTO
    v_participations,
    v_completed_streaks,
    v_total_bonus_points,
    v_total_correct
  FROM public.daily_challenge_attempts
  WHERE user_id = p_user_id;

  SELECT streak_day INTO v_today_streak
  FROM public.daily_challenge_attempts
  WHERE challenge_date = v_today AND user_id = p_user_id;

  IF v_today_streak IS NOT NULL THEN
    v_current_streak := v_today_streak;
  ELSE
    SELECT streak_day INTO v_yesterday_streak
    FROM public.daily_challenge_attempts
    WHERE challenge_date = v_yesterday AND user_id = p_user_id;

    IF COALESCE(v_yesterday_streak, 0) IN (1, 2) THEN
      v_current_streak := v_yesterday_streak;
    ELSE
      v_current_streak := 0;
    END IF;
  END IF;

  RETURN jsonb_build_object(
    'participations', v_participations,
    'completed_streaks', v_completed_streaks,
    'total_bonus_points', v_total_bonus_points,
    'total_correct', v_total_correct,
    'current_streak', v_current_streak
  );
END;
$$;

REVOKE ALL ON FUNCTION public.get_my_daily_challenge_stats(UUID, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_my_daily_challenge_stats(UUID, TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';

COMMIT;
