-- Fix gegen sofortige Fragen-Wiederholungen:
-- Statt die gesamte user_question_history zu löschen, sobald weniger als
-- v_limit ungespielte Fragen übrig sind, bleibt die Historie erhalten.
-- Ungespielte Fragen kommen weiterhin zuerst (zufällig); ist ein Pool
-- tatsächlich durchgespielt, werden die am längsten nicht mehr gespielten
-- Fragen zuerst gezogen (LRU: answered_at ASC NULLS FIRST).

BEGIN;

CREATE OR REPLACE FUNCTION public.get_unplayed_questions(
  p_user_id uuid,
  p_topic_id uuid DEFAULT NULL::uuid,
  p_limit integer DEFAULT 6,
  p_difficulty text DEFAULT NULL::text,
  p_topic_ids uuid[] DEFAULT NULL::uuid[],
  p_recovery_code text DEFAULT NULL::text
)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_limit INTEGER := greatest(1, least(coalesce(p_limit, 6), 20));
  v_diff TEXT := NULLIF(lower(trim(coalesce(p_difficulty, ''))), '');
  v_has_multi BOOLEAN := (p_topic_ids IS NOT NULL AND coalesce(array_length(p_topic_ids, 1), 0) > 0);
  v_unplayed_count INTEGER;
  v_total_count INTEGER;
  v_pool_reset BOOLEAN := FALSE;
  v_questions JSONB;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  IF v_diff IS NOT NULL AND v_diff NOT IN ('easy', 'medium', 'hard') THEN
    v_diff := NULL;
  END IF;

  IF v_has_multi THEN
    SELECT COUNT(*) INTO v_total_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND q.topic_id = ANY(p_topic_ids)
      AND (v_diff IS NULL OR q.difficulty = v_diff);

    SELECT COUNT(*) INTO v_unplayed_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND q.topic_id = ANY(p_topic_ids)
      AND (v_diff IS NULL OR q.difficulty = v_diff)
      AND NOT EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      );
  ELSIF p_topic_id IS NULL THEN
    SELECT COUNT(*) INTO v_total_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND (v_diff IS NULL OR q.difficulty = v_diff);

    SELECT COUNT(*) INTO v_unplayed_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND (v_diff IS NULL OR q.difficulty = v_diff)
      AND NOT EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      );
  ELSE
    SELECT COUNT(*) INTO v_total_count
    FROM public.questions q
    WHERE q.topic_id = p_topic_id
      AND (v_diff IS NULL OR q.difficulty = v_diff);

    SELECT COUNT(*) INTO v_unplayed_count
    FROM public.questions q
    WHERE q.topic_id = p_topic_id
      AND (v_diff IS NULL OR q.difficulty = v_diff)
      AND NOT EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      );
  END IF;

  IF v_total_count = 0 THEN
    RETURN jsonb_build_object('questions', '[]'::jsonb, 'pool_reset', FALSE);
  END IF;

  -- Hinweisflag setzen, wenn der Pool erschöpft ist (OHNE die Historie zu löschen!)
  IF v_unplayed_count < v_limit AND v_total_count > 0 THEN
    v_pool_reset := TRUE;
  END IF;

  SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
  INTO v_questions
  FROM (
    SELECT
      q.id,
      q.topic_id,
      t.name AS topic_name,
      q.question_text,
      q.option_a,
      q.option_b,
      q.option_c,
      q.option_d,
      q.difficulty
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    LEFT JOIN public.user_question_history h
      ON h.user_id = p_user_id AND h.question_id = q.id
    WHERE (
      (v_has_multi AND t.is_active = TRUE AND q.topic_id = ANY(p_topic_ids))
      OR (NOT v_has_multi AND p_topic_id IS NULL AND t.is_active = TRUE)
      OR (NOT v_has_multi AND p_topic_id IS NOT NULL AND q.topic_id = p_topic_id)
    )
      AND (v_diff IS NULL OR q.difficulty = v_diff)
    ORDER BY
      CASE WHEN h.question_id IS NULL THEN 0 ELSE 1 END ASC,
      h.answered_at ASC NULLS FIRST,
      random()
    LIMIT v_limit
  ) sub;

  RETURN jsonb_build_object(
    'questions', v_questions,
    'pool_reset', v_pool_reset
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.get_unplayed_questions(uuid, uuid, integer, text, uuid[], text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_unplayed_questions(uuid, uuid, integer, text, uuid[], text) TO anon, authenticated;

COMMIT;
