-- =============================================================================
-- MIGRATION: Siege nach Tag / Monat / Jahr für das Spielerprofil
-- =============================================================================

CREATE OR REPLACE FUNCTION public.get_my_period_wins(
  p_user_id uuid,
  p_recovery_code text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_now_local timestamp;
  v_current_month_start_utc timestamptz;
  v_current_year_start_utc timestamptz;
  v_daily_wins integer := 0;
  v_monthly_wins integer := 0;
  v_yearly_wins integer := 0;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  PERFORM public._settle_daily_jokers();

  v_now_local := NOW() AT TIME ZONE 'Europe/Berlin';
  v_current_month_start_utc := date_trunc('month', v_now_local) AT TIME ZONE 'Europe/Berlin';
  v_current_year_start_utc := date_trunc('year', v_now_local) AT TIME ZONE 'Europe/Berlin';

  -- Tagessiege (identische Quelle wie im Joker-Bereich)
  SELECT COUNT(*)::integer
  INTO v_daily_wins
  FROM public.daily_joker_awards dja
  WHERE dja.user_id = v_user.id;

  -- Monatssiege (nur abgeschlossene Monate in Europe/Berlin, ohne Bots, Gleichstand zählt für alle Erstplatzierten)
  WITH monthly_totals AS (
    SELECT
      date_trunc('month', se.earned_at AT TIME ZONE 'Europe/Berlin')::date AS period_start,
      se.user_id,
      SUM(se.points)::bigint AS total_points
    FROM public.score_events se
    INNER JOIN public.users u ON u.id = se.user_id
    WHERE se.earned_at < v_current_month_start_utc
      AND NOT COALESCE(u.is_bot, FALSE)
    GROUP BY 1, 2
    HAVING SUM(se.points) > 0
  ),
  monthly_ranked AS (
    SELECT
      mt.user_id,
      RANK() OVER (PARTITION BY mt.period_start ORDER BY mt.total_points DESC) AS rnk
    FROM monthly_totals mt
  )
  SELECT COUNT(*)::integer
  INTO v_monthly_wins
  FROM monthly_ranked mr
  WHERE mr.user_id = v_user.id
    AND mr.rnk = 1;

  -- Jahressiege (nur abgeschlossene Jahre in Europe/Berlin, ohne Bots, Gleichstand zählt für alle Erstplatzierten)
  WITH yearly_totals AS (
    SELECT
      date_trunc('year', se.earned_at AT TIME ZONE 'Europe/Berlin')::date AS period_start,
      se.user_id,
      SUM(se.points)::bigint AS total_points
    FROM public.score_events se
    INNER JOIN public.users u ON u.id = se.user_id
    WHERE se.earned_at < v_current_year_start_utc
      AND NOT COALESCE(u.is_bot, FALSE)
    GROUP BY 1, 2
    HAVING SUM(se.points) > 0
  ),
  yearly_ranked AS (
    SELECT
      yt.user_id,
      RANK() OVER (PARTITION BY yt.period_start ORDER BY yt.total_points DESC) AS rnk
    FROM yearly_totals yt
  )
  SELECT COUNT(*)::integer
  INTO v_yearly_wins
  FROM yearly_ranked yr
  WHERE yr.user_id = v_user.id
    AND yr.rnk = 1;

  RETURN jsonb_build_object(
    'daily_wins', v_daily_wins,
    'monthly_wins', v_monthly_wins,
    'yearly_wins', v_yearly_wins,
    'total_wins', v_daily_wins + v_monthly_wins + v_yearly_wins
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.get_my_period_wins(uuid, text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_period_wins(uuid, text) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
