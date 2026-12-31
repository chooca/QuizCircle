-- Extend get_leaderboard to also support previous calendar month ('prev_monthly')
-- and previous calendar year ('prev_yearly') in Europe/Berlin time, keeping the
-- existing 2-argument signature for full backwards compatibility.

CREATE OR REPLACE FUNCTION public.get_leaderboard(p_period text, p_all_seasons boolean DEFAULT false)
 RETURNS TABLE(rank bigint, user_id uuid, player_name text, total_points bigint, answered_count bigint, correct_count bigint, accuracy numeric, hearts_count bigint)
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_now_local TIMESTAMP;
  v_start_utc TIMESTAMPTZ := NULL;
  v_end_utc TIMESTAMPTZ := NULL;
  v_season_raw TEXT;
  v_season_start TIMESTAMPTZ := NULL;
BEGIN
  v_now_local := NOW() AT TIME ZONE 'Europe/Berlin';

  CASE lower(coalesce(p_period, 'all_time'))
    WHEN 'daily' THEN
      v_start_utc := date_trunc('day', v_now_local) AT TIME ZONE 'Europe/Berlin';
    WHEN 'weekly' THEN
      v_start_utc := date_trunc('week', v_now_local) AT TIME ZONE 'Europe/Berlin';
    WHEN 'monthly' THEN
      v_start_utc := date_trunc('month', v_now_local) AT TIME ZONE 'Europe/Berlin';
    WHEN 'prev_monthly' THEN
      v_end_utc := date_trunc('month', v_now_local) AT TIME ZONE 'Europe/Berlin';
      v_start_utc := (date_trunc('month', v_now_local) - interval '1 month') AT TIME ZONE 'Europe/Berlin';
    WHEN 'yearly' THEN
      v_start_utc := date_trunc('year', v_now_local) AT TIME ZONE 'Europe/Berlin';
    WHEN 'prev_yearly' THEN
      v_end_utc := date_trunc('year', v_now_local) AT TIME ZONE 'Europe/Berlin';
      v_start_utc := (date_trunc('year', v_now_local) - interval '1 year') AT TIME ZONE 'Europe/Berlin';
    ELSE
      v_start_utc := NULL;
  END CASE;

  IF NOT coalesce(p_all_seasons, FALSE) THEN
    SELECT NULLIF(trim(value), '') INTO v_season_raw
    FROM public.app_settings
    WHERE key = 'season_started_at';

    IF v_season_raw IS NOT NULL THEN
      v_season_start := v_season_raw::timestamptz;
      IF v_start_utc IS NULL OR v_season_start > v_start_utc THEN
        v_start_utc := v_season_start;
      END IF;
    END IF;
  END IF;

  RETURN QUERY
  WITH score_agg AS (
    SELECT
      se.user_id,
      COALESCE(SUM(se.points), 0)::BIGINT AS total_points,
      COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed', 'mixed_8', 'daily'))::BIGINT AS answered_count,
      COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed', 'mixed_8', 'daily') AND se.points > 0)::BIGINT AS correct_count
    FROM public.score_events se
    WHERE (v_start_utc IS NULL OR se.earned_at >= v_start_utc)
      AND (v_end_utc IS NULL OR se.earned_at < v_end_utc)
    GROUP BY se.user_id
  ),
  hearts_agg AS (
    SELECT
      ph.recipient_id AS user_id,
      COUNT(*)::BIGINT AS hearts_count
    FROM public.player_hearts ph
    GROUP BY ph.recipient_id
  ),
  combined AS (
    SELECT
      u.id AS user_id,
      u.name AS player_name,
      COALESCE(sa.total_points, 0)::BIGINT AS total_points,
      COALESCE(sa.answered_count, 0)::BIGINT AS answered_count,
      COALESCE(sa.correct_count, 0)::BIGINT AS correct_count,
      COALESCE(ht.hearts_count, 0)::BIGINT AS hearts_count
    FROM public.users u
    LEFT JOIN score_agg sa ON sa.user_id = u.id
    LEFT JOIN hearts_agg ht ON ht.user_id = u.id
    WHERE NOT COALESCE(u.is_bot, FALSE)
      AND (COALESCE(sa.total_points, 0) > 0 OR COALESCE(sa.answered_count, 0) > 0)
  )
  SELECT
    ROW_NUMBER() OVER (ORDER BY c.total_points DESC, c.correct_count DESC, lower(c.player_name) ASC) AS rank,
    c.user_id,
    c.player_name,
    c.total_points,
    c.answered_count,
    c.correct_count,
    CASE
      WHEN c.answered_count > 0 THEN ROUND((c.correct_count::NUMERIC / c.answered_count::NUMERIC) * 100, 1)
      ELSE 0.0
    END AS accuracy,
    c.hearts_count
  FROM combined c
  ORDER BY rank ASC;
END;
$function$;

REVOKE ALL ON FUNCTION public.get_leaderboard(p_period text, p_all_seasons boolean) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_leaderboard(p_period text, p_all_seasons boolean) TO anon, authenticated;
