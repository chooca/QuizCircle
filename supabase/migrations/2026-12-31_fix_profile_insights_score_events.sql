-- Switch get_my_profile_insights strengths/weaknesses from public.user_question_history
-- to public.score_events (mode IN ('single', 'mixed', 'mixed_8', 'daily')) so topic
-- stats match the exact same source of truth as get_leaderboard, get_my_difficulty_stats,
-- admin_get_stats, and admin_list_users.
-- Also allow fastest_correct_ms to validate correctness from qa.selected_option vs
-- questions.correct_option (falling back to user_question_history.is_correct when
-- selected_option is NULL on older attempts).

CREATE OR REPLACE FUNCTION public.get_my_profile_insights(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_min_answered INTEGER := 3;
  v_topic_count INTEGER := 0;
  v_strengths JSONB := '[]'::jsonb;
  v_weaknesses JSONB := '[]'::jsonb;
  v_strength_ids UUID[] := ARRAY[]::UUID[];
  v_timed_count INTEGER := 0;
  v_avg_ms INTEGER := NULL;
  v_fastest_correct_ms INTEGER := NULL;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT COUNT(*)::int INTO v_topic_count
  FROM (
    SELECT se.topic_id
    FROM public.score_events se
    WHERE se.user_id = p_user_id
      AND se.mode IN ('single', 'mixed', 'mixed_8', 'daily')
      AND se.topic_id IS NOT NULL
    GROUP BY se.topic_id
    HAVING COUNT(*) >= 3
  ) sub;

  IF v_topic_count < 2 THEN
    v_min_answered := 1;
  END IF;

  WITH topic_stats AS (
    SELECT
      t.id AS topic_id,
      t.name AS topic_name,
      COUNT(*)::int AS answered,
      COUNT(*) FILTER (WHERE se.points > 0)::int AS correct,
      ROUND((COUNT(*) FILTER (WHERE se.points > 0) * 100.0) / COUNT(*))::int AS accuracy
    FROM public.score_events se
    JOIN public.topics t ON t.id = se.topic_id
    WHERE se.user_id = p_user_id
      AND se.mode IN ('single', 'mixed', 'mixed_8', 'daily')
      AND se.topic_id IS NOT NULL
    GROUP BY t.id, t.name
    HAVING COUNT(*) >= v_min_answered
  ),
  top_rows AS (
    SELECT * FROM topic_stats
    ORDER BY accuracy DESC, answered DESC, lower(topic_name) ASC
    LIMIT 3
  )
  SELECT
    coalesce(jsonb_agg(jsonb_build_object(
      'topic_id', topic_id,
      'topic_name', topic_name,
      'answered', answered,
      'correct', correct,
      'accuracy', accuracy
    ) ORDER BY accuracy DESC, answered DESC, lower(topic_name) ASC), '[]'::jsonb),
    coalesce(array_agg(topic_id), ARRAY[]::UUID[])
  INTO v_strengths, v_strength_ids
  FROM top_rows;

  WITH topic_stats AS (
    SELECT
      t.id AS topic_id,
      t.name AS topic_name,
      COUNT(*)::int AS answered,
      COUNT(*) FILTER (WHERE se.points > 0)::int AS correct,
      ROUND((COUNT(*) FILTER (WHERE se.points > 0) * 100.0) / COUNT(*))::int AS accuracy
    FROM public.score_events se
    JOIN public.topics t ON t.id = se.topic_id
    WHERE se.user_id = p_user_id
      AND se.mode IN ('single', 'mixed', 'mixed_8', 'daily')
      AND se.topic_id IS NOT NULL
      AND NOT (t.id = ANY(v_strength_ids))
    GROUP BY t.id, t.name
    HAVING COUNT(*) >= v_min_answered
  ),
  bottom_rows AS (
    SELECT * FROM topic_stats
    ORDER BY accuracy ASC, answered DESC, lower(topic_name) ASC
    LIMIT 3
  )
  SELECT
    coalesce(jsonb_agg(jsonb_build_object(
      'topic_id', topic_id,
      'topic_name', topic_name,
      'answered', answered,
      'correct', correct,
      'accuracy', accuracy
    ) ORDER BY accuracy ASC, answered DESC, lower(topic_name) ASC), '[]'::jsonb)
  INTO v_weaknesses
  FROM bottom_rows;

  SELECT
    COUNT(*)::int,
    ROUND(AVG(LEAST(47000, GREATEST(0, qa.elapsed_ms_server))))::int
  INTO v_timed_count, v_avg_ms
  FROM public.question_attempts qa
  WHERE qa.user_id = p_user_id
    AND qa.elapsed_ms_server IS NOT NULL
    AND qa.elapsed_ms_server >= 0
    AND qa.elapsed_ms_server <= 47000;

  SELECT
    MIN(GREATEST(0, qa.elapsed_ms_server))::int
  INTO v_fastest_correct_ms
  FROM public.question_attempts qa
  LEFT JOIN public.questions q
    ON q.id = qa.question_id
  LEFT JOIN public.user_question_history h
    ON h.user_id = qa.user_id
   AND h.question_id = qa.question_id
  WHERE qa.user_id = p_user_id
    AND qa.elapsed_ms_server IS NOT NULL
    AND qa.elapsed_ms_server >= 0
    AND qa.elapsed_ms_server <= 47000
    AND (
      (qa.selected_option IS NOT NULL AND qa.selected_option = q.correct_option)
      OR (qa.selected_option IS NULL AND h.is_correct = TRUE)
    );

  RETURN jsonb_build_object(
    'strengths', v_strengths,
    'weaknesses', v_weaknesses,
    'timed_answers_count', v_timed_count,
    'avg_response_ms', v_avg_ms,
    'fastest_correct_ms', v_fastest_correct_ms
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.get_my_profile_insights(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_profile_insights(p_user_id uuid, p_recovery_code text) TO anon, authenticated;
