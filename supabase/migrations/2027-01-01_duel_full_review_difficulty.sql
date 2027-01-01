-- Include question difficulty in get_duel_full_review items so the frontend
-- can display base points (10/20/30 P.) for every question in the review.

BEGIN;

CREATE OR REPLACE FUNCTION public.get_duel_full_review(
  p_duel_id UUID,
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_is_challenger BOOLEAN;
  v_challenger_name TEXT;
  v_opponent_name TEXT;
  v_rounds JSONB := '[]'::jsonb;
  v_round JSONB;
  v_round_num INTEGER;
  v_topic_name TEXT;
  v_my_answers JSONB;
  v_items JSONB;
  v_ans JSONB;
  v_qid UUID;
  v_q public.questions%ROWTYPE;
  v_idx INTEGER;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_duel
  FROM public.duels
  WHERE id = p_duel_id;

  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;

  v_is_challenger := (p_user_id = v_duel.challenger_id);
  IF NOT v_is_challenger AND p_user_id <> v_duel.opponent_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  IF v_duel.status <> 'completed' THEN
    RAISE EXCEPTION 'Das Gesamt-Review ist erst nach Abschluss des Duells verfügbar.';
  END IF;

  SELECT name INTO v_challenger_name FROM public.users WHERE id = v_duel.challenger_id;
  SELECT name INTO v_opponent_name FROM public.users WHERE id = v_duel.opponent_id;

  FOR v_round IN
    SELECT elem
    FROM jsonb_array_elements(coalesce(v_duel.rounds_json, '[]'::jsonb)) AS elem
    ORDER BY coalesce((elem ->> 'round_number')::int, 0) ASC
  LOOP
    v_round_num := coalesce((v_round ->> 'round_number')::int, 1);
    v_topic_name := coalesce(v_round ->> 'topic_name', 'Gemischt');
    v_my_answers := CASE
      WHEN v_is_challenger THEN coalesce(v_round -> 'challenger_answers', '[]'::jsonb)
      ELSE coalesce(v_round -> 'opponent_answers', '[]'::jsonb)
    END;

    v_items := '[]'::jsonb;
    v_idx := 0;

    FOR v_ans IN SELECT * FROM jsonb_array_elements(v_my_answers) LOOP
      v_idx := v_idx + 1;
      v_qid := NULLIF(trim(coalesce(v_ans ->> 'question_id', '')), '')::uuid;
      SELECT * INTO v_q FROM public.questions WHERE id = v_qid;

      v_items := v_items || jsonb_build_array(
        jsonb_build_object(
          'index', v_idx,
          'question_id', v_ans ->> 'question_id',
          'question_text', coalesce(v_q.question_text, 'Frage ' || v_idx),
          'difficulty', v_q.difficulty,
          'option_a', coalesce(v_q.option_a, ''),
          'option_b', coalesce(v_q.option_b, ''),
          'option_c', coalesce(v_q.option_c, ''),
          'option_d', coalesce(v_q.option_d, ''),
          'selected_option', NULLIF(upper(trim(coalesce(v_ans ->> 'selected_option', ''))), ''),
          'correct_option', upper(trim(coalesce(v_ans ->> 'correct_option', v_q.correct_option, ''))),
          'is_correct', coalesce((v_ans ->> 'is_correct')::boolean, FALSE),
          'points_earned', coalesce((v_ans ->> 'points_earned')::int, 0),
          'explanation', coalesce(v_ans ->> 'explanation', v_q.explanation)
        )
      );
    END LOOP;

    v_rounds := v_rounds || jsonb_build_array(
      jsonb_build_object(
        'round_number', v_round_num,
        'topic_name', v_topic_name,
        'items', v_items
      )
    );
  END LOOP;

  RETURN jsonb_build_object(
    'duel_id', v_duel.id,
    'challenger_name', coalesce(v_challenger_name, 'Spieler ausgetreten'),
    'opponent_name', coalesce(v_opponent_name, 'Spieler ausgetreten'),
    'challenger_score', v_duel.challenger_score,
    'opponent_score', v_duel.opponent_score,
    'duel_mode', v_duel.duel_mode,
    'difficulty', v_duel.difficulty,
    'total_rounds', coalesce(v_duel.total_rounds, jsonb_array_length(v_rounds)),
    'rounds', v_rounds
  );
END;
$$;

REVOKE ALL ON FUNCTION public.get_duel_full_review(UUID, UUID, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_duel_full_review(UUID, UUID, TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';

COMMIT;
