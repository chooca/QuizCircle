-- Eigene Fragen-Statistik nach Schwierigkeit (Leicht / Mittel / Schwer)
-- Direkt aus public.user_question_history JOIN public.questions berechnet, abgesichert durch _assert_player.

BEGIN;

CREATE OR REPLACE FUNCTION public.get_my_difficulty_stats(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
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

  SELECT
    COUNT(*) FILTER (WHERE q.difficulty = 'easy')::int,
    COUNT(*) FILTER (WHERE q.difficulty = 'easy' AND h.is_correct)::int,
    COUNT(*) FILTER (WHERE q.difficulty = 'medium')::int,
    COUNT(*) FILTER (WHERE q.difficulty = 'medium' AND h.is_correct)::int,
    COUNT(*) FILTER (WHERE q.difficulty = 'hard')::int,
    COUNT(*) FILTER (WHERE q.difficulty = 'hard' AND h.is_correct)::int,
    COUNT(*)::int,
    COUNT(*) FILTER (WHERE h.is_correct)::int
  INTO
    v_easy_answered, v_easy_correct,
    v_medium_answered, v_medium_correct,
    v_hard_answered, v_hard_correct,
    v_total_answered, v_total_correct
  FROM public.user_question_history h
  JOIN public.questions q ON q.id = h.question_id
  WHERE h.user_id = p_user_id;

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
$$;

REVOKE ALL ON FUNCTION public.get_my_difficulty_stats(UUID, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_my_difficulty_stats(UUID, TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';

COMMIT;
