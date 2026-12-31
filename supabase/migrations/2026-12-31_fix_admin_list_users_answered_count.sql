-- Fix admin_list_users so answered_count is computed consistently from
-- public.score_events (matching get_leaderboard, get_my_difficulty_stats,
-- and admin_get_stats) instead of public.user_question_history.

CREATE OR REPLACE FUNCTION public.admin_list_users(p_admin_password text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_result JSONB;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
  INTO v_result
  FROM (
    SELECT
      u.id,
      u.name,
      u.email,
      u.email_opt_in,
      ''::TEXT AS recovery_code,
      TRUE AS has_recovery_code,
      u.invited_by,
      ui.name AS invited_by_name,
      COALESCE((
        SELECT COUNT(*)::BIGINT
        FROM public.users ref
        WHERE ref.invited_by = u.id
      ), 0) AS invited_count,
      u.created_at,
      u.last_active_at,
      COALESCE((
        SELECT SUM(se.points)::BIGINT
        FROM public.score_events se
        WHERE se.user_id = u.id
      ), 0) AS total_points,
      COALESCE((
        SELECT COUNT(*)::BIGINT
        FROM public.score_events se
        WHERE se.user_id = u.id
          AND se.mode IN ('single', 'mixed', 'mixed_8', 'daily')
      ), 0) AS answered_count
    FROM public.users u
    LEFT JOIN public.users ui ON ui.id = u.invited_by
    ORDER BY lower(u.name) ASC
  ) sub;

  RETURN v_result;
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_list_users(p_admin_password text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_list_users(p_admin_password text) TO anon, authenticated;
