-- =============================================================================
-- QUIZCIRCLE – SUPABASE BASIS-SCHEMA, RLS & RPCs
-- =============================================================================
-- Dieses Skript bildet das Basis-Schema ab. Für ein vollständiges, aktuelles
-- Produktions-Setup müssen anschließend alle Dateien in `supabase/migrations/`
-- in chronologischer Reihenfolge ausgeführt werden – insbesondere:
--   • 2026-12-28_rpc_player_auth_hardening.sql
--   • 2026-12-28_player_hearts.sql / 2026-12-28_delete_account.sql / 2026-12-28_streak_mode.sql
--   • 2026-12-29_standard_mixed_and_mix10.sql
--   • 2026-12-29_security_hardening_v2.sql (Rate Limiting, Anti-Doppelbuchung, Bounds)
--   • 2026-12-29_security_hardening_v3.sql (Hashes, Admin-Sessions, 5-Versuche-Sperre)
--
-- Initiale Zugangsdaten (vor dem Ausführen eigene Werte in Abschnitt 10 eintragen!):
--   • Gruppen-Zugangscode: selbst festlegen
--   • Admin-Passwort:      selbst festlegen
-- =============================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- -----------------------------------------------------------------------------
-- 1. TABELLEN
-- -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS public.app_settings (
  key TEXT PRIMARY KEY,
  value TEXT NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT UNIQUE NOT NULL,
  email TEXT,
  email_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
  recovery_code TEXT UNIQUE NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.topics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT UNIQUE NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.questions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  topic_id UUID NOT NULL REFERENCES public.topics(id) ON DELETE CASCADE,
  question_text TEXT NOT NULL,
  option_a TEXT NOT NULL,
  option_b TEXT NOT NULL,
  option_c TEXT NOT NULL,
  option_d TEXT NOT NULL,
  correct_option CHAR(1) NOT NULL CHECK (correct_option IN ('A', 'B', 'C', 'D')),
  difficulty TEXT NOT NULL CHECK (difficulty IN ('easy', 'medium', 'hard')),
  explanation TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.user_question_history (
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  question_id UUID NOT NULL REFERENCES public.questions(id) ON DELETE CASCADE,
  is_correct BOOLEAN NOT NULL,
  answered_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (user_id, question_id)
);

CREATE TABLE IF NOT EXISTS public.score_events (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  points INTEGER NOT NULL,
  mode TEXT NOT NULL CHECK (mode IN ('single', 'mixed', 'duel_bonus')),
  topic_id UUID REFERENCES public.topics(id) ON DELETE SET NULL,
  duel_id UUID,
  earned_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.duels (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  challenger_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  opponent_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'active', 'completed', 'aborted')),
  current_round INTEGER NOT NULL DEFAULT 1,
  current_turn_user_id UUID REFERENCES public.users(id) ON DELETE SET NULL,
  challenger_score INTEGER NOT NULL DEFAULT 0,
  opponent_score INTEGER NOT NULL DEFAULT 0,
  forfeited_by UUID REFERENCES public.users(id) ON DELETE SET NULL,
  rounds_json JSONB NOT NULL DEFAULT '[]'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- -----------------------------------------------------------------------------
-- 2. INDIZES
-- -----------------------------------------------------------------------------

CREATE INDEX IF NOT EXISTS idx_questions_topic_id ON public.questions(topic_id);
CREATE INDEX IF NOT EXISTS idx_questions_difficulty ON public.questions(difficulty);
CREATE INDEX IF NOT EXISTS idx_history_user_answered ON public.user_question_history(user_id, answered_at DESC);
CREATE INDEX IF NOT EXISTS idx_score_events_user_earned ON public.score_events(user_id, earned_at DESC);
CREATE INDEX IF NOT EXISTS idx_score_events_earned ON public.score_events(earned_at DESC);
CREATE INDEX IF NOT EXISTS idx_score_events_duel_user ON public.score_events(duel_id, user_id);
CREATE INDEX IF NOT EXISTS idx_duels_challenger ON public.duels(challenger_id, status);
CREATE INDEX IF NOT EXISTS idx_duels_opponent ON public.duels(opponent_id, status);
CREATE INDEX IF NOT EXISTS idx_duels_turn ON public.duels(current_turn_user_id, status);

-- -----------------------------------------------------------------------------
-- 3. ROW LEVEL SECURITY (RLS)
-- -----------------------------------------------------------------------------

ALTER TABLE public.app_settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.topics ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_question_history ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.score_events ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.duels ENABLE ROW LEVEL SECURITY;

-- Keine direkten Schreib-/Lesezugriffe für anonyme Clients auf sensible Tabellen.
-- Alle Aktionen laufen ausschließlich über geprüfte SECURITY-DEFINER-RPC-Funktionen.
DROP POLICY IF EXISTS "topics_public_read" ON public.topics;
CREATE POLICY "topics_public_read"
  ON public.topics
  FOR SELECT
  TO anon, authenticated
  USING (is_active = TRUE);

-- -----------------------------------------------------------------------------
-- 4. HILFSFUNKTIONEN (INTERN)
-- -----------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION public._assert_admin(p_admin_password TEXT)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_hash TEXT;
BEGIN
  IF p_admin_password IS NULL OR length(trim(p_admin_password)) = 0 THEN
    RAISE EXCEPTION 'Admin-Passwort fehlt.' USING ERRCODE = '28000';
  END IF;

  SELECT value INTO v_hash
  FROM public.app_settings
  WHERE key = 'admin_password_hash';

  IF v_hash IS NULL OR crypt(p_admin_password, v_hash) <> v_hash THEN
    RAISE EXCEPTION 'Ungültiges Admin-Passwort.' USING ERRCODE = '28000';
  END IF;
END;
$$;

CREATE OR REPLACE FUNCTION public._generate_recovery_code()
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_chars CONSTANT TEXT := 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  v_code TEXT;
  v_exists BOOLEAN;
  i INTEGER;
BEGIN
  LOOP
    v_code := '';
    FOR i IN 1..8 LOOP
      v_code := v_code || substr(v_chars, floor(random() * length(v_chars) + 1)::int, 1);
      IF i = 4 THEN
        v_code := v_code || '-';
      END IF;
    END LOOP;

    SELECT EXISTS(SELECT 1 FROM public.users WHERE recovery_code = v_code) INTO v_exists;
    EXIT WHEN NOT v_exists;
  END LOOP;

  RETURN v_code;
END;
$$;

CREATE OR REPLACE FUNCTION public._difficulty_points(p_difficulty TEXT)
RETURNS INTEGER
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT CASE p_difficulty
    WHEN 'easy' THEN 10
    WHEN 'medium' THEN 20
    WHEN 'hard' THEN 30
    ELSE 10
  END;
$$;

-- -----------------------------------------------------------------------------
-- 5. ÖFFENTLICHE SPIELER- & ZUGANGS-RPCs
-- -----------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION public.verify_group_code(p_code TEXT)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_stored TEXT;
BEGIN
  IF p_code IS NULL OR trim(p_code) = '' THEN
    RETURN FALSE;
  END IF;

  SELECT value INTO v_stored
  FROM public.app_settings
  WHERE key = 'group_access_code';

  RETURN v_stored IS NOT NULL AND upper(trim(p_code)) = upper(trim(v_stored));
END;
$$;

CREATE OR REPLACE FUNCTION public.register_player(
  p_group_code TEXT,
  p_name TEXT,
  p_email TEXT DEFAULT NULL,
  p_email_opt_in BOOLEAN DEFAULT FALSE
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
  v_user public.users%ROWTYPE;
BEGIN
  IF NOT public.verify_group_code(p_group_code) THEN
    RAISE EXCEPTION 'Der eingegebene Gruppen-Zugangscode ist nicht gültig.';
  END IF;

  v_clean_name := trim(coalesce(p_name, ''));
  IF length(v_clean_name) < 2 OR length(v_clean_name) > 28 THEN
    RAISE EXCEPTION 'Der Spielername muss zwischen 2 und 28 Zeichen lang sein.';
  END IF;

  IF EXISTS (SELECT 1 FROM public.users WHERE lower(name) = lower(v_clean_name)) THEN
    RAISE EXCEPTION 'Dieser Spielername ist bereits vergeben. Bitte wähle einen anderen oder stelle dein Profil mit dem Wiederherstellungscode wieder her.';
  END IF;

  v_clean_email := NULLIF(trim(coalesce(p_email, '')), '');
  v_code := public._generate_recovery_code();

  INSERT INTO public.users (name, email, email_opt_in, recovery_code)
  VALUES (v_clean_name, v_clean_email, coalesce(p_email_opt_in, FALSE) AND v_clean_email IS NOT NULL, v_code)
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_user.recovery_code,
    'created_at', v_user.created_at
  );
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
  v_norm := upper(regexp_replace(coalesce(p_recovery_code, ''), '[^A-Za-z0-9]', '', 'g'));
  IF length(v_norm) <> 8 THEN
    RAISE EXCEPTION 'Bitte gib einen gültigen 8-stelligen Wiederherstellungscode ein (z. B. ABCD-EF23).';
  END IF;

  SELECT * INTO v_user
  FROM public.users
  WHERE upper(replace(recovery_code, '-', '')) = v_norm;

  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Kein Spielerprofil mit diesem Wiederherstellungscode gefunden.';
  END IF;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_user.recovery_code,
    'created_at', v_user.created_at
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.list_players_public()
RETURNS TABLE (
  id UUID,
  name TEXT,
  created_at TIMESTAMPTZ
)
LANGUAGE sql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
  SELECT u.id, u.name, u.created_at
  FROM public.users u
  ORDER BY lower(u.name) ASC;
$$;

CREATE OR REPLACE FUNCTION public.get_topics()
RETURNS TABLE (
  id UUID,
  name TEXT,
  is_active BOOLEAN,
  question_count BIGINT
)
LANGUAGE sql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
  SELECT
    t.id,
    t.name,
    t.is_active,
    COUNT(q.id) AS question_count
  FROM public.topics t
  LEFT JOIN public.questions q ON q.topic_id = t.id
  WHERE t.is_active = TRUE
  GROUP BY t.id, t.name, t.is_active
  ORDER BY lower(t.name) ASC;
$$;

-- -----------------------------------------------------------------------------
-- 6. FRAGEN-POOL (ANTI-WIEDERHOLUNG) & AUSWERTUNG
-- -----------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION public.get_unplayed_questions(
  p_user_id UUID,
  p_topic_id UUID DEFAULT NULL,
  p_limit INTEGER DEFAULT 6
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_limit INTEGER := greatest(1, least(coalesce(p_limit, 6), 20));
  v_unplayed_count INTEGER;
  v_total_count INTEGER;
  v_pool_reset BOOLEAN := FALSE;
  v_questions JSONB;
BEGIN
  IF p_topic_id IS NULL THEN
    SELECT COUNT(*) INTO v_total_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE;

    SELECT COUNT(*) INTO v_unplayed_count
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND NOT EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      );
  ELSE
    SELECT COUNT(*) INTO v_total_count
    FROM public.questions q
    WHERE q.topic_id = p_topic_id;

    SELECT COUNT(*) INTO v_unplayed_count
    FROM public.questions q
    WHERE q.topic_id = p_topic_id
      AND NOT EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      );
  END IF;

  IF v_total_count = 0 THEN
    RETURN jsonb_build_object('questions', '[]'::jsonb, 'pool_reset', FALSE);
  END IF;

  -- Wenn alle (oder zu wenige) Fragen übrig sind, Pool für diesen Bereich zurücksetzen
  IF v_unplayed_count < v_limit AND v_total_count > 0 THEN
    IF p_topic_id IS NULL THEN
      DELETE FROM public.user_question_history h
      USING public.questions q, public.topics t
      WHERE h.question_id = q.id
        AND q.topic_id = t.id
        AND t.is_active = TRUE
        AND h.user_id = p_user_id;
    ELSE
      DELETE FROM public.user_question_history h
      USING public.questions q
      WHERE h.question_id = q.id
        AND q.topic_id = p_topic_id
        AND h.user_id = p_user_id;
    END IF;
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
    WHERE (p_topic_id IS NULL AND t.is_active = TRUE)
       OR (p_topic_id IS NOT NULL AND q.topic_id = p_topic_id)
    ORDER BY
      CASE WHEN EXISTS (
        SELECT 1 FROM public.user_question_history h
        WHERE h.user_id = p_user_id AND h.question_id = q.id
      ) THEN 1 ELSE 0 END ASC,
      random()
    LIMIT v_limit
  ) sub;

  RETURN jsonb_build_object(
    'questions', v_questions,
    'pool_reset', v_pool_reset
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.submit_answer(
  p_user_id UUID,
  p_question_id UUID,
  p_selected_option TEXT,
  p_elapsed_ms INTEGER,
  p_mode TEXT,
  p_topic_id UUID DEFAULT NULL,
  p_duel_id UUID DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_q public.questions%ROWTYPE;
  v_is_correct BOOLEAN;
  v_base_points INTEGER;
  v_multiplier NUMERIC;
  v_speed_bonus INTEGER := 0;
  v_points_earned INTEGER := 0;
  v_safe_mode TEXT := CASE WHEN p_mode = 'mixed' THEN 'mixed' ELSE 'single' END;
  v_elapsed INTEGER := greatest(0, least(coalesce(p_elapsed_ms, 20000), 20000));
BEGIN
  SELECT * INTO v_q FROM public.questions WHERE id = p_question_id;
  IF v_q.id IS NULL THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  v_is_correct := upper(coalesce(p_selected_option, '')) = v_q.correct_option AND v_elapsed < 20000;
  v_base_points := public._difficulty_points(v_q.difficulty);
  v_multiplier := CASE WHEN v_safe_mode = 'mixed' THEN 1.5 ELSE 1.0 END;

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

  RETURN jsonb_build_object(
    'is_correct', v_is_correct,
    'correct_option', v_q.correct_option,
    'explanation', v_q.explanation,
    'base_points', v_base_points,
    'multiplier', v_multiplier,
    'speed_bonus', v_speed_bonus,
    'points_earned', v_points_earned
  );
END;
$$;

-- -----------------------------------------------------------------------------
-- 7. HIGHSCORES (ZEITZONE Europe/Berlin)
-- -----------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION public.get_leaderboard(p_period TEXT)
RETURNS TABLE (
  rank BIGINT,
  user_id UUID,
  player_name TEXT,
  total_points BIGINT,
  answered_count BIGINT,
  correct_count BIGINT,
  accuracy NUMERIC
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_now_local TIMESTAMP;
  v_start_utc TIMESTAMPTZ;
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

  RETURN QUERY
  WITH score_agg AS (
    SELECT
      se.user_id,
      COALESCE(SUM(se.points), 0)::BIGINT AS total_points,
      COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed'))::BIGINT AS played_questions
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
  combined AS (
    SELECT
      u.id AS user_id,
      u.name AS player_name,
      COALESCE(sa.total_points, 0)::BIGINT AS total_points,
      COALESCE(GREATEST(ha.answered_count, sa.played_questions), 0)::BIGINT AS answered_count,
      COALESCE(ha.correct_count, 0)::BIGINT AS correct_count
    FROM public.users u
    LEFT JOIN score_agg sa ON sa.user_id = u.id
    LEFT JOIN history_agg ha ON ha.user_id = u.id
    WHERE COALESCE(sa.total_points, 0) > 0 OR COALESCE(ha.answered_count, 0) > 0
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
    END AS accuracy
  FROM combined c
  ORDER BY rank ASC;
END;
$$;

-- -----------------------------------------------------------------------------
-- 8. QUIZDUEL 1 VS. 1 (4 RUNDEN À 3 FRAGEN, ASYNCHRON)
-- -----------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION public.create_duel(
  p_challenger_id UUID,
  p_opponent_id UUID
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
BEGIN
  IF p_challenger_id = p_opponent_id THEN
    RAISE EXCEPTION 'Du kannst dich nicht selbst herausfordern.';
  END IF;

  INSERT INTO public.duels (
    challenger_id,
    opponent_id,
    status,
    current_round,
    current_turn_user_id,
    challenger_score,
    opponent_score,
    rounds_json
  )
  VALUES (
    p_challenger_id,
    p_opponent_id,
    'pending',
    1,
    p_challenger_id,
    0,
    0,
    '[]'::jsonb
  )
  RETURNING * INTO v_duel;

  RETURN to_jsonb(v_duel);
END;
$$;

CREATE OR REPLACE FUNCTION public.accept_duel(
  p_duel_id UUID,
  p_user_id UUID
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
BEGIN
  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'pending' THEN
    RAISE EXCEPTION 'Diese Duell-Aufforderung kann nicht mehr angenommen werden.';
  END IF;
  IF v_duel.opponent_id <> p_user_id THEN
    RAISE EXCEPTION 'Nur der herausgeforderte Spieler kann das Duell annehmen.';
  END IF;

  UPDATE public.duels
  SET status = 'active',
      current_turn_user_id = v_duel.challenger_id,
      updated_at = NOW()
  WHERE id = v_duel.id
  RETURNING * INTO v_duel;

  RETURN to_jsonb(v_duel);
END;
$$;

CREATE OR REPLACE FUNCTION public.withdraw_duel(
  p_duel_id UUID,
  p_user_id UUID
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
BEGIN
  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'pending' THEN
    RAISE EXCEPTION 'Das Duell wurde bereits angenommen und kann nicht mehr zurückgezogen werden.';
  END IF;
  IF v_duel.challenger_id <> p_user_id AND v_duel.opponent_id <> p_user_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  DELETE FROM public.duels WHERE id = v_duel.id;
  RETURN TRUE;
END;
$$;

CREATE OR REPLACE FUNCTION public.forfeit_duel(
  p_duel_id UUID,
  p_user_id UUID
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_is_challenger BOOLEAN;
  v_lost_points INTEGER := 0;
  v_deleted_points INTEGER := 0;
BEGIN
  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RAISE EXCEPTION 'Nur laufende Duelle können aufgegeben werden.';
  END IF;

  v_is_challenger := (p_user_id = v_duel.challenger_id);
  IF NOT v_is_challenger AND p_user_id <> v_duel.opponent_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  v_lost_points := CASE WHEN v_is_challenger THEN v_duel.challenger_score ELSE v_duel.opponent_score END;

  SELECT COALESCE(SUM(points), 0)::int INTO v_deleted_points
  FROM public.score_events
  WHERE duel_id = p_duel_id AND user_id = p_user_id;

  DELETE FROM public.score_events
  WHERE duel_id = p_duel_id AND user_id = p_user_id;

  IF v_deleted_points = 0 AND v_lost_points > 0 THEN
    INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
    VALUES (p_user_id, -v_lost_points, 'duel_bonus', NULL, p_duel_id, NOW());
  END IF;

  UPDATE public.duels
  SET status = 'aborted',
      forfeited_by = p_user_id,
      current_turn_user_id = NULL,
      challenger_score = CASE WHEN v_is_challenger THEN 0 ELSE challenger_score END,
      opponent_score = CASE WHEN v_is_challenger THEN opponent_score ELSE 0 END,
      updated_at = NOW()
  WHERE id = v_duel.id
  RETURNING * INTO v_duel;

  RETURN jsonb_build_object(
    'duel_id', v_duel.id,
    'status', v_duel.status,
    'forfeited_by', v_duel.forfeited_by,
    'lost_points', v_lost_points
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.list_user_duels(p_user_id UUID)
RETURNS JSONB
LANGUAGE sql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
  SELECT coalesce(jsonb_agg(row_to_json(sub) ORDER BY sub.sort_order ASC, sub.updated_at DESC), '[]'::jsonb)
  FROM (
    SELECT
      d.id,
      d.challenger_id,
      uc.name AS challenger_name,
      d.opponent_id,
      uo.name AS opponent_name,
      d.status,
      d.current_round,
      d.current_turn_user_id,
      d.challenger_score,
      d.opponent_score,
      d.forfeited_by,
      uf.name AS forfeited_by_name,
      d.rounds_json,
      d.created_at,
      d.updated_at,
      CASE
        WHEN d.status = 'active' AND d.current_turn_user_id = p_user_id THEN 0
        WHEN d.status = 'pending' AND d.opponent_id = p_user_id THEN 1
        WHEN d.status = 'active' THEN 2
        WHEN d.status = 'pending' THEN 3
        ELSE 4
      END AS sort_order
    FROM public.duels d
    JOIN public.users uc ON uc.id = d.challenger_id
    JOIN public.users uo ON uo.id = d.opponent_id
    LEFT JOIN public.users uf ON uf.id = d.forfeited_by
    WHERE d.challenger_id = p_user_id OR d.opponent_id = p_user_id
    ORDER BY sort_order ASC, d.updated_at DESC
    LIMIT 40
  ) sub;
$$;

CREATE OR REPLACE FUNCTION public.start_duel_round(
  p_duel_id UUID,
  p_user_id UUID,
  p_topic_id UUID DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_rounds JSONB;
  v_existing_round JSONB := NULL;
  v_round_idx INTEGER;
  v_question_ids JSONB;
  v_questions JSONB;
  v_topic_name TEXT := 'Gemischte Fragen';
  v_mode TEXT := 'mixed';
  v_pool JSONB;
  v_pool_reset BOOLEAN := FALSE;
  v_new_round JSONB;
BEGIN
  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RAISE EXCEPTION 'Dieses Duell ist bereits beendet.';
  END IF;
  IF v_duel.current_turn_user_id <> p_user_id THEN
    RAISE EXCEPTION 'Gerade ist dein Gegner am Zug.';
  END IF;

  v_rounds := coalesce(v_duel.rounds_json, '[]'::jsonb);

  FOR v_round_idx IN 0..(jsonb_array_length(v_rounds) - 1) LOOP
    IF (v_rounds -> v_round_idx ->> 'round_number')::int = v_duel.current_round THEN
      v_existing_round := v_rounds -> v_round_idx;
      EXIT;
    END IF;
  END LOOP;

  IF v_existing_round IS NOT NULL THEN
    -- Der erste Spieler hat diese Runde bereits erstellt: exakt dieselben 3 Fragen liefern
    v_question_ids := v_existing_round -> 'question_ids';
    v_mode := coalesce(v_existing_round ->> 'mode', 'mixed');
    v_topic_name := coalesce(v_existing_round ->> 'topic_name', 'Gemischte Fragen');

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
      'round_number', v_duel.current_round,
      'topic_id', NULLIF(v_existing_round ->> 'topic_id', '')::uuid,
      'topic_name', v_topic_name,
      'mode', v_mode,
      'pool_reset', FALSE,
      'questions', v_questions
    );
  END IF;

  -- Neue Runde anlegen: Fragen aus Pool ziehen
  IF p_topic_id IS NOT NULL THEN
    SELECT name INTO v_topic_name FROM public.topics WHERE id = p_topic_id;
    v_mode := 'single';
  END IF;

  v_pool := public.get_unplayed_questions(p_user_id, p_topic_id, 3);
  v_questions := v_pool -> 'questions';
  v_pool_reset := coalesce((v_pool ->> 'pool_reset')::boolean, FALSE);

  SELECT coalesce(jsonb_agg(q ->> 'id'), '[]'::jsonb)
  INTO v_question_ids
  FROM jsonb_array_elements(v_questions) AS q;

  IF jsonb_array_length(v_question_ids) < 3 THEN
    RAISE EXCEPTION 'Zu wenige Fragen in dieser Kategorie für eine Duellrunde (mind. 3 benötigt).';
  END IF;

  v_new_round := jsonb_build_object(
    'round_number', v_duel.current_round,
    'picker_id', p_user_id,
    'topic_id', p_topic_id,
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
    'round_number', v_duel.current_round,
    'topic_id', p_topic_id,
    'topic_name', v_topic_name,
    'mode', v_mode,
    'pool_reset', v_pool_reset,
    'questions', v_questions
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.submit_duel_round(
  p_duel_id UUID,
  p_user_id UUID,
  p_round_number INTEGER,
  p_answers JSONB
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_rounds JSONB;
  v_round_idx INTEGER := -1;
  v_round JSONB;
  v_mode TEXT;
  v_topic_id UUID;
  v_ans JSONB;
  v_res JSONB;
  v_results JSONB := '[]'::jsonb;
  v_total_points INTEGER := 0;
  v_is_challenger BOOLEAN;
  v_other_done BOOLEAN;
  v_new_challenger_score INTEGER;
  v_new_opponent_score INTEGER;
  v_new_round_num INTEGER;
  v_new_turn UUID;
  v_new_status TEXT := 'active';
  v_winner_id UUID := NULL;
  i INTEGER;
BEGIN
  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RAISE EXCEPTION 'Dieses Duell ist bereits abgeschlossen.';
  END IF;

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

  v_mode := coalesce(v_round ->> 'mode', 'mixed');
  v_topic_id := NULLIF(v_round ->> 'topic_id', '')::uuid;

  -- Jede Antwort serverseitig prüfen und Punkte verbuchen
  FOR v_ans IN SELECT * FROM jsonb_array_elements(coalesce(p_answers, '[]'::jsonb)) LOOP
    v_res := public.submit_answer(
      p_user_id,
      (v_ans ->> 'question_id')::uuid,
      v_ans ->> 'selected_option',
      coalesce((v_ans ->> 'elapsed_ms')::int, 20000),
      v_mode,
      v_topic_id,
      p_duel_id
    );
    v_total_points := v_total_points + coalesce((v_res ->> 'points_earned')::int, 0);
    v_results := v_results || jsonb_build_array(
      jsonb_build_object(
        'question_id', v_ans ->> 'question_id',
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
    v_other_done := (v_round -> 'opponent_answers') IS NOT NULL AND jsonb_typeof(v_round -> 'opponent_answers') = 'array';
    v_new_challenger_score := v_duel.challenger_score + v_total_points;
    v_new_opponent_score := v_duel.opponent_score;
  ELSE
    v_round := jsonb_set(v_round, '{opponent_answers}', v_results);
    v_round := jsonb_set(v_round, '{opponent_points}', to_jsonb(v_total_points));
    v_other_done := (v_round -> 'challenger_answers') IS NOT NULL AND jsonb_typeof(v_round -> 'challenger_answers') = 'array';
    v_new_challenger_score := v_duel.challenger_score;
    v_new_opponent_score := v_duel.opponent_score + v_total_points;
  END IF;

  v_rounds := jsonb_set(v_rounds, ARRAY[v_round_idx::text], v_round);

  IF v_other_done THEN
    IF v_duel.current_round >= 4 THEN
      v_new_status := 'completed';
      v_new_round_num := 4;
      v_new_turn := NULL;

      IF v_new_challenger_score > v_new_opponent_score THEN
        v_winner_id := v_duel.challenger_id;
      ELSIF v_new_opponent_score > v_new_challenger_score THEN
        v_winner_id := v_duel.opponent_id;
      END IF;

      -- +25 Bonuspunkte für den Gesamtsieger
      IF v_winner_id IS NOT NULL THEN
        INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
        VALUES (v_winner_id, 25, 'duel_bonus', NULL, p_duel_id, NOW());
      END IF;
    ELSE
      -- Nächste Runde beginnt: Der Spieler, der diese Runde als Zweiter beendet hat, wählt das neue Thema!
      v_new_round_num := v_duel.current_round + 1;
      v_new_turn := p_user_id;
    END IF;
  ELSE
    -- Der Gegner muss dieselben 3 Fragen noch beantworten
    v_new_round_num := v_duel.current_round;
    v_new_turn := CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END;
  END IF;

  UPDATE public.duels
  SET rounds_json = v_rounds,
      challenger_score = v_new_challenger_score,
      opponent_score = v_new_opponent_score,
      current_round = v_new_round_num,
      current_turn_user_id = v_new_turn,
      status = v_new_status,
      updated_at = NOW()
  WHERE id = v_duel.id;

  RETURN jsonb_build_object(
    'round_points', v_total_points,
    'results', v_results,
    'status', v_new_status,
    'winner_id', v_winner_id,
    'challenger_score', v_new_challenger_score,
    'opponent_score', v_new_opponent_score
  );
END;
$$;

-- -----------------------------------------------------------------------------
-- 9. ADMIN-RPCs (SERVERSEITIG PASSWORTGESCHÜTZT MIT pgcrypto)
-- -----------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION public.verify_admin_password(p_password TEXT)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_hash TEXT;
BEGIN
  IF p_password IS NULL OR trim(p_password) = '' THEN
    RETURN FALSE;
  END IF;

  SELECT value INTO v_hash
  FROM public.app_settings
  WHERE key = 'admin_password_hash';

  RETURN v_hash IS NOT NULL AND crypt(p_password, v_hash) = v_hash;
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_get_settings(p_admin_password TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_group_code TEXT;
  v_topics JSONB;
  v_user_count BIGINT;
  v_opt_in_count BIGINT;
  v_question_count BIGINT;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT value INTO v_group_code FROM public.app_settings WHERE key = 'group_access_code';
  SELECT COUNT(*) INTO v_user_count FROM public.users;
  SELECT COUNT(*) INTO v_opt_in_count FROM public.users WHERE email_opt_in = TRUE AND email IS NOT NULL;
  SELECT COUNT(*) INTO v_question_count FROM public.questions;

  SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
  INTO v_topics
  FROM (
    SELECT t.id, t.name, t.is_active, COUNT(q.id) AS question_count
    FROM public.topics t
    LEFT JOIN public.questions q ON q.topic_id = t.id
    GROUP BY t.id, t.name, t.is_active
    ORDER BY lower(t.name) ASC
  ) sub;

  RETURN jsonb_build_object(
    'group_access_code', v_group_code,
    'user_count', v_user_count,
    'opt_in_count', v_opt_in_count,
    'question_count', v_question_count,
    'topics', v_topics
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_update_group_code(
  p_admin_password TEXT,
  p_new_code TEXT
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_clean TEXT := upper(trim(coalesce(p_new_code, '')));
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  IF length(v_clean) < 4 THEN
    RAISE EXCEPTION 'Der Gruppen-Zugangscode muss mindestens 4 Zeichen lang sein.';
  END IF;

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('group_access_code', v_clean, NOW())
  ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value, updated_at = NOW();

  RETURN TRUE;
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_list_questions(p_admin_password TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_result JSONB;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
  INTO v_result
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
      q.correct_option,
      q.difficulty,
      q.explanation,
      q.created_at
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    ORDER BY q.created_at DESC
  ) sub;

  RETURN v_result;
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_upsert_question(
  p_admin_password TEXT,
  p_payload JSONB
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_id UUID := NULLIF(p_payload ->> 'id', '')::uuid;
  v_topic_id UUID := NULLIF(p_payload ->> 'topic_id', '')::uuid;
  v_topic_name TEXT := trim(coalesce(p_payload ->> 'topic_name', ''));
  v_correct CHAR(1) := upper(trim(coalesce(p_payload ->> 'correct_option', 'A')))::char(1);
  v_diff TEXT := lower(trim(coalesce(p_payload ->> 'difficulty', 'medium')));
  v_q public.questions%ROWTYPE;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  IF v_correct NOT IN ('A', 'B', 'C', 'D') THEN
    RAISE EXCEPTION 'Korrekte Antwort muss A, B, C oder D sein.';
  END IF;

  IF v_diff NOT IN ('easy', 'medium', 'hard') THEN
    v_diff := 'medium';
  END IF;

  IF v_topic_id IS NULL THEN
    IF v_topic_name = '' THEN
      RAISE EXCEPTION 'Bitte wähle ein Thema aus oder gib einen neuen Themennamen ein.';
    END IF;
    SELECT id INTO v_topic_id FROM public.topics WHERE lower(name) = lower(v_topic_name);
    IF v_topic_id IS NULL THEN
      INSERT INTO public.topics (name, is_active) VALUES (v_topic_name, TRUE) RETURNING id INTO v_topic_id;
    END IF;
  END IF;

  IF v_id IS NULL THEN
    INSERT INTO public.questions (
      topic_id, question_text, option_a, option_b, option_c, option_d,
      correct_option, difficulty, explanation
    )
    VALUES (
      v_topic_id,
      trim(p_payload ->> 'question_text'),
      trim(p_payload ->> 'option_a'),
      trim(p_payload ->> 'option_b'),
      trim(p_payload ->> 'option_c'),
      trim(p_payload ->> 'option_d'),
      v_correct,
      v_diff,
      NULLIF(trim(coalesce(p_payload ->> 'explanation', '')), '')
    )
    RETURNING * INTO v_q;
  ELSE
    UPDATE public.questions
    SET topic_id = v_topic_id,
        question_text = trim(p_payload ->> 'question_text'),
        option_a = trim(p_payload ->> 'option_a'),
        option_b = trim(p_payload ->> 'option_b'),
        option_c = trim(p_payload ->> 'option_c'),
        option_d = trim(p_payload ->> 'option_d'),
        correct_option = v_correct,
        difficulty = v_diff,
        explanation = NULLIF(trim(coalesce(p_payload ->> 'explanation', '')), '')
    WHERE id = v_id
    RETURNING * INTO v_q;
  END IF;

  RETURN to_jsonb(v_q);
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_delete_question(
  p_admin_password TEXT,
  p_question_id UUID
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
BEGIN
  PERFORM public._assert_admin(p_admin_password);
  DELETE FROM public.questions WHERE id = p_question_id;
  RETURN TRUE;
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_toggle_topic(
  p_admin_password TEXT,
  p_topic_id UUID,
  p_is_active BOOLEAN
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
BEGIN
  PERFORM public._assert_admin(p_admin_password);
  UPDATE public.topics SET is_active = coalesce(p_is_active, TRUE) WHERE id = p_topic_id;
  RETURN TRUE;
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_bulk_import_questions(
  p_admin_password TEXT,
  p_items JSONB
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_item JSONB;
  v_inserted INTEGER := 0;
  v_skipped INTEGER := 0;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  FOR v_item IN SELECT * FROM jsonb_array_elements(coalesce(p_items, '[]'::jsonb)) LOOP
    BEGIN
      IF trim(coalesce(v_item ->> 'question_text', '')) = ''
         OR trim(coalesce(v_item ->> 'option_a', '')) = ''
         OR trim(coalesce(v_item ->> 'option_b', '')) = ''
         OR trim(coalesce(v_item ->> 'option_c', '')) = ''
         OR trim(coalesce(v_item ->> 'option_d', '')) = ''
      THEN
        v_skipped := v_skipped + 1;
        CONTINUE;
      END IF;

      PERFORM public.admin_upsert_question(p_admin_password, v_item);
      v_inserted := v_inserted + 1;
    EXCEPTION WHEN OTHERS THEN
      v_skipped := v_skipped + 1;
    END;
  END LOOP;

  RETURN jsonb_build_object('inserted', v_inserted, 'skipped', v_skipped);
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_list_opt_in_users(p_admin_password TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_result JSONB;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
  INTO v_result
  FROM (
    SELECT id, name, email, email_opt_in, created_at
    FROM public.users
    ORDER BY email_opt_in DESC, created_at DESC
  ) sub;

  RETURN v_result;
END;
$$;

-- -----------------------------------------------------------------------------
-- 10. INITIALE EINSTELLUNGEN & BEISPIELDATEN (SEED)
-- -----------------------------------------------------------------------------

-- Initialer Gruppen-Zugangscode: vor dem Ausführen durch einen eigenen Code ersetzen!
INSERT INTO public.app_settings (key, value)
VALUES ('group_access_code', 'BITTE-EIGENEN-CODE-SETZEN')
ON CONFLICT (key) DO NOTHING;

-- Initiales Admin-Passwort: vor dem Ausführen durch ein eigenes Passwort ersetzen! (gespeichert als bcrypt-Hash)
INSERT INTO public.app_settings (key, value)
VALUES ('admin_password_hash', crypt('BITTE-EIGENES-PASSWORT-SETZEN!', gen_salt('bf')))
ON CONFLICT (key) DO NOTHING;

-- 4 Start-Themen
INSERT INTO public.topics (name, is_active) VALUES
  ('Allgemeinwissen', TRUE),
  ('Film & Serien', TRUE),
  ('Wissenschaft', TRUE),
  ('Alltag & Kurioses', TRUE)
ON CONFLICT (name) DO NOTHING;

-- 20 abwechslungsreiche deutsche Beispielfragen (Leicht, Mittel, Schwer)
WITH t AS (
  SELECT id, name FROM public.topics
),
seed_questions (topic_name, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation) AS (
  VALUES
    -- Allgemeinwissen (5 Fragen)
    ('Allgemeinwissen', 'Wie heißt die Hauptstadt von Kanada?', 'Toronto', 'Vancouver', 'Ottawa', 'Montreal', 'C', 'easy', 'Ottawa ist seit 1857 die Hauptstadt Kanadas, auch wenn Toronto die bevölkerungsreichste Stadt ist.'),
    ('Allgemeinwissen', 'Welcher Fluss fließt durch Budapest?', 'Rhein', 'Donau', 'Elbe', 'Weichsel', 'B', 'easy', 'Die Donau teilt Budapest in die beiden Stadtteile Buda und Pest.'),
    ('Allgemeinwissen', 'Wie viele Bundesländer hat Deutschland?', '14', '15', '16', '17', 'C', 'easy', 'Deutschland besteht aus 16 Bundesländern, darunter drei Stadtstaaten.'),
    ('Allgemeinwissen', 'Welches Gemälde stammt von Edvard Munch?', 'Sternennacht', 'Der Schrei', 'Die Beständigkeit der Erinnerung', 'Das Mädchen mit dem Perlenohrgehänge', 'B', 'medium', 'Edvard Munch schuf das weltberühmte Gemälde „Der Schrei“ im Jahr 1893.'),
    ('Allgemeinwissen', 'In welchem Jahr fiel die Berliner Mauer?', '1987', '1988', '1989', '1990', 'C', 'hard', 'Die Berliner Mauer fiel in der Nacht vom 9. November 1989; die Wiedervereinigung folgte am 3. Oktober 1990.'),

    -- Film & Serien (5 Fragen)
    ('Film & Serien', 'Wie heißt der Zauberer mit der blitzförmigen Narbe auf der Stirn?', 'Frodo Beutlin', 'Harry Potter', 'Percy Jackson', 'Merlin', 'B', 'easy', 'Harry Potter erhielt seine Narbe als Baby bei der Begegnung mit Lord Voldemort.'),
    ('Film & Serien', 'Aus welchem Land stammt die Erfolgsserie „Haus des Geldes“?', 'Italien', 'Portugal', 'Spanien', 'Mexiko', 'C', 'easy', '„La Casa de Papel“ wurde in Spanien produziert und erschien 2017.'),
    ('Film & Serien', 'Welcher Film gewann 2020 als erster nicht-englischsprachiger Film den Oscar für den besten Film?', 'Roma', 'Parasite', 'Amour', 'Crouching Tiger', 'B', 'medium', 'Der südkoreanische Thriller „Parasite“ von Bong Joon-ho schrieb 2020 Oscar-Geschichte.'),
    ('Film & Serien', 'Wie heißt der fiktive Bundesstaat, in dem die Simpsons wohnen?', 'Springfield liegt in keinem eindeutig benannten Staat', 'Ohio', 'Kentucky', 'Oregon', 'A', 'medium', 'Die Serienmacher halten den genauen Bundesstaat absichtlich als Running Gag geheim.'),
    ('Film & Serien', 'Wer führte Regie bei dem Filmklassiker „Pulp Fiction“?', 'Martin Scorsese', 'Steven Spielberg', 'Quentin Tarantino', 'Christopher Nolan', 'C', 'hard', 'Quentin Tarantino veröffentlichte „Pulp Fiction“ 1994 und gewann dafür die Goldene Palme in Cannes.'),

    -- Wissenschaft (5 Fragen)
    ('Wissenschaft', 'Welches chemische Symbol hat Gold?', 'Ag', 'Go', 'Au', 'Gd', 'C', 'easy', 'Das Symbol Au leitet sich vom lateinischen Wort „aurum“ ab.'),
    ('Wissenschaft', 'Welcher Planet wird auch als „Roter Planet“ bezeichnet?', 'Venus', 'Mars', 'Jupiter', 'Merkur', 'B', 'easy', 'Eisenoxid (Rost) auf der Oberfläche verleiht dem Mars seine rötliche Farbe.'),
    ('Wissenschaft', 'Wie viele Knochen hat der erwachsene menschliche Körper ungefähr?', '106', '206', '306', '406', 'B', 'medium', 'Neugeborene haben rund 300 Knochen, von denen viele im Laufe des Lebens zu etwa 206 zusammenwachsen.'),
    ('Wissenschaft', 'Welches Gas macht den größten Teil der Erdatmosphäre aus?', 'Sauerstoff', 'Kohlendioxid', 'Stickstoff', 'Argon', 'C', 'medium', 'Rund 78 % der Erdatmosphäre bestehen aus Stickstoff, etwa 21 % aus Sauerstoff.'),
    ('Wissenschaft', 'Was beschreibt die Heisenbergsche Unschärferelation?', 'Lichtgeschwindigkeit im Vakuum', 'Unbestimmbarkeit von Ort und Impuls eines Teilchens', 'Ausdehnung des Universums', 'Zerfallszeit radioaktiver Isotope', 'B', 'hard', 'Ort und Impuls eines Quantenteilchens können nicht gleichzeitig beliebig genau gemessen werden.'),

    -- Alltag & Kurioses (5 Fragen)
    ('Alltag & Kurioses', 'Wie viele Minuten hat ein voller Tag?', '1.240', '1.440', '1.540', '1.600', 'B', 'easy', '24 Stunden × 60 Minuten ergeben genau 1.440 Minuten.'),
    ('Alltag & Kurioses', 'Welches Tier hat drei Herzen?', 'Oktopus', 'Delfin', 'Blauwal', 'Krokodil', 'A', 'medium', 'Oktopusse besitzen zwei Kiemenherzen und ein Hauptherz für den Körperkreislauf.'),
    ('Alltag & Kurioses', 'Welches Lebensmittel verdirbt bei trockener, luftdichter Lagerung praktisch nie?', 'Reiswein', 'Honig', 'Olivenöl', 'Kaffeebohnen', 'B', 'easy', 'Archäologen haben in ägyptischen Gräbern über 3.000 Jahre alten, noch essbaren Honig gefunden.'),
    ('Alltag & Kurioses', 'Warum sind Flugzeugfenster fast immer rundlich?', 'Wegen besserer Aussicht', 'Zur Vermeidung von Spannungsrissen in Ecken', 'Für geringeres Gewicht', 'Aus rein optischen Gründen', 'B', 'medium', 'Scharfe Ecken bündeln Druckspannung; abgerundete Fenster verteilen die Belastung in großer Höhe gleichmäßig.'),
    ('Alltag & Kurioses', 'Wie nennt man eine Gruppe von Flamingos im Englischen?', 'Flock', 'Flamboyance', 'Parade', 'Parliament', 'B', 'hard', 'Während Eulen ein „Parliament“ bilden, heißt eine Schar Flamingos treffenderweise „Flamboyance“.')
)
INSERT INTO public.questions (
  topic_id, question_text, option_a, option_b, option_c, option_d,
  correct_option, difficulty, explanation
)
SELECT
  t.id,
  sq.question_text,
  sq.option_a,
  sq.option_b,
  sq.option_c,
  sq.option_d,
  sq.correct_option,
  sq.difficulty,
  sq.explanation
FROM seed_questions sq
JOIN t ON t.name = sq.topic_name
WHERE NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.question_text = sq.question_text
);

-- Berechtigungen für RPC-Funktionen freigeben (anon + authenticated)
GRANT EXECUTE ON FUNCTION public.verify_group_code(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.register_player(TEXT, TEXT, TEXT, BOOLEAN) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.recover_player(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.list_players_public() TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_topics() TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_unplayed_questions(UUID, UUID, INTEGER) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_answer(UUID, UUID, TEXT, INTEGER, TEXT, UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_leaderboard(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.create_duel(UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.accept_duel(UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.withdraw_duel(UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.forfeit_duel(UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.list_user_duels(UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.start_duel_round(UUID, UUID, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_duel_round(UUID, UUID, INTEGER, JSONB) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.verify_admin_password(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_get_settings(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_update_group_code(TEXT, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_list_questions(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_upsert_question(TEXT, JSONB) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_delete_question(TEXT, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_toggle_topic(TEXT, UUID, BOOLEAN) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_bulk_import_questions(TEXT, JSONB) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_list_opt_in_users(TEXT) TO anon, authenticated;

CREATE OR REPLACE FUNCTION public.admin_list_users(p_admin_password TEXT)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_result JSONB;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
  INTO v_result
  FROM (
    SELECT
      u.id,
      u.name,
      u.email,
      u.email_opt_in,
      u.recovery_code,
      u.created_at,
      COALESCE((
        SELECT SUM(se.points)::BIGINT
        FROM public.score_events se
        WHERE se.user_id = u.id
      ), 0) AS total_points,
      COALESCE((
        SELECT COUNT(*)::BIGINT
        FROM public.user_question_history h
        WHERE h.user_id = u.id
      ), 0) AS answered_count
    FROM public.users u
    ORDER BY lower(u.name) ASC
  ) sub;

  RETURN v_result;
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_regenerate_recovery_code(
  p_admin_password TEXT,
  p_user_id UUID
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_new_code TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  v_new_code := public._generate_recovery_code();

  UPDATE public.users
  SET recovery_code = v_new_code
  WHERE id = p_user_id
  RETURNING * INTO v_user;

  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Spieler nicht gefunden.';
  END IF;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_user.recovery_code,
    'created_at', v_user.created_at
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_update_user_access(
  p_admin_password TEXT,
  p_user_id UUID,
  p_name TEXT,
  p_email TEXT DEFAULT NULL,
  p_email_opt_in BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_clean_name TEXT;
  v_clean_email TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  v_clean_name := trim(coalesce(p_name, ''));
  IF length(v_clean_name) < 2 OR length(v_clean_name) > 28 THEN
    RAISE EXCEPTION 'Der Spielername muss zwischen 2 und 28 Zeichen lang sein.';
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.users
    WHERE lower(name) = lower(v_clean_name) AND id <> p_user_id
  ) THEN
    RAISE EXCEPTION 'Dieser Spielername ist bereits vergeben.';
  END IF;

  v_clean_email := NULLIF(trim(coalesce(p_email, '')), '');

  UPDATE public.users
  SET name = v_clean_name,
      email = v_clean_email,
      email_opt_in = coalesce(p_email_opt_in, FALSE) AND v_clean_email IS NOT NULL
  WHERE id = p_user_id
  RETURNING * INTO v_user;

  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Spieler nicht gefunden.';
  END IF;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_user.recovery_code,
    'created_at', v_user.created_at
  );
END;
$$;

CREATE OR REPLACE FUNCTION public.admin_delete_user(
  p_admin_password TEXT,
  p_user_id UUID
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_deleted INTEGER;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  DELETE FROM public.users WHERE id = p_user_id;
  GET DIAGNOSTICS v_deleted = ROW_COUNT;

  IF v_deleted = 0 THEN
    RAISE EXCEPTION 'Spieler nicht gefunden.';
  END IF;

  RETURN TRUE;
END;
$$;

GRANT EXECUTE ON FUNCTION public.admin_list_users(TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_regenerate_recovery_code(TEXT, UUID) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_update_user_access(TEXT, UUID, TEXT, TEXT, BOOLEAN) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_delete_user(TEXT, UUID) TO anon, authenticated;

CREATE OR REPLACE FUNCTION public.update_player_name(
  p_user_id UUID,
  p_recovery_code TEXT,
  p_new_name TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_norm_code TEXT;
  v_clean_name TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  v_norm_code := upper(regexp_replace(coalesce(p_recovery_code, ''), '[^A-Za-z0-9]', '', 'g'));
  v_clean_name := trim(coalesce(p_new_name, ''));

  IF length(v_clean_name) < 2 OR length(v_clean_name) > 28 THEN
    RAISE EXCEPTION 'Der Spielername muss zwischen 2 und 28 Zeichen lang sein.';
  END IF;

  SELECT * INTO v_user
  FROM public.users
  WHERE id = p_user_id
    AND upper(replace(recovery_code, '-', '')) = v_norm_code;

  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Profil oder Wiederherstellungscode ungültig.';
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.users
    WHERE lower(name) = lower(v_clean_name) AND id <> p_user_id
  ) THEN
    RAISE EXCEPTION 'Dieser Spielername ist bereits vergeben. Bitte wähle einen anderen.';
  END IF;

  UPDATE public.users
  SET name = v_clean_name
  WHERE id = p_user_id
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_user.recovery_code,
    'created_at', v_user.created_at
  );
END;
$$;

GRANT EXECUTE ON FUNCTION public.update_player_name(UUID, TEXT, TEXT) TO anon, authenticated;

CREATE OR REPLACE FUNCTION public.admin_update_password(
  p_admin_password TEXT,
  p_new_password TEXT
)
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  IF p_new_password IS NULL OR length(trim(p_new_password)) < 8 THEN
    RAISE EXCEPTION 'Das neue Admin-Passwort muss mindestens 8 Zeichen lang sein.';
  END IF;

  IF p_new_password = p_admin_password THEN
    RAISE EXCEPTION 'Das neue Passwort muss sich vom aktuellen Passwort unterscheiden.';
  END IF;

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('admin_password_hash', crypt(p_new_password, gen_salt('bf')), NOW())
  ON CONFLICT (key) DO UPDATE
    SET value = EXCLUDED.value,
        updated_at = NOW();

  RETURN TRUE;
END;
$$;

GRANT EXECUTE ON FUNCTION public.admin_update_password(TEXT, TEXT) TO anon, authenticated;

CREATE OR REPLACE FUNCTION public.update_player_email(
  p_user_id UUID,
  p_recovery_code TEXT,
  p_email TEXT DEFAULT NULL,
  p_email_opt_in BOOLEAN DEFAULT FALSE
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_norm_code TEXT;
  v_clean_email TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  v_norm_code := upper(regexp_replace(coalesce(p_recovery_code, ''), '[^A-Za-z0-9]', '', 'g'));
  v_clean_email := NULLIF(trim(coalesce(p_email, '')), '');

  SELECT * INTO v_user
  FROM public.users
  WHERE id = p_user_id
    AND upper(replace(recovery_code, '-', '')) = v_norm_code;

  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Profil oder Wiederherstellungscode ungültig.';
  END IF;

  IF v_clean_email IS NOT NULL AND v_clean_email !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$' THEN
    RAISE EXCEPTION 'Bitte gib eine gültige E-Mail-Adresse ein.';
  END IF;

  UPDATE public.users
  SET email = v_clean_email,
      email_opt_in = CASE WHEN v_clean_email IS NULL THEN FALSE ELSE coalesce(p_email_opt_in, FALSE) END
  WHERE id = p_user_id
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_user.recovery_code,
    'created_at', v_user.created_at
  );
END;
$$;

GRANT EXECUTE ON FUNCTION public.update_player_email(UUID, TEXT, TEXT, BOOLEAN) TO anon, authenticated;
