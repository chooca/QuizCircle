-- Sicherheits-Härtung v2:
-- 1. Server-seitiges Rate Limiting & Lockout (Admin-Login, Gruppen-Code, Recovery-Code)
-- 2. Schutz gegen Mehrfachbuchungen von Punkten (privates _submit_answer_internal, Duel-Bonus Unique-Index, Row-Lock)
-- 3. Strenge Validierung von Duell-Antworten (Fragen-Zugehörigkeit, keine Duplikate pro Runde, Längenlimit)
-- 4. Eingabe- & Grenzwert-Prüfungen (E-Mail-Länge, Opponent-/Duel-Existenz, Allowlists)
-- 5. Minimale RPC-Berechtigungen (alle internen Helfer von PUBLIC/anon/authenticated entzogen)

BEGIN;

-- ---------------------------------------------------------------------------
-- 1. Privates Rate-Limiting (RLS aktiv, 0 Policies -> nur SECURITY DEFINER)
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.rate_limits (
  bucket TEXT PRIMARY KEY,
  failed_attempts INTEGER NOT NULL DEFAULT 0,
  window_started_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  locked_until TIMESTAMPTZ,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

ALTER TABLE public.rate_limits ENABLE ROW LEVEL SECURITY;

CREATE OR REPLACE FUNCTION public._check_rate_limit(p_bucket TEXT)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_locked_until TIMESTAMPTZ;
  v_wait_min INTEGER;
BEGIN
  SELECT locked_until INTO v_locked_until
  FROM public.rate_limits
  WHERE bucket = p_bucket;

  IF v_locked_until IS NOT NULL AND v_locked_until > NOW() THEN
    v_wait_min := GREATEST(1, CEIL(EXTRACT(EPOCH FROM (v_locked_until - NOW())) / 60.0)::int);
    RAISE EXCEPTION 'Zu viele Fehlversuche. Bitte warte % Minute(n) und versuche es erneut.', v_wait_min
      USING ERRCODE = '28000';
  END IF;
END;
$$;

CREATE OR REPLACE FUNCTION public._record_rate_limit_failure(
  p_bucket TEXT,
  p_max_attempts INTEGER DEFAULT 5,
  p_window INTERVAL DEFAULT INTERVAL '15 minutes',
  p_lock INTERVAL DEFAULT INTERVAL '15 minutes'
)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_row public.rate_limits%ROWTYPE;
  v_attempts INTEGER;
  v_window_start TIMESTAMPTZ;
BEGIN
  SELECT * INTO v_row
  FROM public.rate_limits
  WHERE bucket = p_bucket
  FOR UPDATE;

  IF v_row.bucket IS NULL OR v_row.window_started_at < (NOW() - p_window) THEN
    v_attempts := 1;
    v_window_start := NOW();
  ELSE
    v_attempts := v_row.failed_attempts + 1;
    v_window_start := v_row.window_started_at;
  END IF;

  INSERT INTO public.rate_limits (bucket, failed_attempts, window_started_at, locked_until, updated_at)
  VALUES (
    p_bucket,
    v_attempts,
    v_window_start,
    CASE WHEN v_attempts >= p_max_attempts THEN NOW() + p_lock ELSE NULL END,
    NOW()
  )
  ON CONFLICT (bucket) DO UPDATE
  SET failed_attempts = EXCLUDED.failed_attempts,
      window_started_at = EXCLUDED.window_started_at,
      locked_until = EXCLUDED.locked_until,
      updated_at = NOW();
END;
$$;

CREATE OR REPLACE FUNCTION public._clear_rate_limit(p_bucket TEXT)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
BEGIN
  DELETE FROM public.rate_limits WHERE bucket = p_bucket;
END;
$$;

-- Admin-Passwortprüfung mit Rate Limiting (max. 5 Fehlversuche / 15 Min -> 15 Min Sperre)
CREATE OR REPLACE FUNCTION public.verify_admin_password(p_password TEXT)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_hash TEXT;
  v_ok BOOLEAN := FALSE;
BEGIN
  PERFORM public._check_rate_limit('admin_auth');

  IF p_password IS NULL OR length(trim(p_password)) = 0 OR length(p_password) > 256 THEN
    PERFORM public._record_rate_limit_failure('admin_auth', 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN FALSE;
  END IF;

  SELECT value INTO v_hash
  FROM public.app_settings
  WHERE key = 'admin_password_hash';

  v_ok := (v_hash IS NOT NULL AND crypt(p_password, v_hash) = v_hash);

  IF v_ok THEN
    PERFORM public._clear_rate_limit('admin_auth');
  ELSE
    PERFORM public._record_rate_limit_failure('admin_auth', 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
  END IF;

  RETURN v_ok;
END;
$$;

CREATE OR REPLACE FUNCTION public._assert_admin(p_admin_password TEXT)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_hash TEXT;
BEGIN
  PERFORM public._check_rate_limit('admin_auth');

  IF p_admin_password IS NULL OR length(trim(p_admin_password)) = 0 OR length(p_admin_password) > 256 THEN
    RAISE EXCEPTION 'Admin-Passwort fehlt oder ist ungültig.' USING ERRCODE = '28000';
  END IF;

  SELECT value INTO v_hash
  FROM public.app_settings
  WHERE key = 'admin_password_hash';

  IF v_hash IS NULL OR crypt(p_admin_password, v_hash) <> v_hash THEN
    RAISE EXCEPTION 'Ungültiges Admin-Passwort.' USING ERRCODE = '28000';
  END IF;

  PERFORM public._clear_rate_limit('admin_auth');
END;
$$;

-- Gruppen-Code-Prüfung mit Rate Limiting (max. 10 Fehlversuche / 15 Min -> 15 Min Sperre)
CREATE OR REPLACE FUNCTION public.verify_group_code(p_code TEXT)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_stored TEXT;
  v_ok BOOLEAN := FALSE;
BEGIN
  PERFORM public._check_rate_limit('group_code');

  IF p_code IS NULL OR length(trim(p_code)) = 0 OR length(p_code) > 64 THEN
    PERFORM public._record_rate_limit_failure('group_code', 10, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN FALSE;
  END IF;

  SELECT value INTO v_stored
  FROM public.app_settings
  WHERE key = 'group_access_code';

  v_ok := (v_stored IS NOT NULL AND upper(trim(p_code)) = upper(trim(v_stored)));

  IF v_ok THEN
    PERFORM public._clear_rate_limit('group_code');
  ELSE
    PERFORM public._record_rate_limit_failure('group_code', 10, INTERVAL '15 minutes', INTERVAL '15 minutes');
  END IF;

  RETURN v_ok;
END;
$$;

CREATE OR REPLACE FUNCTION public.recover_player(p_recovery_code TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_norm TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  PERFORM public._check_rate_limit('recover_player');

  IF length(coalesce(p_recovery_code, '')) > 64 THEN
    RAISE EXCEPTION 'Bitte gib einen gültigen 8-stelligen Wiederherstellungscode ein (z. B. ABCD-EF23).';
  END IF;

  v_norm := upper(regexp_replace(coalesce(p_recovery_code, ''), '[^A-Za-z0-9]', '', 'g'));
  IF length(v_norm) <> 8 THEN
    RAISE EXCEPTION 'Bitte gib einen gültigen 8-stelligen Wiederherstellungscode ein (z. B. ABCD-EF23).';
  END IF;

  UPDATE public.users
  SET last_active_at = NOW()
  WHERE upper(replace(recovery_code, '-', '')) = v_norm
  RETURNING * INTO v_user;

  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Kein Spielerprofil mit diesem Wiederherstellungscode gefunden.';
  END IF;

  PERFORM public._clear_rate_limit('recover_player');

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_user.recovery_code,
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$$;

-- ---------------------------------------------------------------------------
-- 2. Schutz gegen Mehrfachbuchungen von Punkten
-- ---------------------------------------------------------------------------
CREATE UNIQUE INDEX IF NOT EXISTS uq_score_events_duel_bonus
  ON public.score_events (duel_id)
  WHERE mode = 'duel_bonus' AND duel_id IS NOT NULL;

CREATE OR REPLACE FUNCTION public._submit_answer_internal(
  p_user_id UUID,
  p_question_id UUID,
  p_selected_option TEXT,
  p_elapsed_ms INTEGER,
  p_mode TEXT,
  p_topic_id UUID DEFAULT NULL::uuid,
  p_duel_id UUID DEFAULT NULL::uuid,
  p_recovery_code TEXT DEFAULT NULL::text,
  p_mixed_difficulty BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_user public.users%ROWTYPE;
  v_q public.questions%ROWTYPE;
  v_already_answered BOOLEAN := FALSE;
  v_is_correct BOOLEAN;
  v_base_points INTEGER;
  v_multiplier NUMERIC;
  v_speed_bonus INTEGER := 0;
  v_points_earned INTEGER := 0;
  v_streak_eligible BOOLEAN := FALSE;
  v_streak_current INTEGER := 0;
  v_streak_points INTEGER := 0;
  v_streak_best INTEGER := 0;
  v_streak_count INTEGER := 0;
  v_streak_bonus INTEGER := 0;
  v_streak_triggered BOOLEAN := FALSE;
  v_streak_progress INTEGER := 0;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
  v_elapsed INTEGER := greatest(0, least(coalesce(p_elapsed_ms, 45000), 45000));
  v_selected TEXT := upper(trim(coalesce(p_selected_option, '')));
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);

  -- Row-Lock auf den Spieler verhindert parallele Doppelbuchungen derselben Solo-Frage
  SELECT * INTO v_user FROM public.users WHERE id = p_user_id FOR UPDATE;

  IF v_selected NOT IN ('', 'A', 'B', 'C', 'D') THEN
    v_selected := '';
  END IF;

  SELECT * INTO v_q FROM public.questions WHERE id = p_question_id;
  IF v_q.id IS NULL THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  v_is_correct := (v_selected <> '') AND (v_selected = v_q.correct_option) AND (v_elapsed < 45000);
  v_base_points := public._difficulty_points(v_q.difficulty);
  v_multiplier := CASE
    WHEN v_safe_mode = 'mixed' THEN 1.5
    WHEN v_safe_mode = 'mixed_8' THEN 1.2
    ELSE 1.0
  END;

  IF p_duel_id IS NULL THEN
    SELECT EXISTS(
      SELECT 1 FROM public.user_question_history
      WHERE user_id = p_user_id AND question_id = p_question_id
    ) INTO v_already_answered;
  END IF;

  IF v_already_answered THEN
    RETURN jsonb_build_object(
      'is_correct', v_is_correct,
      'correct_option', v_q.correct_option,
      'explanation', v_q.explanation,
      'base_points', v_base_points,
      'multiplier', v_multiplier,
      'speed_bonus', 0,
      'points_earned', 0,
      'already_answered', TRUE,
      'streak_current', coalesce(v_user.mixed_streak_current, 0),
      'streak_progress', coalesce(v_user.mixed_streak_current, 0) % 5,
      'streak_bonus', 0,
      'streak_triggered', FALSE,
      'streak_best', coalesce(v_user.mixed_streak_best, 0),
      'streak_count', coalesce(v_user.mixed_streak_count, 0)
    );
  END IF;

  IF v_is_correct THEN
    IF v_elapsed < 5000 THEN
      v_speed_bonus := greatest(1, least(5, ceil((5000 - v_elapsed) / 1000.0)::int));
    END IF;
    v_points_earned := round(v_base_points * v_multiplier)::int + v_speed_bonus;
  END IF;

  INSERT INTO public.user_question_history (user_id, question_id, is_correct, answered_at)
  VALUES (p_user_id, p_question_id, v_is_correct, NOW())
  ON CONFLICT (user_id, question_id)
  DO UPDATE SET is_correct = EXCLUDED.is_correct, answered_at = NOW();

  INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
  VALUES (p_user_id, v_points_earned, v_safe_mode, coalesce(p_topic_id, v_q.topic_id), p_duel_id, NOW());

  -- Streak-Logik: Nur Solo + Mixed (Standardthemen) + gemischte Schwierigkeit
  v_streak_eligible := (v_safe_mode = 'mixed') AND (p_duel_id IS NULL) AND coalesce(p_mixed_difficulty, FALSE);
  v_streak_current := coalesce(v_user.mixed_streak_current, 0);
  v_streak_points := coalesce(v_user.mixed_streak_points, 0);
  v_streak_best := coalesce(v_user.mixed_streak_best, 0);
  v_streak_count := coalesce(v_user.mixed_streak_count, 0);

  IF v_streak_eligible THEN
    IF v_is_correct THEN
      v_streak_current := v_streak_current + 1;
      v_streak_points := v_streak_points + v_points_earned;
      IF v_streak_current > v_streak_best THEN
        v_streak_best := v_streak_current;
      END IF;

      IF (v_streak_current % 5) = 0 THEN
        v_streak_triggered := TRUE;
        v_streak_progress := 5;
        v_streak_bonus := greatest(1, round(v_streak_points * 0.25)::int);
        v_streak_count := v_streak_count + 1;
        v_streak_points := 0;

        INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
        VALUES (p_user_id, v_streak_bonus, 'streak_bonus', NULL, NULL, NOW());
      ELSE
        v_streak_progress := v_streak_current % 5;
      END IF;
    ELSE
      v_streak_current := 0;
      v_streak_points := 0;
      v_streak_progress := 0;
    END IF;

    UPDATE public.users
    SET mixed_streak_current = v_streak_current,
        mixed_streak_points = v_streak_points,
        mixed_streak_best = v_streak_best,
        mixed_streak_count = v_streak_count,
        last_active_at = NOW()
    WHERE id = p_user_id;
  ELSE
    v_streak_progress := v_streak_current % 5;
    UPDATE public.users SET last_active_at = NOW() WHERE id = p_user_id;
  END IF;

  RETURN jsonb_build_object(
    'is_correct', v_is_correct,
    'correct_option', v_q.correct_option,
    'explanation', v_q.explanation,
    'base_points', v_base_points,
    'multiplier', v_multiplier,
    'speed_bonus', v_speed_bonus,
    'points_earned', v_points_earned,
    'streak_current', v_streak_current,
    'streak_progress', v_streak_progress,
    'streak_bonus', v_streak_bonus,
    'streak_triggered', v_streak_triggered,
    'streak_best', v_streak_best,
    'streak_count', v_streak_count
  );
END;
$$;

-- Öffentliche submit_answer blockiert direkten p_duel_id-Missbrauch!
CREATE OR REPLACE FUNCTION public.submit_answer(
  p_user_id UUID,
  p_question_id UUID,
  p_selected_option TEXT,
  p_elapsed_ms INTEGER,
  p_mode TEXT,
  p_topic_id UUID DEFAULT NULL::uuid,
  p_duel_id UUID DEFAULT NULL::uuid,
  p_recovery_code TEXT DEFAULT NULL::text,
  p_mixed_difficulty BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
BEGIN
  IF p_duel_id IS NOT NULL THEN
    RAISE EXCEPTION 'Duell-Antworten dürfen nur über submit_duel_round eingereicht werden.';
  END IF;

  RETURN public._submit_answer_internal(
    p_user_id,
    p_question_id,
    p_selected_option,
    p_elapsed_ms,
    p_mode,
    p_topic_id,
    NULL,
    p_recovery_code,
    p_mixed_difficulty
  );
END;
$$;

-- submit_duel_round prüft Fragen-Zugehörigkeit, Duplikate und Längenlimits
CREATE OR REPLACE FUNCTION public.submit_duel_round(
  p_duel_id UUID,
  p_user_id UUID,
  p_round_number INTEGER,
  p_answers JSONB,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_total_rounds INTEGER;
  v_rounds JSONB;
  v_round_idx INTEGER := -1;
  v_round JSONB;
  v_round_qids TEXT[];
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

  IF jsonb_array_length(p_answers) > coalesce(array_length(v_round_qids, 1), 0) THEN
    RAISE EXCEPTION 'Zu viele Antworten für diese Duellrunde.';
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
        'selected_option', v_ans ->> 'selected_option',
        'is_correct', v_res -> 'is_correct',
        'correct_option', v_res -> 'correct_option',
        'explanation', v_res -> 'explanation',
        'points_earned', v_res -> 'points_earned',
        'speed_bonus', v_res -> 'speed_bonus'
      )
    );
  END LOOP;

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
$$;

-- ---------------------------------------------------------------------------
-- 3. Zusätzliche Eingabe- & Existenz-Prüfungen
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.register_player(
  p_group_code TEXT,
  p_name TEXT,
  p_email TEXT DEFAULT NULL::text,
  p_email_opt_in BOOLEAN DEFAULT FALSE,
  p_invited_by UUID DEFAULT NULL::uuid
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_clean_name TEXT;
  v_clean_email TEXT;
  v_code TEXT;
  v_inviter_id UUID := NULL;
  v_user public.users%ROWTYPE;
BEGIN
  IF NOT public.verify_group_code(p_group_code) THEN
    RAISE EXCEPTION 'Der eingegebene Gruppen-Zugangscode ist nicht gültig.';
  END IF;

  v_clean_name := trim(coalesce(p_name, ''));
  IF char_length(v_clean_name) < 2 OR char_length(v_clean_name) > 28 THEN
    RAISE EXCEPTION 'Der Spielername muss zwischen 2 und 28 Zeichen lang sein.';
  END IF;

  IF EXISTS (SELECT 1 FROM public.users WHERE lower(name) = lower(v_clean_name)) THEN
    RAISE EXCEPTION 'Dieser Spielername ist bereits vergeben. Bitte wähle einen anderen oder stelle dein Profil mit dem Wiederherstellungscode wieder her.';
  END IF;

  IF p_invited_by IS NOT NULL THEN
    SELECT id INTO v_inviter_id FROM public.users WHERE id = p_invited_by;
  END IF;

  v_clean_email := NULLIF(trim(coalesce(p_email, '')), '');
  IF v_clean_email IS NOT NULL THEN
    IF char_length(v_clean_email) > 254 OR v_clean_email !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$' THEN
      RAISE EXCEPTION 'Bitte gib eine gültige E-Mail-Adresse ein (max. 254 Zeichen).';
    END IF;
  END IF;

  v_code := public._generate_recovery_code();

  INSERT INTO public.users (name, email, email_opt_in, recovery_code, invited_by, last_active_at)
  VALUES (
    v_clean_name,
    v_clean_email,
    coalesce(p_email_opt_in, FALSE) AND v_clean_email IS NOT NULL,
    v_code,
    v_inviter_id,
    NOW()
  )
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_user.recovery_code,
    'invited_by', v_user.invited_by,
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.update_player_email(
  p_user_id UUID,
  p_recovery_code TEXT,
  p_email TEXT DEFAULT NULL::text,
  p_email_opt_in BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_clean_email TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  v_clean_email := NULLIF(trim(coalesce(p_email, '')), '');

  IF v_clean_email IS NOT NULL THEN
    IF char_length(v_clean_email) > 254 OR v_clean_email !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$' THEN
      RAISE EXCEPTION 'Bitte gib eine gültige E-Mail-Adresse ein (max. 254 Zeichen).';
    END IF;
  END IF;

  UPDATE public.users
  SET email = v_clean_email,
      email_opt_in = CASE WHEN v_clean_email IS NULL THEN FALSE ELSE coalesce(p_email_opt_in, FALSE) END,
      last_active_at = NOW()
  WHERE id = v_user.id
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_user.recovery_code,
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.create_duel(
  p_challenger_id UUID,
  p_opponent_id UUID,
  p_duel_mode TEXT DEFAULT 'custom'::text,
  p_total_rounds INTEGER DEFAULT 3,
  p_questions_per_round INTEGER DEFAULT 5,
  p_difficulty TEXT DEFAULT NULL::text,
  p_recovery_code TEXT DEFAULT NULL::text
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_mode TEXT := lower(coalesce(p_duel_mode, 'custom'));
  v_diff TEXT := NULLIF(lower(trim(coalesce(p_difficulty, ''))), '');
  v_rounds INTEGER;
  v_qpr INTEGER;
  v_duel public.duels%ROWTYPE;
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

  INSERT INTO public.duels (
    challenger_id, opponent_id, status, duel_mode, difficulty,
    total_rounds, questions_per_round, current_round, current_turn_user_id,
    challenger_score, opponent_score, rounds_json, last_activity_at
  )
  VALUES (
    p_challenger_id, p_opponent_id, 'pending', v_mode, v_diff,
    v_rounds, v_qpr, 1, p_challenger_id,
    0, 0, '[]'::jsonb, NOW()
  )
  RETURNING * INTO v_duel;

  RETURN to_jsonb(v_duel);
END;
$$;

CREATE OR REPLACE FUNCTION public.send_heart(
  p_sender_id UUID,
  p_recipient_id UUID,
  p_message TEXT DEFAULT NULL::text,
  p_duel_id UUID DEFAULT NULL::uuid,
  p_recovery_code TEXT DEFAULT NULL::text
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_sender public.users%ROWTYPE;
  v_recipient public.users%ROWTYPE;
  v_msg TEXT := NULLIF(trim(coalesce(p_message, '')), '');
  v_day_start_utc TIMESTAMPTZ;
  v_already_sent BOOLEAN;
  v_row public.player_hearts%ROWTYPE;
BEGIN
  v_sender := public._assert_player(p_sender_id, p_recovery_code);

  IF p_sender_id = p_recipient_id THEN
    RAISE EXCEPTION 'Du kannst dir nicht selbst ein Herz schicken.';
  END IF;

  SELECT * INTO v_recipient FROM public.users WHERE id = p_recipient_id;
  IF v_recipient.id IS NULL THEN
    RAISE EXCEPTION 'Empfänger nicht gefunden.';
  END IF;

  IF p_duel_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.duels WHERE id = p_duel_id) THEN
    RAISE EXCEPTION 'Referenziertes Duell nicht gefunden.';
  END IF;

  IF v_msg IS NOT NULL AND char_length(v_msg) > 200 THEN
    RAISE EXCEPTION 'Die Nachricht darf höchstens 200 Zeichen lang sein.';
  END IF;

  v_day_start_utc := date_trunc('day', NOW() AT TIME ZONE 'Europe/Berlin') AT TIME ZONE 'Europe/Berlin';

  SELECT EXISTS(
    SELECT 1 FROM public.player_hearts
    WHERE sender_id = p_sender_id
      AND recipient_id = p_recipient_id
      AND created_at >= v_day_start_utc
  ) INTO v_already_sent;

  IF v_already_sent THEN
    RAISE EXCEPTION 'Du hast % heute bereits ein Herz geschickt. Morgen geht es wieder!', v_recipient.name;
  END IF;

  INSERT INTO public.player_hearts (sender_id, sender_name, recipient_id, message, duel_id)
  VALUES (v_sender.id, v_sender.name, v_recipient.id, v_msg, p_duel_id)
  RETURNING * INTO v_row;

  UPDATE public.users SET last_active_at = NOW() WHERE id = v_sender.id;

  RETURN to_jsonb(v_row);
END;
$$;

-- ---------------------------------------------------------------------------
-- 4. Interne Helfer strikt einschränken (REVOKE von PUBLIC, anon, authenticated)
-- ---------------------------------------------------------------------------
REVOKE ALL ON FUNCTION public._check_rate_limit(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._record_rate_limit_failure(TEXT, INTEGER, INTERVAL, INTERVAL) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._clear_rate_limit(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._submit_answer_internal(UUID, UUID, TEXT, INTEGER, TEXT, UUID, UUID, TEXT, BOOLEAN) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._difficulty_points(TEXT) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public._duel_player_next_round(public.duels, UUID) FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.submit_answer(UUID, UUID, TEXT, INTEGER, TEXT, UUID, UUID, TEXT, BOOLEAN) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_duel_round(UUID, UUID, INTEGER, JSONB, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.verify_admin_password(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.verify_group_code(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.recover_player(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.register_player(TEXT, TEXT, TEXT, BOOLEAN, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.update_player_email(UUID, TEXT, TEXT, BOOLEAN) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.create_duel(UUID, UUID, TEXT, INTEGER, INTEGER, TEXT, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.send_heart(UUID, UUID, TEXT, UUID, TEXT) TO anon, authenticated;

COMMIT;
