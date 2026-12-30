-- Feinschliffe für Qu·Ci:
-- 1. Pausenregel: bot_enabled = 'false' stoppt NUR Qu·Ci's automatische Aktivitäten
--    (keine neuen automatischen Duelle, keine automatischen Herzen).
--    Bereits laufende Duelle können regulär beendet werden.
-- 2. Manuelle Duelle durch Spieler gegen Qu·Ci bleiben auch während einer Pause möglich
--    und starten/spielen sofort regulär weiter.
-- 3. Tageslimit serverseitig in der Datenbank abgesichert über public.bot_daily_duel_log (PRIMARY KEY duel_date)
--    + Advisory Lock in _quci_maybe_create_duel().

BEGIN;

-- 1. Tabelle zur harten Datenbank-Absicherung von max. 1 automatischen Qu·Ci-Duell pro Tag
CREATE TABLE IF NOT EXISTS public.bot_daily_duel_log (
  duel_date DATE PRIMARY KEY,
  duel_id UUID REFERENCES public.duels(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

ALTER TABLE public.bot_daily_duel_log ENABLE ROW LEVEL SECURITY;

-- Bestehende von Qu·Ci gestartete Duelle rückwirkend eintragen (pro Tag höchstens 1)
INSERT INTO public.bot_daily_duel_log (duel_date, duel_id, created_at)
SELECT DISTINCT ON ((d.created_at AT TIME ZONE 'Europe/Berlin')::date)
  (d.created_at AT TIME ZONE 'Europe/Berlin')::date AS duel_date,
  d.id AS duel_id,
  d.created_at
FROM public.duels d
INNER JOIN public.users u ON u.id = d.challenger_id
WHERE u.name = 'Qu·Ci' AND COALESCE(u.is_bot, FALSE) = TRUE
ORDER BY (d.created_at AT TIME ZONE 'Europe/Berlin')::date, d.created_at ASC
ON CONFLICT (duel_date) DO NOTHING;

-- 2. Hilfsfunktion zum Abruf der Bot-ID (optional unabhängig vom Pause-Schalter)
DROP FUNCTION IF EXISTS public._quci_get_bot_id();

CREATE OR REPLACE FUNCTION public._quci_get_bot_id(p_require_enabled BOOLEAN DEFAULT TRUE)
RETURNS UUID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_enabled TEXT;
  v_bot_id UUID;
BEGIN
  IF p_require_enabled THEN
    SELECT lower(trim(value)) INTO v_enabled
    FROM public.app_settings
    WHERE key = 'bot_enabled';

    IF coalesce(v_enabled, 'true') IN ('false', '0', 'off', 'no') THEN
      RETURN NULL;
    END IF;
  END IF;

  SELECT id INTO v_bot_id
  FROM public.users
  WHERE name = 'Qu·Ci' AND COALESCE(is_bot, FALSE) = TRUE
  LIMIT 1;

  RETURN v_bot_id;
END;
$function$;

-- 3. _quci_play_duels: Bereits laufende / manuell gestartete Duelle auch bei pausiertem Bot regulär weiterspielen
CREATE OR REPLACE FUNCTION public._quci_play_duels()
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_bot_id UUID;
  v_duel public.duels%ROWTYPE;
  v_total_rounds INTEGER;
  v_qpr INTEGER;
  v_next_round INTEGER;
  v_rounds JSONB;
  v_round_idx INTEGER;
  v_round JSONB;
  v_is_challenger BOOLEAN;
  v_mode TEXT;
  v_topic_id UUID;
  v_topic_name TEXT;
  v_standard_ids UUID[];
  v_selected_topic_ids UUID[];
  v_qids TEXT[];
  v_qid_text TEXT;
  v_q public.questions%ROWTYPE;
  v_correct_prob NUMERIC;
  v_is_correct BOOLEAN;
  v_selected_opt TEXT;
  v_wrong_opts TEXT[];
  v_elapsed_ms INTEGER;
  v_base_points INTEGER;
  v_multiplier NUMERIC;
  v_speed_bonus INTEGER;
  v_points_earned INTEGER;
  v_round_points INTEGER;
  v_results JSONB;
  v_new_challenger_score INTEGER;
  v_new_opponent_score INTEGER;
  v_my_next_round INTEGER;
  v_opp_next_round INTEGER;
  v_new_status TEXT;
  v_winner_id UUID;
  v_new_turn UUID;
  v_new_round_num INTEGER;
  v_challenger_done_at TIMESTAMPTZ;
  v_opponent_done_at TIMESTAMPTZ;
  v_actions INTEGER := 0;
  i INTEGER;
BEGIN
  -- Bewusst p_require_enabled = FALSE: laufende & manuell gestartete Duelle sollen immer regulär fertigspielbar sein!
  v_bot_id := public._quci_get_bot_id(FALSE);
  IF v_bot_id IS NULL THEN
    RETURN 0;
  END IF;

  UPDATE public.users SET last_active_at = NOW() WHERE id = v_bot_id;

  -- Offene manuelle Herausforderungen an Qu·Ci automatisch annehmen
  UPDATE public.duels
  SET status = 'active',
      current_turn_user_id = challenger_id,
      last_activity_at = NOW(),
      updated_at = NOW()
  WHERE opponent_id = v_bot_id
    AND status = 'pending';

  GET DIAGNOSTICS v_actions = ROW_COUNT;

  SELECT array_agg(id) INTO v_standard_ids
  FROM public.topics
  WHERE is_active = TRUE AND is_special = FALSE;

  FOR v_duel IN
    SELECT *
    FROM public.duels
    WHERE status = 'active'
      AND (challenger_id = v_bot_id OR opponent_id = v_bot_id)
    ORDER BY updated_at ASC
  LOOP
    v_is_challenger := (v_duel.challenger_id = v_bot_id);
    v_total_rounds := COALESCE(v_duel.total_rounds, 3);
    v_qpr := COALESCE(v_duel.questions_per_round, 5);
    v_next_round := public._duel_player_next_round(v_duel, v_bot_id);

    IF v_next_round IS NULL THEN
      CONTINUE;
    END IF;

    v_rounds := COALESCE(v_duel.rounds_json, '[]'::jsonb);
    v_round_idx := -1;
    v_round := NULL;

    FOR i IN 0..(jsonb_array_length(v_rounds) - 1) LOOP
      IF (v_rounds -> i ->> 'round_number')::int = v_next_round THEN
        v_round_idx := i;
        v_round := v_rounds -> i;
        EXIT;
      END IF;
    END LOOP;

    IF v_round_idx < 0 THEN
      IF v_duel.duel_mode = 'random' THEN
        v_mode := 'mixed';
        v_topic_id := NULL;
        v_selected_topic_ids := v_standard_ids;
        v_topic_name := 'Rundreise (Standard)';
      ELSE
        SELECT t.id, t.name INTO v_topic_id, v_topic_name
        FROM public.topics t
        WHERE t.is_active = TRUE
          AND (
            SELECT COUNT(*) FROM public.questions q
            WHERE q.topic_id = t.id
              AND (v_duel.difficulty IS NULL OR q.difficulty = v_duel.difficulty)
          ) >= v_qpr
        ORDER BY random()
        LIMIT 1;

        IF v_topic_id IS NULL THEN
          CONTINUE;
        END IF;
        v_mode := 'single';
        v_selected_topic_ids := NULL;
      END IF;

      SELECT ARRAY_AGG(sub.id::text)
      INTO v_qids
      FROM (
        SELECT q.id
        FROM public.questions q
        WHERE (
            (v_topic_id IS NOT NULL AND q.topic_id = v_topic_id)
            OR (v_topic_id IS NULL AND q.topic_id = ANY(v_selected_topic_ids))
          )
          AND (v_duel.difficulty IS NULL OR q.difficulty = v_duel.difficulty)
        ORDER BY random()
        LIMIT v_qpr
      ) sub;

      IF COALESCE(array_length(v_qids, 1), 0) < v_qpr THEN
        CONTINUE;
      END IF;

      v_round := jsonb_build_object(
        'round_number', v_next_round,
        'picker_id', v_bot_id,
        'topic_id', v_topic_id,
        'topic_ids', CASE WHEN v_selected_topic_ids IS NOT NULL THEN to_jsonb(v_selected_topic_ids) ELSE NULL END,
        'topic_name', v_topic_name,
        'mode', v_mode,
        'question_ids', to_jsonb(v_qids),
        'challenger_answers', NULL,
        'opponent_answers', NULL,
        'challenger_points', 0,
        'opponent_points', 0
      );
      v_rounds := v_rounds || jsonb_build_array(v_round);
      v_round_idx := jsonb_array_length(v_rounds) - 1;
    ELSE
      v_mode := COALESCE(v_round ->> 'mode', 'mixed');
      SELECT COALESCE(array_agg(x), ARRAY[]::TEXT[])
      INTO v_qids
      FROM jsonb_array_elements_text(COALESCE(v_round -> 'question_ids', '[]'::jsonb)) AS x;
    END IF;

    v_multiplier := CASE
      WHEN v_mode = 'mixed' THEN 1.5
      WHEN v_mode = 'mixed_8' THEN 1.2
      ELSE 1.0
    END;

    v_results := '[]'::jsonb;
    v_round_points := 0;

    FOREACH v_qid_text IN ARRAY v_qids LOOP
      SELECT * INTO v_q FROM public.questions WHERE id = v_qid_text::uuid;
      IF v_q.id IS NULL THEN
        CONTINUE;
      END IF;

      v_correct_prob := CASE v_q.difficulty
        WHEN 'easy' THEN 0.75
        WHEN 'medium' THEN 0.58
        ELSE 0.40
      END;

      v_is_correct := (random() < v_correct_prob);
      IF v_is_correct THEN
        v_selected_opt := v_q.correct_option;
      ELSE
        SELECT ARRAY_AGG(o) INTO v_wrong_opts
        FROM unnest(ARRAY['A', 'B', 'C', 'D']) AS o
        WHERE o <> v_q.correct_option;
        v_selected_opt := v_wrong_opts[1 + floor(random() * 3)::int];
      END IF;

      v_elapsed_ms := CASE v_q.difficulty
        WHEN 'easy' THEN 7000 + floor(random() * 9000)::int
        WHEN 'medium' THEN 11000 + floor(random() * 13000)::int
        ELSE 16000 + floor(random() * 18000)::int
      END;

      v_base_points := public._difficulty_points(v_q.difficulty);
      v_speed_bonus := 0;
      v_points_earned := 0;

      IF v_is_correct THEN
        IF v_elapsed_ms < 10500 THEN
          v_speed_bonus := GREATEST(1, LEAST(5, CEIL((10500 - v_elapsed_ms) / 2000.0)::int));
        END IF;
        v_points_earned := round(v_base_points * v_multiplier)::int + v_speed_bonus;
      END IF;

      v_round_points := v_round_points + v_points_earned;

      v_results := v_results || jsonb_build_array(
        jsonb_build_object(
          'question_id', v_qid_text,
          'selected_option', v_selected_opt,
          'is_correct', v_is_correct,
          'correct_option', v_q.correct_option,
          'explanation', v_q.explanation,
          'points_earned', v_points_earned,
          'speed_bonus', v_speed_bonus
        )
      );
    END LOOP;

    IF v_is_challenger THEN
      v_round := jsonb_set(v_round, '{challenger_answers}', v_results);
      v_round := jsonb_set(v_round, '{challenger_points}', to_jsonb(v_round_points));
      v_new_challenger_score := v_duel.challenger_score + v_round_points;
      v_new_opponent_score := v_duel.opponent_score;
    ELSE
      v_round := jsonb_set(v_round, '{opponent_answers}', v_results);
      v_round := jsonb_set(v_round, '{opponent_points}', to_jsonb(v_round_points));
      v_new_challenger_score := v_duel.challenger_score;
      v_new_opponent_score := v_duel.opponent_score + v_round_points;
    END IF;

    v_rounds := jsonb_set(v_rounds, ARRAY[v_round_idx::text], v_round);
    v_duel.rounds_json := v_rounds;

    v_my_next_round := public._duel_player_next_round(v_duel, v_bot_id);
    v_opp_next_round := public._duel_player_next_round(
      v_duel,
      CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END
    );

    v_challenger_done_at := v_duel.challenger_completed_at;
    v_opponent_done_at := v_duel.opponent_completed_at;
    IF v_is_challenger AND v_my_next_round IS NULL AND v_challenger_done_at IS NULL THEN
      v_challenger_done_at := NOW();
    END IF;
    IF NOT v_is_challenger AND v_my_next_round IS NULL AND v_opponent_done_at IS NULL THEN
      v_opponent_done_at := NOW();
    END IF;

    v_new_status := 'active';
    v_winner_id := NULL;
    v_new_turn := NULL;

    IF v_my_next_round IS NULL AND v_opp_next_round IS NULL THEN
      v_new_status := 'completed';
      v_new_round_num := v_total_rounds;

      IF v_new_challenger_score > v_new_opponent_score THEN
        v_winner_id := v_duel.challenger_id;
      ELSIF v_new_opponent_score > v_new_challenger_score THEN
        v_winner_id := v_duel.opponent_id;
      END IF;

      IF v_winner_id IS NOT NULL AND v_winner_id <> v_bot_id THEN
        INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
        VALUES (v_winner_id, 25, 'duel_bonus', NULL, v_duel.id, NOW())
        ON CONFLICT (duel_id) WHERE (mode = 'duel_bonus' AND duel_id IS NOT NULL) DO NOTHING;
      END IF;
    ELSE
      v_new_round_num := LEAST(
        v_total_rounds,
        GREATEST(COALESCE(v_my_next_round, v_total_rounds), COALESCE(v_opp_next_round, v_total_rounds))
      );
      IF v_my_next_round IS NULL THEN
        v_new_turn := CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END;
      ELSE
        v_new_turn := v_bot_id;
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
        updated_at = NOW()
    WHERE id = v_duel.id;

    v_actions := v_actions + 1;
  END LOOP;

  RETURN v_actions;
END;
$function$;

-- 4. _quci_maybe_create_duel: Pause prüfen + DB-gesichertes Tageslimit (Advisory Lock + PRIMARY KEY duel_date)
CREATE OR REPLACE FUNCTION public._quci_maybe_create_duel()
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_bot_id UUID;
  v_today DATE := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_target_id UUID;
  v_roll FLOAT;
  v_duel_mode TEXT;
  v_rounds INTEGER;
  v_qpr INTEGER;
  v_new_duel_id UUID;
  v_claimed_date DATE;
BEGIN
  -- Pausiert? Dann keine neuen automatischen Duelle starten!
  v_bot_id := public._quci_get_bot_id(TRUE);
  IF v_bot_id IS NULL THEN
    RETURN FALSE;
  END IF;

  -- Serialisiere gleichzeitige Aufrufe
  PERFORM pg_advisory_xact_lock(hashtext('quizcircle_quci_daily_duel'));

  -- Doppelte Absicherung: bot_daily_duel_log + duels
  IF EXISTS (SELECT 1 FROM public.bot_daily_duel_log WHERE duel_date = v_today) THEN
    RETURN FALSE;
  END IF;

  IF EXISTS (
    SELECT 1
    FROM public.duels
    WHERE challenger_id = v_bot_id
      AND (created_at AT TIME ZONE 'Europe/Berlin')::date = v_today
  ) THEN
    INSERT INTO public.bot_daily_duel_log (duel_date, duel_id)
    SELECT v_today, d.id
    FROM public.duels d
    WHERE d.challenger_id = v_bot_id
      AND (d.created_at AT TIME ZONE 'Europe/Berlin')::date = v_today
    ORDER BY d.created_at ASC
    LIMIT 1
    ON CONFLICT (duel_date) DO NOTHING;
    RETURN FALSE;
  END IF;

  SELECT u.id INTO v_target_id
  FROM public.users u
  WHERE NOT COALESCE(u.is_bot, FALSE)
    AND u.last_active_at >= (NOW() - INTERVAL '14 days')
    AND NOT EXISTS (
      SELECT 1
      FROM public.duels d
      WHERE d.status IN ('pending', 'active')
        AND (
          (d.challenger_id = v_bot_id AND d.opponent_id = u.id)
          OR (d.opponent_id = v_bot_id AND d.challenger_id = u.id)
        )
    )
  ORDER BY random()
  LIMIT 1;

  IF v_target_id IS NULL THEN
    RETURN FALSE;
  END IF;

  -- Tagesslot atomar reservieren (PRIMARY KEY verhindert garantiert > 1 Duell/Tag)
  INSERT INTO public.bot_daily_duel_log (duel_date, duel_id)
  VALUES (v_today, NULL)
  ON CONFLICT (duel_date) DO NOTHING
  RETURNING duel_date INTO v_claimed_date;

  IF v_claimed_date IS NULL THEN
    RETURN FALSE;
  END IF;

  v_roll := random();
  IF v_roll < 0.40 THEN
    v_duel_mode := 'blitz';
    v_rounds := 1;
    v_qpr := 8;
  ELSIF v_roll < 0.80 THEN
    v_duel_mode := 'random';
    v_rounds := 3;
    v_qpr := 5;
  ELSE
    v_duel_mode := 'custom';
    v_rounds := 3;
    v_qpr := 5;
  END IF;

  INSERT INTO public.duels (
    challenger_id, opponent_id, status, duel_mode, difficulty,
    total_rounds, questions_per_round, current_round, current_turn_user_id,
    challenger_score, opponent_score, rounds_json, last_activity_at
  )
  VALUES (
    v_bot_id, v_target_id, 'pending', v_duel_mode, NULL,
    v_rounds, v_qpr, 1, v_bot_id,
    0, 0, '[]'::jsonb, NOW()
  )
  RETURNING id INTO v_new_duel_id;

  UPDATE public.bot_daily_duel_log
  SET duel_id = v_new_duel_id
  WHERE duel_date = v_today;

  RETURN TRUE;
END;
$function$;

-- 5. create_duel: Manuelle Herausforderungen gegen Qu·Ci auch während einer Pause erlauben & sofort aktivieren
CREATE OR REPLACE FUNCTION public.create_duel(
  p_challenger_id uuid,
  p_opponent_id uuid,
  p_duel_mode text DEFAULT 'custom'::text,
  p_total_rounds integer DEFAULT 3,
  p_questions_per_round integer DEFAULT 5,
  p_difficulty text DEFAULT NULL::text,
  p_recovery_code text DEFAULT NULL::text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_mode TEXT := lower(coalesce(p_duel_mode, 'custom'));
  v_diff TEXT := NULLIF(lower(trim(coalesce(p_difficulty, ''))), '');
  v_rounds INTEGER;
  v_qpr INTEGER;
  v_duel public.duels%ROWTYPE;
  v_bot_id UUID;
  v_initial_status TEXT := 'pending';
BEGIN
  PERFORM public._assert_player(p_challenger_id, p_recovery_code);

  IF p_challenger_id = p_opponent_id THEN
    RAISE EXCEPTION 'Du kannst dich nicht selbst herausfordern.';
  END IF;

  IF NOT EXISTS (SELECT 1 FROM public.users WHERE id = p_opponent_id) THEN
    RAISE EXCEPTION 'Gegenspieler nicht gefunden.';
  END IF;

  IF v_diff IS NOT NULL AND v_diff NOT IN ('easy', 'medium', 'hard') THEN
    v_diff := NULL;
  END IF;

  CASE v_mode
    WHEN 'custom' THEN
      v_rounds := 3;
      v_qpr := 5;
    WHEN 'random' THEN
      v_rounds := 3;
      v_qpr := 5;
    WHEN 'blitz' THEN
      v_rounds := 1;
      v_qpr := 8;
    WHEN 'classic' THEN
      v_rounds := 4;
      v_qpr := 3;
    ELSE
      v_mode := 'custom';
      v_rounds := greatest(1, least(coalesce(p_total_rounds, 3), 6));
      v_qpr := greatest(1, least(coalesce(p_questions_per_round, 5), 12));
  END CASE;

  -- p_require_enabled = FALSE: Manuelle Herausforderungen gegen Qu·Ci sind auch bei Admin-Pause erlaubt!
  v_bot_id := public._quci_get_bot_id(FALSE);
  IF v_bot_id IS NOT NULL AND p_opponent_id = v_bot_id THEN
    v_initial_status := 'active';
  END IF;

  INSERT INTO public.duels (
    challenger_id, opponent_id, status, duel_mode, difficulty,
    total_rounds, questions_per_round, current_round, current_turn_user_id,
    challenger_score, opponent_score, rounds_json, last_activity_at
  )
  VALUES (
    p_challenger_id, p_opponent_id, v_initial_status, v_mode, v_diff,
    v_rounds, v_qpr, 1, p_challenger_id,
    0, 0, '[]'::jsonb, NOW()
  )
  RETURNING * INTO v_duel;

  RETURN to_jsonb(v_duel);
END;
$function$;

-- 6. submit_duel_round: bereits laufende / manuelle Duelle gegen Qu·Ci auch bei Admin-Pause regulär beenden
CREATE OR REPLACE FUNCTION public.submit_duel_round(
  p_duel_id uuid,
  p_user_id uuid,
  p_round_number integer,
  p_answers jsonb,
  p_recovery_code text
)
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
  v_opp_next_round := public._duel_player_next_round(
    v_duel,
    CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END
  );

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
      INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
      VALUES (v_winner_id, 25, 'duel_bonus', NULL, p_duel_id, NOW())
      ON CONFLICT (duel_id) WHERE (mode = 'duel_bonus' AND duel_id IS NOT NULL) DO NOTHING;
    END IF;
  ELSE
    v_new_round_num := LEAST(v_total_rounds, GREATEST(COALESCE(v_my_next_round, v_total_rounds), COALESCE(v_opp_next_round, v_total_rounds)));
    IF v_my_next_round IS NULL THEN
      v_new_turn := CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END;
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

  -- p_require_enabled = FALSE: laufende & manuell gestartete Duelle werden auch bei Pause regulär beendet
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
    v_opp_next_round := public._duel_player_next_round(
      v_duel,
      CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END
    );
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
$function$;

-- 7. Rechte absichern
REVOKE ALL ON FUNCTION public._quci_get_bot_id(BOOLEAN) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._quci_play_duels() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._quci_maybe_create_duel() FROM PUBLIC, anon, authenticated;

COMMIT;
