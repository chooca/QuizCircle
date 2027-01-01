-- =============================================================================
-- MIGRATION: Öffentliche Read-Only-RPC für die höchste aktuelle Sieger-Auszeichnung
-- Priorität: yearly > monthly > weekly > daily (pro Spieler max. 1 Badge)
-- =============================================================================

CREATE OR REPLACE FUNCTION public.get_current_winner_badges()
RETURNS TABLE(user_id uuid, player_name text, badge_kind text, period_label text)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_now_local timestamp := NOW() AT TIME ZONE 'Europe/Berlin';
  v_prev_year date := (date_trunc('year', v_now_local) - interval '1 year')::date;
  v_prev_month date := (date_trunc('month', v_now_local) - interval '1 month')::date;
  v_prev_week date := (date_trunc('week', v_now_local) - interval '1 week')::date;
  v_prev_day date := (date_trunc('day', v_now_local) - interval '1 day')::date;
BEGIN
  RETURN QUERY
  WITH all_awards AS (
    SELECT
      yja.user_id,
      u.name AS player_name,
      'yearly'::text AS badge_kind,
      EXTRACT(YEAR FROM yja.award_year)::int::text AS period_label,
      1 AS priority
    FROM public.yearly_joker_awards yja
    JOIN public.users u ON u.id = yja.user_id
    WHERE yja.award_year = v_prev_year
      AND NOT COALESCE(u.is_bot, FALSE)

    UNION ALL

    SELECT
      mja.user_id,
      u.name AS player_name,
      'monthly'::text AS badge_kind,
      to_char(mja.award_month, 'YYYY-MM') AS period_label,
      2 AS priority
    FROM public.monthly_joker_awards mja
    JOIN public.users u ON u.id = mja.user_id
    WHERE mja.award_month = v_prev_month
      AND NOT COALESCE(u.is_bot, FALSE)

    UNION ALL

    SELECT
      wja.user_id,
      u.name AS player_name,
      'weekly'::text AS badge_kind,
      'KW ' || to_char(wja.award_week, 'IW') AS period_label,
      3 AS priority
    FROM public.weekly_joker_awards wja
    JOIN public.users u ON u.id = wja.user_id
    WHERE wja.award_week = v_prev_week
      AND NOT COALESCE(u.is_bot, FALSE)

    UNION ALL

    SELECT
      dja.user_id,
      u.name AS player_name,
      'daily'::text AS badge_kind,
      to_char(dja.award_date, 'DD.MM.') AS period_label,
      4 AS priority
    FROM public.daily_joker_awards dja
    JOIN public.users u ON u.id = dja.user_id
    WHERE dja.award_date = v_prev_day
      AND NOT COALESCE(u.is_bot, FALSE)
  )
  SELECT DISTINCT ON (a.user_id)
    a.user_id,
    a.player_name,
    a.badge_kind,
    a.period_label
  FROM all_awards a
  ORDER BY a.user_id, a.priority ASC;
END;
$function$;

REVOKE ALL ON FUNCTION public.get_current_winner_badges() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_current_winner_badges() TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
