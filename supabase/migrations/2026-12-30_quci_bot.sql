-- Gruppen-Bot "Qu·Ci":
-- - Schickt gelegentlich lockere, freundliche Herzen (max. 1 Herz pro Woche pro Spieler)
-- - Fordert gelegentlich aktive Spieler zum Duell heraus (max. 1 Duell pro Tag insgesamt, kein Spam bei offenem Duell)
-- - Nimmt Herausforderungen an und spielt Runden locker-ausgewogen (leicht ~75%, mittel ~58%, schwer ~40%)
-- - Fair: Ausgeschlossen von Rangliste, Tagessieg und Zeitjokern (is_bot = TRUE)
-- - Pausierbar über app_settings: key = 'bot_enabled', value = 'false'

BEGIN;

CREATE EXTENSION IF NOT EXISTS pg_cron;

-- 1. Bot-Flag auf public.users
ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS is_bot BOOLEAN NOT NULL DEFAULT FALSE;

-- 2. Spielerprofil "Qu·Ci" anlegen (Login unmöglich durch zufälligen Hash)
INSERT INTO public.users (name, email, email_opt_in, is_bot, recovery_code_hash, last_active_at)
SELECT
  'Qu·Ci',
  NULL,
  FALSE,
  TRUE,
  encode(extensions.digest(gen_random_uuid()::text || ':' || clock_timestamp()::text, 'sha256'), 'hex'),
  NOW()
WHERE NOT EXISTS (
  SELECT 1 FROM public.users WHERE name = 'Qu·Ci'
);

UPDATE public.users
SET is_bot = TRUE,
    last_active_at = NOW()
WHERE name = 'Qu·Ci';

-- 3. Globaler Ein-/Ausschalter für Qu·Ci
INSERT INTO public.app_settings (key, value)
VALUES ('bot_enabled', 'true')
ON CONFLICT (key) DO NOTHING;

-- 4. Rangliste: Bots ausschließen
CREATE OR REPLACE FUNCTION public.get_leaderboard(p_period text, p_all_seasons boolean DEFAULT false)
 RETURNS TABLE(rank bigint, user_id uuid, player_name text, total_points bigint, answered_count bigint, correct_count bigint, accuracy numeric, hearts_count bigint)
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_now_local TIMESTAMP;
  v_start_utc TIMESTAMPTZ := NULL;
  v_season_raw TEXT;
  v_season_start TIMESTAMPTZ := NULL;
BEGIN
  v_now_local := NOW() AT TIME ZONE 'Europe/Berlin';

  CASE lower(coalesce(p_period, 'all_time'))
    WHEN 'daily' THEN
      v_start_utc := date_trunc('day', v_now_local) AT TIME ZONE 'Europe/Berlin';
    WHEN 'weekly' THEN
      v_start_utc := date_trunc('week', v_now_local) AT TIME ZONE 'Europe/Berlin';
    WHEN 'monthly' THEN
      v_start_utc := date_trunc('month', v_now_local) AT TIME ZONE 'Europe/Berlin';
    WHEN 'yearly' THEN
      v_start_utc := date_trunc('year', v_now_local) AT TIME ZONE 'Europe/Berlin';
    ELSE
      v_start_utc := NULL;
  END CASE;

  IF NOT coalesce(p_all_seasons, FALSE) THEN
    SELECT NULLIF(trim(value), '') INTO v_season_raw
    FROM public.app_settings
    WHERE key = 'season_started_at';

    IF v_season_raw IS NOT NULL THEN
      v_season_start := v_season_raw::timestamptz;
      IF v_start_utc IS NULL OR v_season_start > v_start_utc THEN
        v_start_utc := v_season_start;
      END IF;
    END IF;
  END IF;

  RETURN QUERY
  WITH score_agg AS (
    SELECT
      se.user_id,
      COALESCE(SUM(se.points), 0)::BIGINT AS total_points,
      COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed', 'mixed_8'))::BIGINT AS played_questions
    FROM public.score_events se
    WHERE v_start_utc IS NULL OR se.earned_at >= v_start_utc
    GROUP BY se.user_id
  ),
  history_agg AS (
    SELECT
      h.user_id,
      COUNT(*)::BIGINT AS answered_count,
      COUNT(*) FILTER (WHERE h.is_correct)::BIGINT AS correct_count
    FROM public.user_question_history h
    WHERE v_start_utc IS NULL OR h.answered_at >= v_start_utc
    GROUP BY h.user_id
  ),
  hearts_agg AS (
    SELECT
      ph.recipient_id AS user_id,
      COUNT(*)::BIGINT AS hearts_count
    FROM public.player_hearts ph
    GROUP BY ph.recipient_id
  ),
  combined AS (
    SELECT
      u.id AS user_id,
      u.name AS player_name,
      COALESCE(sa.total_points, 0)::BIGINT AS total_points,
      COALESCE(GREATEST(ha.answered_count, sa.played_questions), 0)::BIGINT AS answered_count,
      COALESCE(ha.correct_count, 0)::BIGINT AS correct_count,
      COALESCE(ht.hearts_count, 0)::BIGINT AS hearts_count
    FROM public.users u
    LEFT JOIN score_agg sa ON sa.user_id = u.id
    LEFT JOIN history_agg ha ON ha.user_id = u.id
    LEFT JOIN hearts_agg ht ON ht.user_id = u.id
    WHERE NOT COALESCE(u.is_bot, FALSE)
      AND (COALESCE(sa.total_points, 0) > 0 OR COALESCE(ha.answered_count, 0) > 0)
  )
  SELECT
    ROW_NUMBER() OVER (ORDER BY c.total_points DESC, c.correct_count DESC, lower(c.player_name) ASC) AS rank,
    c.user_id,
    c.player_name,
    c.total_points,
    c.answered_count,
    c.correct_count,
    CASE
      WHEN c.answered_count > 0 THEN ROUND((c.correct_count::NUMERIC / c.answered_count::NUMERIC) * 100, 1)
      ELSE 0.0
    END AS accuracy,
    c.hearts_count
  FROM combined c
  ORDER BY rank ASC;
END;
$function$;

-- 5. Tagessieg/Zeitjoker-Abrechnung: Bots ausschließen
CREATE OR REPLACE FUNCTION public._settle_daily_jokers()
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_today DATE := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_day RECORD;
  v_max_points BIGINT;
  v_winner_count INTEGER;
  v_settled_total INTEGER := 0;
BEGIN
  PERFORM pg_advisory_xact_lock(hashtext('quizcircle_settle_daily_jokers'));

  FOR v_day IN
    SELECT DISTINCT (se.earned_at AT TIME ZONE 'Europe/Berlin')::date AS score_date
    FROM public.score_events se
    INNER JOIN public.users u ON u.id = se.user_id
    WHERE NOT COALESCE(u.is_bot, FALSE)
      AND (se.earned_at AT TIME ZONE 'Europe/Berlin')::date < v_today
      AND NOT EXISTS (
        SELECT 1
        FROM public.daily_joker_settlements djs
        WHERE djs.settled_date = (se.earned_at AT TIME ZONE 'Europe/Berlin')::date
      )
    ORDER BY score_date ASC
  LOOP
    SELECT COALESCE(MAX(day_totals.total_points), 0)
    INTO v_max_points
    FROM (
      SELECT se.user_id, SUM(se.points)::bigint AS total_points
      FROM public.score_events se
      INNER JOIN public.users u ON u.id = se.user_id
      WHERE NOT COALESCE(u.is_bot, FALSE)
        AND (se.earned_at AT TIME ZONE 'Europe/Berlin')::date = v_day.score_date
      GROUP BY se.user_id
      HAVING SUM(se.points) > 0
    ) AS day_totals;

    IF v_max_points <= 0 THEN
      INSERT INTO public.daily_joker_settlements (settled_date, max_points, winner_count)
      VALUES (v_day.score_date, 0, 0)
      ON CONFLICT (settled_date) DO NOTHING;
      CONTINUE;
    END IF;

    INSERT INTO public.daily_joker_settlements (settled_date, max_points, winner_count)
    VALUES (v_day.score_date, v_max_points, 0)
    ON CONFLICT (settled_date) DO NOTHING;

    WITH winners AS (
      SELECT se.user_id, SUM(se.points)::bigint AS total_points
      FROM public.score_events se
      INNER JOIN public.users u ON u.id = se.user_id
      WHERE NOT COALESCE(u.is_bot, FALSE)
        AND (se.earned_at AT TIME ZONE 'Europe/Berlin')::date = v_day.score_date
      GROUP BY se.user_id
      HAVING SUM(se.points) = v_max_points
    ),
    inserted_awards AS (
      INSERT INTO public.daily_joker_awards (award_date, user_id, points)
      SELECT v_day.score_date, w.user_id, w.total_points
      FROM winners w
      ON CONFLICT (award_date, user_id) DO NOTHING
      RETURNING user_id
    ),
    updated_users AS (
      UPDATE public.users u
      SET time_jokers = LEAST(10, COALESCE(u.time_jokers, 0) + 1)
      FROM inserted_awards ia
      WHERE u.id = ia.user_id
      RETURNING u.id
    )
    SELECT COUNT(*)::int INTO v_winner_count FROM inserted_awards;

    UPDATE public.daily_joker_settlements
    SET winner_count = COALESCE(v_winner_count, 0)
    WHERE settled_date = v_day.score_date;

    v_settled_total := v_settled_total + 1;
  END LOOP;

  RETURN v_settled_total;
END;
$function$;

-- 6. Hilfsfunktion: Bot-Status & Bot-ID abrufen
CREATE OR REPLACE FUNCTION public._quci_get_bot_id()
RETURNS UUID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_enabled TEXT;
  v_bot_id UUID;
BEGIN
  SELECT lower(trim(value)) INTO v_enabled
  FROM public.app_settings
  WHERE key = 'bot_enabled';

  IF coalesce(v_enabled, 'true') IN ('false', '0', 'off', 'no') THEN
    RETURN NULL;
  END IF;

  SELECT id INTO v_bot_id
  FROM public.users
  WHERE name = 'Qu·Ci' AND COALESCE(is_bot, FALSE) = TRUE
  LIMIT 1;

  RETURN v_bot_id;
END;
$function$;

-- 7. Duelle von Qu·Ci annehmen & locker-ausgewogen weiterspielen (1 Runde pro Tick)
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
  v_bot_id := public._quci_get_bot_id();
  IF v_bot_id IS NULL THEN
    RETURN 0;
  END IF;

  -- Bot-Aktivität aktualisieren
  UPDATE public.users SET last_active_at = NOW() WHERE id = v_bot_id;

  -- A) Offene Herausforderungen an Qu·Ci automatisch annehmen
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

  -- B) In aktiven Duellen jeweils höchstens 1 Runde pro Durchlauf spielen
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

    -- Falls die Runde noch nicht existiert, erstelle sie nur, wenn Qu·Ci an der Reihe ist
    -- oder der menschliche Gegner seine vorherige Runde schon gestartet hat
    IF v_round_idx < 0 THEN
      IF v_duel.duel_mode = 'random' THEN
        v_mode := 'mixed';
        v_topic_id := NULL;
        v_selected_topic_ids := v_standard_ids;
        v_topic_name := 'Rundreise (Standard)';
      ELSE
        -- Zufälliges aktives Thema für custom / blitz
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

      -- Locker-ausgewogene Stärke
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

      -- Realistische Antwortzeit (ms)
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

      -- +25 Sieger-Bonus nur für menschliche Spieler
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

-- 8. Qu·Ci fordert max. 1x pro Tag einen aktiven Spieler zum Duell heraus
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
BEGIN
  v_bot_id := public._quci_get_bot_id();
  IF v_bot_id IS NULL THEN
    RETURN FALSE;
  END IF;

  -- Max. 1 von Qu·Ci gestartetes Duell pro Tag (Europe/Berlin)
  IF EXISTS (
    SELECT 1
    FROM public.duels
    WHERE challenger_id = v_bot_id
      AND (created_at AT TIME ZONE 'Europe/Berlin')::date = v_today
  ) THEN
    RETURN FALSE;
  END IF;

  -- Aktiven Spieler ohne offenes Duell mit Qu·Ci wählen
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
  );

  RETURN TRUE;
END;
$function$;

-- 9. Qu·Ci verschickt lockere, freundliche Herzen (max. 1 Herz pro Woche pro Spieler)
CREATE OR REPLACE FUNCTION public._quci_maybe_send_heart()
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_bot_id UUID;
  v_target_id UUID;
  v_messages TEXT[] := ARRAY[
    'Kleiner Gruß zwischendurch – viel Spaß beim nächsten Quiz!',
    'Lust auf eine lockere Runde? Hier kommt ein kleines Herz rüber.',
    'Schön, dass du dabei bist! Viel Glück bei den nächsten Fragen.',
    'Kurze Quiz-Pause gefällig? Alles Gute für deine nächste Runde!',
    'Ein kleines Dankeschön für gute Laune in der Runde – viel Spaß!',
    'Wünsche dir einen entspannten Tag und ein paar gute Fragen!',
    'Hier kommt ein kleines Glücksherz für dein nächstes Duell.',
    'Auf eine faire und spaßige Quiz-Runde! Liebe Grüße von Qu·Ci.'
  ];
  v_msg TEXT;
BEGIN
  v_bot_id := public._quci_get_bot_id();
  IF v_bot_id IS NULL THEN
    RETURN FALSE;
  END IF;

  SELECT u.id INTO v_target_id
  FROM public.users u
  WHERE NOT COALESCE(u.is_bot, FALSE)
    AND u.last_active_at >= (NOW() - INTERVAL '14 days')
    AND NOT EXISTS (
      SELECT 1
      FROM public.player_hearts ph
      WHERE ph.sender_id = v_bot_id
        AND ph.recipient_id = u.id
        AND ph.created_at >= (NOW() - INTERVAL '7 days')
    )
  ORDER BY random()
  LIMIT 1;

  IF v_target_id IS NULL THEN
    RETURN FALSE;
  END IF;

  v_msg := v_messages[1 + floor(random() * array_length(v_messages, 1))::int];

  INSERT INTO public.player_hearts (sender_id, sender_name, recipient_id, message, duel_id, is_read)
  VALUES (v_bot_id, 'Qu·Ci', v_target_id, v_msg, NULL, FALSE);

  RETURN TRUE;
END;
$function$;

-- 10. Rechte absichern (nur intern / pg_cron)
REVOKE ALL ON FUNCTION public._quci_get_bot_id() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._quci_play_duels() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._quci_maybe_create_duel() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._quci_maybe_send_heart() FROM PUBLIC, anon, authenticated;

-- 11. Cron-Jobs registrieren (idempotent)
SELECT cron.unschedule(jobname)
FROM cron.job
WHERE jobname IN ('quci_play_duels', 'quci_daily_activity');

SELECT cron.schedule(
  'quci_play_duels',
  '*/10 * * * *',
  $$SELECT public._quci_play_duels();$$
);

SELECT cron.schedule(
  'quci_daily_activity',
  '0 15 * * *',
  $$SELECT public._quci_maybe_create_duel(); SELECT public._quci_maybe_send_heart();$$
);

COMMIT;
