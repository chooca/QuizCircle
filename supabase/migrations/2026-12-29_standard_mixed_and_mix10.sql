-- Gemischte Fragen & Rundreise-Duell auf Standardthemen begrenzen + Mix von 8 auf 10 Kategorien erhöhen

BEGIN;

ALTER TABLE public.topics
  ADD COLUMN IF NOT EXISTS is_special BOOLEAN NOT NULL DEFAULT FALSE;

UPDATE public.topics
SET is_special = (
  LOWER(name) IN (
    'quiz for kids',
    'english for kids',
    'facts for kids',
    'quiz für cleverle',
    '80er kult & ndw',
    '90s tones',
    'allet berlin!',
    'alltag & kurioses',
    'challenger',
    'englischtest',
    'hoops & strings',
    'jugendsprache',
    'kneipenquiz',
    'könig fußball',
    'let’s party',
    'weltreise',
    'werbung & marken-mythen'
  )
  OR LOWER(name) LIKE '%for kids%'
  OR LOWER(name) LIKE '%kinder%'
  OR LOWER(name) LIKE '%cleverle%'
);

CREATE OR REPLACE FUNCTION public.start_duel_round(
  p_duel_id UUID,
  p_user_id UUID,
  p_topic_id UUID DEFAULT NULL,
  p_topic_ids UUID[] DEFAULT NULL,
  p_recovery_code TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_rounds JSONB;
  v_next_round INTEGER;
  v_total_rounds INTEGER;
  v_q_count INTEGER;
  v_effective_topic_id UUID := NULL;
  v_effective_topic_ids UUID[] := NULL;
  v_has_multi BOOLEAN := (p_topic_ids IS NOT NULL AND coalesce(array_length(p_topic_ids, 1), 0) > 0);
  v_existing_round JSONB := NULL;
  v_round_idx INTEGER;
  v_question_ids JSONB;
  v_questions JSONB;
  v_topic_name TEXT := 'Gemischte Fragen (Standard)';
  v_mode TEXT := 'mixed';
  v_pool JSONB;
  v_pool_reset BOOLEAN := FALSE;
  v_new_round JSONB;
  v_standard_ids UUID[];
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RAISE EXCEPTION 'Dieses Duell ist bereits beendet.';
  END IF;
  IF p_user_id <> v_duel.challenger_id AND p_user_id <> v_duel.opponent_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  v_total_rounds := COALESCE(v_duel.total_rounds, 4);
  v_q_count := COALESCE(v_duel.questions_per_round, 3);
  v_next_round := public._duel_player_next_round(v_duel, p_user_id);

  IF v_next_round IS NULL THEN
    RAISE EXCEPTION 'Du hast bereits alle Runden in diesem Duell abgeschlossen.';
  END IF;

  v_rounds := coalesce(v_duel.rounds_json, '[]'::jsonb);

  FOR v_round_idx IN 0..(jsonb_array_length(v_rounds) - 1) LOOP
    IF (v_rounds -> v_round_idx ->> 'round_number')::int = v_next_round THEN
      v_existing_round := v_rounds -> v_round_idx;
      EXIT;
    END IF;
  END LOOP;

  IF v_existing_round IS NOT NULL THEN
    v_question_ids := v_existing_round -> 'question_ids';
    v_mode := coalesce(v_existing_round ->> 'mode', 'mixed');
    v_topic_name := coalesce(v_existing_round ->> 'topic_name', 'Gemischte Fragen (Standard)');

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
      FROM jsonb_array_elements_text(v_question_ids) WITH ORDINALITY AS x(qid, ord)
      JOIN public.questions q ON q.id = x.qid::uuid
      JOIN public.topics t ON t.id = q.topic_id
      ORDER BY x.ord ASC
    ) sub;

    RETURN jsonb_build_object(
      'duel_id', v_duel.id,
      'round_number', v_next_round,
      'topic_id', NULLIF(v_existing_round ->> 'topic_id', '')::uuid,
      'topic_name', v_topic_name,
      'mode', v_mode,
      'difficulty', v_duel.difficulty,
      'pool_reset', FALSE,
      'questions', v_questions
    );
  END IF;

  SELECT array_agg(id) INTO v_standard_ids
  FROM public.topics
  WHERE is_active = TRUE AND is_special = FALSE;

  IF v_duel.duel_mode = 'random' THEN
    v_effective_topic_id := NULL;
    v_effective_topic_ids := v_standard_ids;
    v_topic_name := 'Rundreise (Standard)';
    v_mode := 'mixed';
  ELSIF v_has_multi THEN
    IF array_length(p_topic_ids, 1) <> 10 THEN
      RAISE EXCEPTION 'Bitte wähle genau 10 Kategorien aus.';
    END IF;
    v_effective_topic_id := NULL;
    v_effective_topic_ids := p_topic_ids;
    v_topic_name := 'Mix (10 Themen)';
    v_mode := 'mixed_8';
  ELSIF p_topic_id IS NOT NULL THEN
    v_effective_topic_id := p_topic_id;
    v_effective_topic_ids := NULL;
    SELECT name INTO v_topic_name FROM public.topics WHERE id = p_topic_id;
    v_mode := 'single';
  ELSE
    v_effective_topic_id := NULL;
    v_effective_topic_ids := v_standard_ids;
    v_topic_name := 'Gemischte Fragen (Standard)';
    v_mode := 'mixed';
  END IF;

  v_pool := public.get_unplayed_questions(
    p_user_id,
    v_effective_topic_id,
    v_q_count,
    v_duel.difficulty,
    v_effective_topic_ids,
    p_recovery_code
  );
  v_questions := v_pool -> 'questions';
  v_pool_reset := coalesce((v_pool ->> 'pool_reset')::boolean, FALSE);

  SELECT coalesce(jsonb_agg(q ->> 'id'), '[]'::jsonb)
  INTO v_question_ids
  FROM jsonb_array_elements(v_questions) AS q;

  IF jsonb_array_length(v_question_ids) < v_q_count THEN
    RAISE EXCEPTION 'Zu wenige Fragen für diese Kombination aus Kategorie und Schwierigkeitsgrad (mind. % benötigt).', v_q_count;
  END IF;

  v_new_round := jsonb_build_object(
    'round_number', v_next_round,
    'picker_id', p_user_id,
    'topic_id', v_effective_topic_id,
    'topic_ids', CASE WHEN v_effective_topic_ids IS NOT NULL THEN to_jsonb(v_effective_topic_ids) ELSE NULL END,
    'topic_name', v_topic_name,
    'mode', v_mode,
    'question_ids', v_question_ids,
    'challenger_answers', NULL,
    'opponent_answers', NULL,
    'challenger_points', 0,
    'opponent_points', 0
  );

  v_rounds := v_rounds || jsonb_build_array(v_new_round);

  UPDATE public.duels
  SET rounds_json = v_rounds,
      updated_at = NOW()
  WHERE id = v_duel.id;

  RETURN jsonb_build_object(
    'duel_id', v_duel.id,
    'round_number', v_next_round,
    'topic_id', v_effective_topic_id,
    'topic_name', v_topic_name,
    'mode', v_mode,
    'difficulty', v_duel.difficulty,
    'pool_reset', v_pool_reset,
    'questions', v_questions
  );
END;
$$;

COMMIT;
