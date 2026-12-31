-- Offene Herausforderungen an alle auf der Startseite
-- Herausforderer kann Thema & Schwierigkeit vorauswählen und sofort starten.
-- Erste Annahme wandelt die Herausforderung atomar in ein reguläres 1:1-Duell um.

BEGIN;

ALTER TABLE public.duels
  ADD COLUMN IF NOT EXISTS is_open_challenge boolean NOT NULL DEFAULT FALSE,
  ADD COLUMN IF NOT EXISTS open_topic_id uuid NULL REFERENCES public.topics(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS open_topic_name text NULL,
  ADD COLUMN IF NOT EXISTS open_expires_at timestamptz NULL;

CREATE INDEX IF NOT EXISTS duels_open_challenge_idx
  ON public.duels (open_expires_at)
  WHERE is_open_challenge = TRUE AND opponent_id IS NULL AND status = 'active';

CREATE OR REPLACE FUNCTION public.submit_duel_round(p_duel_id uuid, p_user_id uuid, p_round_number integer, p_answers jsonb, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_total_rounds INTEGER;
  v_rounds JSONB;
  v_round_idx INTEGER := -1;
  v_round JSONB;
  v_round_qids TEXT[];
  v_expected_count INTEGER := 0;
  v_seen_qids TEXT[] := ARRAY[]::TEXT[];
  v_qid_text TEXT;
  v_mode TEXT;
  v_topic_id UUID;
  v_ans JSONB;
  v_res JSONB;
  v_results JSONB := '[]'::jsonb;
  v_total_points INTEGER := 0;
  v_is_challenger BOOLEAN;
  v_new_challenger_score INTEGER;
  v_new_opponent_score INTEGER;
  v_my_next_round INTEGER;
  v_opp_next_round INTEGER;
  v_new_status TEXT := 'active';
  v_winner_id UUID := NULL;
  v_winner_is_bot BOOLEAN := FALSE;
  v_new_turn UUID := NULL;
  v_new_round_num INTEGER;
  v_challenger_done_at TIMESTAMPTZ;
  v_opponent_done_at TIMESTAMPTZ;
  v_close_announced_at TIMESTAMPTZ;
  v_close_announced_by UUID;
  v_close_deadline_at TIMESTAMPTZ;
  v_bot_id UUID;
  i INTEGER;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  IF p_answers IS NULL OR jsonb_typeof(p_answers) <> 'array' THEN
    RAISE EXCEPTION 'Ungültiges Antwortformat.';
  END IF;

  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RAISE EXCEPTION 'Dieses Duell ist bereits abgeschlossen oder wurde aufgegeben.';
  END IF;

  v_total_rounds := COALESCE(v_duel.total_rounds, 4);
  v_is_challenger := (p_user_id = v_duel.challenger_id);
  IF NOT v_is_challenger AND p_user_id <> v_duel.opponent_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  v_rounds := coalesce(v_duel.rounds_json, '[]'::jsonb);
  FOR i IN 0..(jsonb_array_length(v_rounds) - 1) LOOP
    IF (v_rounds -> i ->> 'round_number')::int = p_round_number THEN
      v_round_idx := i;
      v_round := v_rounds -> i;
      EXIT;
    END IF;
  END LOOP;

  IF v_round_idx < 0 THEN
    RAISE EXCEPTION 'Duellrunde nicht gefunden.';
  END IF;

  IF v_is_challenger AND jsonb_typeof(v_round -> 'challenger_answers') = 'array' THEN
    RAISE EXCEPTION 'Du hast diese Runde bereits gespielt.';
  END IF;
  IF NOT v_is_challenger AND jsonb_typeof(v_round -> 'opponent_answers') = 'array' THEN
    RAISE EXCEPTION 'Du hast diese Runde bereits gespielt.';
  END IF;

  SELECT coalesce(array_agg(x), ARRAY[]::TEXT[])
  INTO v_round_qids
  FROM jsonb_array_elements_text(coalesce(v_round -> 'question_ids', '[]'::jsonb)) AS x;

  v_expected_count := coalesce(array_length(v_round_qids, 1), 0);
  IF v_expected_count <= 0 THEN
    RAISE EXCEPTION 'Diese Duellrunde enthält keine gültigen Fragen.';
  END IF;

  IF jsonb_array_length(p_answers) <> v_expected_count THEN
    RAISE EXCEPTION 'Diese Duellrunde erfordert exakt % Antworten.', v_expected_count;
  END IF;

  v_mode := coalesce(v_round ->> 'mode', 'mixed');
  v_topic_id := NULLIF(v_round ->> 'topic_id', '')::uuid;

  FOR v_ans IN SELECT * FROM jsonb_array_elements(p_answers) LOOP
    v_qid_text := coalesce(v_ans ->> 'question_id', '');
    IF v_qid_text = '' OR NOT (v_qid_text = ANY(v_round_qids)) THEN
      RAISE EXCEPTION 'Eine eingereichte Frage gehört nicht zu dieser Duellrunde.';
    END IF;
    IF v_qid_text = ANY(v_seen_qids) THEN
      RAISE EXCEPTION 'Doppelte Antwort für dieselbe Frage in einer Duellrunde nicht erlaubt.';
    END IF;
    v_seen_qids := array_append(v_seen_qids, v_qid_text);

    v_res := public._submit_answer_internal(
      p_user_id,
      v_qid_text::uuid,
      v_ans ->> 'selected_option',
      coalesce((v_ans ->> 'elapsed_ms')::int, 45000),
      v_mode,
      v_topic_id,
      p_duel_id,
      p_recovery_code,
      FALSE
    );
    v_total_points := v_total_points + coalesce((v_res ->> 'points_earned')::int, 0);
    v_results := v_results || jsonb_build_array(
      jsonb_build_object(
        'question_id', v_qid_text,
        'selected_option', COALESCE(v_res ->> 'selected_option', ''),
        'is_correct', v_res -> 'is_correct',
        'correct_option', v_res -> 'correct_option',
        'explanation', v_res -> 'explanation',
        'points_earned', v_res -> 'points_earned',
        'speed_bonus', v_res -> 'speed_bonus'
      )
    );
  END LOOP;

  IF coalesce(array_length(v_seen_qids, 1), 0) <> v_expected_count THEN
    RAISE EXCEPTION 'Es müssen exakt alle % Fragen dieser Duellrunde beantwortet werden.', v_expected_count;
  END IF;

  IF v_is_challenger THEN
    v_round := jsonb_set(v_round, '{challenger_answers}', v_results);
    v_round := jsonb_set(v_round, '{challenger_points}', to_jsonb(v_total_points));
    v_new_challenger_score := v_duel.challenger_score + v_total_points;
    v_new_opponent_score := v_duel.opponent_score;
  ELSE
    v_round := jsonb_set(v_round, '{opponent_answers}', v_results);
    v_round := jsonb_set(v_round, '{opponent_points}', to_jsonb(v_total_points));
    v_new_challenger_score := v_duel.challenger_score;
    v_new_opponent_score := v_duel.opponent_score + v_total_points;
  END IF;

  v_rounds := jsonb_set(v_rounds, ARRAY[v_round_idx::text], v_round);
  v_duel.rounds_json := v_rounds;

  v_my_next_round := public._duel_player_next_round(v_duel, p_user_id);
  IF COALESCE(v_duel.is_open_challenge, FALSE) AND v_duel.opponent_id IS NULL THEN
    v_opp_next_round := 1;
  ELSE
    v_opp_next_round := public._duel_player_next_round(
      v_duel,
      CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END
    );
  END IF;

  v_challenger_done_at := v_duel.challenger_completed_at;
  v_opponent_done_at := v_duel.opponent_completed_at;
  IF v_is_challenger AND v_my_next_round IS NULL AND v_challenger_done_at IS NULL THEN
    v_challenger_done_at := NOW();
  END IF;
  IF NOT v_is_challenger AND v_my_next_round IS NULL AND v_opponent_done_at IS NULL THEN
    v_opponent_done_at := NOW();
  END IF;

  v_close_announced_at := v_duel.close_announced_at;
  v_close_announced_by := v_duel.close_announced_by;
  v_close_deadline_at := v_duel.close_deadline_at;

  IF v_my_next_round IS NULL AND v_opp_next_round IS NULL THEN
    v_new_status := 'completed';
    v_new_round_num := v_total_rounds;
    v_new_turn := NULL;
    v_close_announced_at := NULL;
    v_close_announced_by := NULL;
    v_close_deadline_at := NULL;

    IF v_new_challenger_score > v_new_opponent_score THEN
      v_winner_id := v_duel.challenger_id;
    ELSIF v_new_opponent_score > v_new_challenger_score THEN
      v_winner_id := v_duel.opponent_id;
    END IF;

    IF v_winner_id IS NOT NULL THEN
      SELECT COALESCE(is_bot, FALSE) INTO v_winner_is_bot FROM public.users WHERE id = v_winner_id;
      IF NOT COALESCE(v_winner_is_bot, FALSE) THEN
        INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
        VALUES (v_winner_id, 25, 'duel_bonus', NULL, p_duel_id, NOW())
        ON CONFLICT (duel_id) WHERE (mode = 'duel_bonus' AND duel_id IS NOT NULL) DO NOTHING;
      END IF;
    END IF;
  ELSE
    v_new_round_num := LEAST(v_total_rounds, GREATEST(COALESCE(v_my_next_round, v_total_rounds), COALESCE(v_opp_next_round, v_total_rounds)));
    IF v_my_next_round IS NULL THEN
      IF COALESCE(v_duel.is_open_challenge, FALSE) AND v_duel.opponent_id IS NULL THEN
        v_new_turn := NULL;
      ELSE
        v_new_turn := CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END;
      END IF;
    ELSE
      v_new_turn := p_user_id;
    END IF;
  END IF;

  UPDATE public.duels
  SET rounds_json = v_rounds,
      challenger_score = v_new_challenger_score,
      opponent_score = v_new_opponent_score,
      challenger_completed_at = v_challenger_done_at,
      opponent_completed_at = v_opponent_done_at,
      current_round = v_new_round_num,
      current_turn_user_id = v_new_turn,
      status = v_new_status,
      last_activity_at = NOW(),
      close_announced_at = v_close_announced_at,
      close_announced_by = v_close_announced_by,
      close_deadline_at = v_close_deadline_at,
      updated_at = NOW()
  WHERE id = v_duel.id;

  v_bot_id := public._quci_get_bot_id(FALSE);
  IF v_bot_id IS NOT NULL
     AND v_new_status = 'active'
     AND (v_duel.challenger_id = v_bot_id OR v_duel.opponent_id = v_bot_id)
  THEN
    PERFORM public._quci_play_duels();

    SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id;
    v_new_status := v_duel.status;
    v_new_challenger_score := v_duel.challenger_score;
    v_new_opponent_score := v_duel.opponent_score;
    v_my_next_round := public._duel_player_next_round(v_duel, p_user_id);
    IF COALESCE(v_duel.is_open_challenge, FALSE) AND v_duel.opponent_id IS NULL THEN
      v_opp_next_round := 1;
    ELSE
      v_opp_next_round := public._duel_player_next_round(
        v_duel,
        CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END
      );
    END IF;
    IF v_new_status = 'completed' THEN
      IF v_new_challenger_score > v_new_opponent_score THEN
        v_winner_id := v_duel.challenger_id;
      ELSIF v_new_opponent_score > v_new_challenger_score THEN
        v_winner_id := v_duel.opponent_id;
      ELSE
        v_winner_id := NULL;
      END IF;
    END IF;
  END IF;

  RETURN jsonb_build_object(
    'round_points', v_total_points,
    'results', v_results,
    'status', v_new_status,
    'winner_id', v_winner_id,
    'challenger_score', v_new_challenger_score,
    'opponent_score', v_new_opponent_score,
    'next_round', v_my_next_round,
    'opponent_done', (v_opp_next_round IS NULL)
  );
END;
$function$
;

REVOKE ALL ON FUNCTION public.submit_duel_round(uuid, uuid, integer, jsonb, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.submit_duel_round(uuid, uuid, integer, jsonb, text) TO anon, authenticated;

-- Neue offene Herausforderung an alle erstellen (max. 2 gleichzeitig pro Spieler, 24h gültig)
CREATE OR REPLACE FUNCTION public.create_open_challenge(
  p_challenger_id uuid,
  p_duel_mode text DEFAULT 'blitz',
  p_difficulty text DEFAULT NULL,
  p_topic_id uuid DEFAULT NULL,
  p_recovery_code text DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_mode text := lower(coalesce(p_duel_mode, 'blitz'));
  v_diff text := NULLIF(lower(trim(coalesce(p_difficulty, ''))), '');
  v_rounds integer;
  v_qpr integer;
  v_topic_name text := NULL;
  v_open_count integer := 0;
  v_duel public.duels%ROWTYPE;
BEGIN
  PERFORM public._assert_player(p_challenger_id, p_recovery_code);

  -- Abgelaufene offene Herausforderungen vorab aufräumen
  DELETE FROM public.duels
  WHERE is_open_challenge = TRUE
    AND opponent_id IS NULL
    AND open_expires_at IS NOT NULL
    AND open_expires_at <= NOW();

  SELECT COUNT(*)::int INTO v_open_count
  FROM public.duels
  WHERE challenger_id = p_challenger_id
    AND is_open_challenge = TRUE
    AND opponent_id IS NULL
    AND status = 'active';

  IF v_open_count >= 2 THEN
    RAISE EXCEPTION 'Du hast bereits 2 offene Herausforderungen aktiv. Ziehe zuerst eine zurück oder warte, bis jemand annimmt.';
  END IF;

  IF v_diff IS NOT NULL AND v_diff NOT IN ('easy', 'medium', 'hard') THEN
    v_diff := NULL;
  END IF;

  CASE v_mode
    WHEN 'blitz' THEN
      v_rounds := 1;
      v_qpr := 8;
    WHEN 'custom' THEN
      v_rounds := 3;
      v_qpr := 5;
    WHEN 'random' THEN
      v_rounds := 3;
      v_qpr := 5;
    ELSE
      v_mode := 'blitz';
      v_rounds := 1;
      v_qpr := 8;
  END CASE;

  IF v_mode = 'random' THEN
    v_topic_name := 'Rundreise (Standard)';
    p_topic_id := NULL;
  ELSIF p_topic_id IS NOT NULL THEN
    SELECT name INTO v_topic_name
    FROM public.topics
    WHERE id = p_topic_id AND is_active = TRUE;
    IF v_topic_name IS NULL THEN
      RAISE EXCEPTION 'Gewähltes Thema nicht gefunden.';
    END IF;
  ELSE
    v_topic_name := 'Gemischte Fragen (Standard)';
  END IF;

  INSERT INTO public.duels (
    challenger_id, opponent_id, status, duel_mode, difficulty,
    total_rounds, questions_per_round, current_round, current_turn_user_id,
    challenger_score, opponent_score, rounds_json, last_activity_at,
    is_open_challenge, open_topic_id, open_topic_name, open_expires_at
  )
  VALUES (
    p_challenger_id, NULL, 'active', v_mode, v_diff,
    v_rounds, v_qpr, 1, p_challenger_id,
    0, 0, '[]'::jsonb, NOW(),
    TRUE, p_topic_id, v_topic_name, NOW() + INTERVAL '24 hours'
  )
  RETURNING * INTO v_duel;

  RETURN to_jsonb(v_duel);
END;
$function$;

REVOKE ALL ON FUNCTION public.create_open_challenge(uuid, text, text, uuid, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.create_open_challenge(uuid, text, text, uuid, text) TO anon, authenticated;

-- Alle aktuell offenen Herausforderungen für die Startseite auflisten
CREATE OR REPLACE FUNCTION public.list_open_challenges(
  p_user_id uuid,
  p_recovery_code text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  -- Abgelaufene offene Herausforderungen aufräumen
  DELETE FROM public.duels
  WHERE is_open_challenge = TRUE
    AND opponent_id IS NULL
    AND open_expires_at IS NOT NULL
    AND open_expires_at <= NOW();

  RETURN COALESCE(
    (
      SELECT jsonb_agg(
        jsonb_build_object(
          'id', d.id,
          'challenger_id', d.challenger_id,
          'challenger_name', COALESCE(u.name, 'Spieler ausgetreten'),
          'duel_mode', d.duel_mode,
          'difficulty', d.difficulty,
          'total_rounds', d.total_rounds,
          'questions_per_round', d.questions_per_round,
          'topic_id', d.open_topic_id,
          'topic_name', COALESCE(d.open_topic_name, 'Gemischte Fragen (Standard)'),
          'challenger_score', d.challenger_score,
          'challenger_rounds_done', (
            SELECT COUNT(*)::int
            FROM jsonb_array_elements(COALESCE(d.rounds_json, '[]'::jsonb)) AS r
            WHERE jsonb_typeof(r -> 'challenger_answers') = 'array'
          ),
          'is_mine', (d.challenger_id = p_user_id),
          'expires_at', d.open_expires_at,
          'created_at', d.created_at
        )
        ORDER BY d.created_at DESC
      )
      FROM public.duels d
      LEFT JOIN public.users u ON u.id = d.challenger_id
      WHERE d.is_open_challenge = TRUE
        AND d.opponent_id IS NULL
        AND d.status = 'active'
        AND d.challenger_id IS NOT NULL
        AND (d.open_expires_at IS NULL OR d.open_expires_at > NOW())
    ),
    '[]'::jsonb
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.list_open_challenges(uuid, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.list_open_challenges(uuid, text) TO anon, authenticated;

-- Offene Herausforderung atomar annehmen (erster gewinnt!)
CREATE OR REPLACE FUNCTION public.accept_open_challenge(
  p_duel_id uuid,
  p_user_id uuid,
  p_recovery_code text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_duel public.duels%ROWTYPE;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_duel
  FROM public.duels
  WHERE id = p_duel_id
  FOR UPDATE;

  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Diese Herausforderung existiert nicht mehr.';
  END IF;

  IF NOT COALESCE(v_duel.is_open_challenge, FALSE) OR v_duel.opponent_id IS NOT NULL THEN
    RAISE EXCEPTION 'Diese Herausforderung wurde gerade schon angenommen!';
  END IF;

  IF v_duel.status <> 'active' OR (v_duel.open_expires_at IS NOT NULL AND v_duel.open_expires_at <= NOW()) THEN
    RAISE EXCEPTION 'Diese Herausforderung ist leider schon abgelaufen.';
  END IF;

  IF v_duel.challenger_id = p_user_id THEN
    RAISE EXCEPTION 'Du kannst deine eigene Herausforderung nicht annehmen.';
  END IF;

  UPDATE public.duels
  SET opponent_id = p_user_id,
      is_open_challenge = FALSE,
      open_expires_at = NULL,
      current_turn_user_id = CASE
        WHEN current_turn_user_id IS NULL THEN p_user_id
        ELSE current_turn_user_id
      END,
      last_activity_at = NOW(),
      updated_at = NOW()
  WHERE id = p_duel_id
  RETURNING * INTO v_duel;

  RETURN to_jsonb(v_duel);
END;
$function$;

REVOKE ALL ON FUNCTION public.accept_open_challenge(uuid, uuid, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.accept_open_challenge(uuid, uuid, text) TO anon, authenticated;

-- Eigene offene Herausforderung zurückziehen
CREATE OR REPLACE FUNCTION public.cancel_open_challenge(
  p_duel_id uuid,
  p_user_id uuid,
  p_recovery_code text
)
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_duel public.duels%ROWTYPE;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_duel
  FROM public.duels
  WHERE id = p_duel_id
  FOR UPDATE;

  IF v_duel.id IS NULL THEN
    RETURN FALSE;
  END IF;

  IF v_duel.challenger_id <> p_user_id THEN
    RAISE EXCEPTION 'Nur der Herausforderer kann diese Herausforderung zurückziehen.';
  END IF;

  IF NOT COALESCE(v_duel.is_open_challenge, FALSE) OR v_duel.opponent_id IS NOT NULL THEN
    RAISE EXCEPTION 'Diese Herausforderung wurde bereits angenommen und kann nicht mehr zurückgezogen werden.';
  END IF;

  DELETE FROM public.duels WHERE id = p_duel_id;
  RETURN TRUE;
END;
$function$;

REVOKE ALL ON FUNCTION public.cancel_open_challenge(uuid, uuid, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.cancel_open_challenge(uuid, uuid, text) TO anon, authenticated;

COMMIT;
