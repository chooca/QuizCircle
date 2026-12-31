-- Reconstruct recoverable per-difficulty answers in get_my_difficulty_stats
-- by combining:
--   1. public.user_question_history (current unique history)
--   2. public.daily_challenge_attempts.answers_json (all Daily Challenge answers)
--   3. public.question_attempts rows with selected_option that are missing from
--      user_question_history (lost before the non-destructive LRU fix f9aaaaf)
-- while keeping total_answered / total_correct / total_accuracy aligned with
-- public.score_events (matching get_leaderboard).

CREATE OR REPLACE FUNCTION public.get_my_difficulty_stats(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_easy_answered INTEGER := 0;
  v_easy_correct INTEGER := 0;
  v_medium_answered INTEGER := 0;
  v_medium_correct INTEGER := 0;
  v_hard_answered INTEGER := 0;
  v_hard_correct INTEGER := 0;
  v_total_answered INTEGER := 0;
  v_total_correct INTEGER := 0;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  WITH daily_rows AS (
    SELECT
      (elem->>'question_id')::uuid AS question_id,
      COALESCE((elem->>'is_correct')::boolean, FALSE) AS is_correct
    FROM public.daily_challenge_attempts dca
    CROSS JOIN LATERAL jsonb_array_elements(COALESCE(dca.answers_json, '[]'::jsonb)) AS elem
    WHERE dca.user_id = p_user_id
      AND NULLIF(elem->>'question_id', '') IS NOT NULL
  ),
  missing_qa AS (
    SELECT
      qa.question_id,
      (qa.selected_option = q.correct_option) AS is_correct
    FROM public.question_attempts qa
    JOIN public.questions q ON q.id = qa.question_id
    WHERE qa.user_id = p_user_id
      AND qa.answered_at IS NOT NULL
      AND qa.mode NOT IN ('daily', 'daily_challenge')
      AND qa.selected_option IS NOT NULL
      AND NOT EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = qa.question_id
      )
      AND NOT EXISTS (
        SELECT 1 FROM daily_rows d
        WHERE d.question_id = qa.question_id
      )
  ),
  all_answers AS (
    SELECT h.question_id, h.is_correct
    FROM public.user_question_history h
    WHERE h.user_id = p_user_id
    UNION ALL
    SELECT d.question_id, d.is_correct
    FROM daily_rows d
    UNION ALL
    SELECT m.question_id, m.is_correct
    FROM missing_qa m
  )
  SELECT
    COUNT(*) FILTER (WHERE q.difficulty = 'easy')::int,
    COUNT(*) FILTER (WHERE q.difficulty = 'easy' AND a.is_correct)::int,
    COUNT(*) FILTER (WHERE q.difficulty = 'medium')::int,
    COUNT(*) FILTER (WHERE q.difficulty = 'medium' AND a.is_correct)::int,
    COUNT(*) FILTER (WHERE q.difficulty = 'hard')::int,
    COUNT(*) FILTER (WHERE q.difficulty = 'hard' AND a.is_correct)::int
  INTO
    v_easy_answered, v_easy_correct,
    v_medium_answered, v_medium_correct,
    v_hard_answered, v_hard_correct
  FROM all_answers a
  JOIN public.questions q ON q.id = a.question_id;

  SELECT
    COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed', 'mixed_8', 'daily'))::int,
    COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed', 'mixed_8', 'daily') AND se.points > 0)::int
  INTO
    v_total_answered,
    v_total_correct
  FROM public.score_events se
  WHERE se.user_id = p_user_id;

  RETURN jsonb_build_object(
    'easy', jsonb_build_object(
      'answered', v_easy_answered,
      'correct', v_easy_correct,
      'accuracy', CASE WHEN v_easy_answered > 0 THEN ROUND((v_easy_correct * 100.0) / v_easy_answered)::int ELSE 0 END
    ),
    'medium', jsonb_build_object(
      'answered', v_medium_answered,
      'correct', v_medium_correct,
      'accuracy', CASE WHEN v_medium_answered > 0 THEN ROUND((v_medium_correct * 100.0) / v_medium_answered)::int ELSE 0 END
    ),
    'hard', jsonb_build_object(
      'answered', v_hard_answered,
      'correct', v_hard_correct,
      'accuracy', CASE WHEN v_hard_answered > 0 THEN ROUND((v_hard_correct * 100.0) / v_hard_answered)::int ELSE 0 END
    ),
    'total_answered', v_total_answered,
    'total_correct', v_total_correct,
    'total_accuracy', CASE WHEN v_total_answered > 0 THEN ROUND((v_total_correct * 100.0) / v_total_answered)::int ELSE 0 END
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.get_my_difficulty_stats(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_difficulty_stats(p_user_id uuid, p_recovery_code text) TO anon, authenticated;
