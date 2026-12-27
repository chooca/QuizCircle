-- Saison-Funktion (Soft-Reset ohne Datenverlust):
-- 1. Speichert optional season_started_at & season_name in app_settings.
-- 2. get_leaderboard(p_period, p_all_seasons) filtert standardmäßig ab season_started_at,
--    oder zeigt mit p_all_seasons = true die „Ewige Bestenliste“ (alle Punkte seit Start).
-- 3. Admin-RPCs: admin_start_new_season & admin_reset_season_filter.

DROP FUNCTION IF EXISTS public.get_leaderboard(TEXT);

CREATE OR REPLACE FUNCTION public.get_season_info()
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_started_at TEXT;
  v_name TEXT;
BEGIN
  SELECT value INTO v_started_at FROM public.app_settings WHERE key = 'season_started_at';
  SELECT value INTO v_name FROM public.app_settings WHERE key = 'season_name';

  RETURN jsonb_build_object(
    'season_started_at', NULLIF(trim(coalesce(v_started_at, '')), ''),
    'season_name', NULLIF(trim(coalesce(v_name, '')), '')
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.get_leaderboard(
  p_period TEXT,
  p_all_seasons BOOLEAN DEFAULT FALSE
)
RETURNS TABLE (
  rank BIGINT,
  user_id UUID,
  player_name TEXT,
  total_points BIGINT,
  answered_count BIGINT,
  correct_count BIGINT,
  accuracy NUMERIC
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_now_local TIMESTAMP;
  v_start_utc TIMESTAMPTZ := NULL;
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
    WHEN 'yearly' THEN
      v_start_utc := date_trunc('year', v_now_local) AT TIME ZONE 'Europe/Berlin';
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
      COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed'))::BIGINT AS played_questions
    FROM public.score_events se
    WHERE v_start_utc IS NULL OR se.earned_at >= v_start_utc
    GROUP BY se.user_id
  ),
  history_agg AS (
    SELECT
      h.user_id,
      COUNT(*)::BIGINT AS answered_count,
      COUNT(*) FILTER (WHERE h.is_correct)::BIGINT AS correct_count
    FROM public.user_question_history h
    WHERE v_start_utc IS NULL OR h.answered_at >= v_start_utc
    GROUP BY h.user_id
  ),
  combined AS (
    SELECT
      u.id AS user_id,
      u.name AS player_name,
      COALESCE(sa.total_points, 0)::BIGINT AS total_points,
      COALESCE(GREATEST(ha.answered_count, sa.played_questions), 0)::BIGINT AS answered_count,
      COALESCE(ha.correct_count, 0)::BIGINT AS correct_count
    FROM public.users u
    LEFT JOIN score_agg sa ON sa.user_id = u.id
    LEFT JOIN history_agg ha ON ha.user_id = u.id
    WHERE COALESCE(sa.total_points, 0) > 0 OR COALESCE(ha.answered_count, 0) > 0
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
    END AS accuracy
  FROM combined c
  ORDER BY rank ASC;
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_start_new_season(
  p_admin_password TEXT,
  p_season_name TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_now TIMESTAMPTZ := NOW();
  v_name TEXT;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  v_name := NULLIF(trim(coalesce(p_season_name, '')), '');
  IF v_name IS NULL THEN
    v_name := 'Saison ab ' || to_char(v_now AT TIME ZONE 'Europe/Berlin', 'DD.MM.YYYY');
  END IF;

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('season_started_at', v_now::text, v_now)
  ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value, updated_at = v_now;

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('season_name', v_name, v_now)
  ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value, updated_at = v_now;

  RETURN jsonb_build_object(
    'season_started_at', v_now::text,
    'season_name', v_name
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_reset_season_filter(
  p_admin_password TEXT
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  DELETE FROM public.app_settings WHERE key IN ('season_started_at', 'season_name');
  RETURN TRUE;
END;
$$;

GRANT EXECUTE ON FUNCTION public.get_season_info() TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_leaderboard(TEXT, BOOLEAN) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_start_new_season(TEXT, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_reset_season_filter(TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
