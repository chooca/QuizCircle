-- Spielerprofil-Insights:
-- 1. Themen (Stärken & Schwächen): Top-3 und niedrigste-3 Themen nach Trefferquote.
-- 2. Antworten (Tempo): Schnellste richtige Antwort & Durchschnittszeit aus serverseitigen question_attempts.

BEGIN;

CREATE OR REPLACE FUNCTION public.get_my_profile_insights(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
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

  -- Prüfen, ob genug Themen mit >= 3 Fragen vorhanden sind; sonst Fallback >= 1
  SELECT COUNT(*)::int INTO v_topic_count
  FROM (
    SELECT q.topic_id
    FROM public.user_question_history h
    JOIN public.questions q ON q.id = h.question_id
    WHERE h.user_id = p_user_id
    GROUP BY q.topic_id
    HAVING COUNT(*) >= 3
  ) sub;

  IF v_topic_count < 2 THEN
    v_min_answered := 1;
  END IF;

  -- Top 3 Stärken
  WITH topic_stats AS (
    SELECT
      t.id AS topic_id,
      t.name AS topic_name,
      COUNT(*)::int AS answered,
      COUNT(*) FILTER (WHERE h.is_correct)::int AS correct,
      ROUND((COUNT(*) FILTER (WHERE h.is_correct) * 100.0) / COUNT(*))::int AS accuracy
    FROM public.user_question_history h
    JOIN public.questions q ON q.id = h.question_id
    JOIN public.topics t ON t.id = q.topic_id
    WHERE h.user_id = p_user_id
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

  -- Bis zu 3 Schwächen (nicht identisch mit den Stärken)
  WITH topic_stats AS (
    SELECT
      t.id AS topic_id,
      t.name AS topic_name,
      COUNT(*)::int AS answered,
      COUNT(*) FILTER (WHERE h.is_correct)::int AS correct,
      ROUND((COUNT(*) FILTER (WHERE h.is_correct) * 100.0) / COUNT(*))::int AS accuracy
    FROM public.user_question_history h
    JOIN public.questions q ON q.id = h.question_id
    JOIN public.topics t ON t.id = q.topic_id
    WHERE h.user_id = p_user_id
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

  -- Antwortzeiten aus serverseitigen question_attempts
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
  JOIN public.user_question_history h
    ON h.user_id = qa.user_id
   AND h.question_id = qa.question_id
   AND h.is_correct = TRUE
  WHERE qa.user_id = p_user_id
    AND qa.elapsed_ms_server IS NOT NULL
    AND qa.elapsed_ms_server >= 0
    AND qa.elapsed_ms_server <= 47000;

  RETURN jsonb_build_object(
    'strengths', v_strengths,
    'weaknesses', v_weaknesses,
    'timed_answers_count', v_timed_count,
    'avg_response_ms', v_avg_ms,
    'fastest_correct_ms', v_fastest_correct_ms
  );
END;
$$;

REVOKE ALL ON FUNCTION public.get_my_profile_insights(UUID, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_my_profile_insights(UUID, TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';

COMMIT;
