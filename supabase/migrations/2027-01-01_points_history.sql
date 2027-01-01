-- =============================================================================
-- MIGRATION: 7-Tage Punkte-History RPC für das Spielerprofil
-- =============================================================================

CREATE OR REPLACE FUNCTION public.get_my_points_history(
  p_user_id uuid,
  p_recovery_code text,
  p_days integer DEFAULT 7
)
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
        WHEN re.kind IN ('duel_bonus', 'daily_bonus', 'streak_bonus') THEN re.id::text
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

NOTIFY pgrst, 'reload schema';
