-- =============================================================================
-- QUIZCIRCLE – KANONISCHES, GEHÄRTETES SUPABASE-SCHEMA (LIVE-ABZUG)
-- =============================================================================
-- Stand:    2026-12-31 (direkt aus dem migrierten Live-Katalog von Postgres 17
--           erzeugt – identisch mit Live = Basis-Schema + alle Migrationen).
-- Enthält:  • 20 Tabellen mit RLS aktiv & 0 direkten Tabellenrechten
--           • 69 Constraints (PK, UNIQUE, CHECK, FOREIGN KEY) & 23 Indizes
--           • 118 Funktionen (exakte pg_get_functiondef-Definitionen)
--           • Exakte REVOKE/GRANT-Rechte (0 PUBLIC-Execute, interne Helper
--             & Auth-Gateway-RPCs für anon/authenticated gesperrt)
--           • 3 RLS-Policies & 4 pg_cron-Jobs
--
-- Fresh-Deploy-Hinweis:
--   Dieses Schema enthält KEINE Klartext-Passwörter oder Geheimnisse.
--   Nach dem Ausführen müssen die initialen Hashes in `public.app_settings`
--   gesetzt werden (siehe Abschnitt 8 am Dateiende).
-- =============================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE EXTENSION IF NOT EXISTS pg_cron;

-- -----------------------------------------------------------------------------
-- 1. TABELLEN (inkl. PK, UNIQUE, CHECK)
-- -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS public.admin_sessions (
  token_hash text NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  expires_at timestamp with time zone NOT NULL,
  CONSTRAINT admin_sessions_pkey PRIMARY KEY (token_hash)
);

CREATE TABLE IF NOT EXISTS public.app_settings (
  key text NOT NULL,
  value text NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT app_settings_pkey PRIMARY KEY (key)
);

CREATE TABLE IF NOT EXISTS public.bot_daily_duel_log (
  duel_date date NOT NULL,
  duel_id uuid,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  target_user_id uuid NOT NULL,
  CONSTRAINT bot_daily_duel_log_pkey PRIMARY KEY (duel_date, target_user_id)
);

CREATE TABLE IF NOT EXISTS public.daily_challenge_attempts (
  challenge_date date NOT NULL,
  user_id uuid NOT NULL,
  answers_json jsonb DEFAULT '[]'::jsonb NOT NULL,
  correct_count integer DEFAULT 0 NOT NULL,
  points_earned integer DEFAULT 0 NOT NULL,
  streak_day integer DEFAULT 1 NOT NULL,
  bonus_awarded integer DEFAULT 0 NOT NULL,
  completed_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT daily_challenge_attempts_pkey PRIMARY KEY (challenge_date, user_id)
);

CREATE TABLE IF NOT EXISTS public.daily_challenges (
  challenge_date date NOT NULL,
  question_ids uuid[] NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT daily_challenges_pkey PRIMARY KEY (challenge_date)
);

CREATE TABLE IF NOT EXISTS public.daily_joker_awards (
  award_date date NOT NULL,
  user_id uuid NOT NULL,
  points bigint NOT NULL,
  awarded_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT daily_joker_awards_pkey PRIMARY KEY (award_date, user_id)
);

CREATE TABLE IF NOT EXISTS public.daily_joker_settlements (
  settled_date date NOT NULL,
  max_points bigint DEFAULT 0 NOT NULL,
  winner_count integer DEFAULT 0 NOT NULL,
  settled_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT daily_joker_settlements_pkey PRIMARY KEY (settled_date)
);

CREATE TABLE IF NOT EXISTS public.duel_reactions (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  duel_id uuid NOT NULL,
  sender_id uuid,
  reaction_key text NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT duel_reactions_pkey PRIMARY KEY (id),
  CONSTRAINT duel_reactions_reaction_key_check CHECK ((reaction_key = ANY (ARRAY['gg'::text, 'close'::text, 'rematch'::text, 'fairplay'::text, 'uff'::text, 'wow'::text])))
);

CREATE TABLE IF NOT EXISTS public.duels (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  challenger_id uuid,
  opponent_id uuid,
  status text DEFAULT 'active'::text NOT NULL,
  current_round integer DEFAULT 1 NOT NULL,
  current_turn_user_id uuid,
  challenger_score integer DEFAULT 0 NOT NULL,
  opponent_score integer DEFAULT 0 NOT NULL,
  rounds_json jsonb DEFAULT '[]'::jsonb NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  forfeited_by uuid,
  challenger_completed_at timestamp with time zone,
  opponent_completed_at timestamp with time zone,
  last_activity_at timestamp with time zone DEFAULT now() NOT NULL,
  close_announced_at timestamp with time zone,
  close_announced_by uuid,
  close_deadline_at timestamp with time zone,
  duel_mode text DEFAULT 'classic'::text NOT NULL,
  total_rounds integer DEFAULT 4 NOT NULL,
  questions_per_round integer DEFAULT 3 NOT NULL,
  difficulty text,
  is_open_challenge boolean DEFAULT false NOT NULL,
  open_topic_id uuid,
  open_topic_name text,
  open_expires_at timestamp with time zone,
  CONSTRAINT duels_pkey PRIMARY KEY (id),
  CONSTRAINT duels_difficulty_check CHECK (((difficulty IS NULL) OR (difficulty = ANY (ARRAY['easy'::text, 'medium'::text, 'hard'::text])))),
  CONSTRAINT duels_duel_mode_check CHECK ((duel_mode = ANY (ARRAY['classic'::text, 'custom'::text, 'random'::text, 'blitz'::text]))),
  CONSTRAINT duels_status_check CHECK ((status = ANY (ARRAY['pending'::text, 'active'::text, 'completed'::text, 'aborted'::text])))
);

CREATE TABLE IF NOT EXISTS public.feedback_items (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  user_id uuid,
  player_name text NOT NULL,
  category text DEFAULT 'wish'::text NOT NULL,
  message text NOT NULL,
  status text DEFAULT 'open'::text NOT NULL,
  priority text DEFAULT 'medium'::text NOT NULL,
  admin_note text,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT feedback_items_pkey PRIMARY KEY (id),
  CONSTRAINT feedback_items_category_check CHECK ((category = ANY (ARRAY['wish'::text, 'improvement'::text, 'bug'::text, 'question'::text]))),
  CONSTRAINT feedback_items_message_check CHECK (((char_length(TRIM(BOTH FROM message)) >= 3) AND (char_length(message) <= 1000))),
  CONSTRAINT feedback_items_priority_check CHECK ((priority = ANY (ARRAY['low'::text, 'medium'::text, 'high'::text]))),
  CONSTRAINT feedback_items_status_check CHECK ((status = ANY (ARRAY['open'::text, 'done'::text])))
);

CREATE TABLE IF NOT EXISTS public.player_hearts (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  sender_id uuid,
  sender_name text NOT NULL,
  recipient_id uuid NOT NULL,
  message text,
  duel_id uuid,
  is_read boolean DEFAULT false NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT player_hearts_pkey PRIMARY KEY (id),
  CONSTRAINT player_hearts_message_check CHECK (((message IS NULL) OR (char_length(message) <= 200)))
);

CREATE TABLE IF NOT EXISTS public.poll_votes (
  poll_id uuid NOT NULL,
  user_id uuid NOT NULL,
  option_index integer NOT NULL,
  voted_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT poll_votes_pkey PRIMARY KEY (poll_id, user_id, option_index),
  CONSTRAINT poll_votes_option_index_check CHECK (((option_index >= 0) AND (option_index < 6)))
);

CREATE TABLE IF NOT EXISTS public.polls (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  question text NOT NULL,
  options jsonb NOT NULL,
  allow_multiple boolean DEFAULT false NOT NULL,
  hide_results_until_voted boolean DEFAULT false NOT NULL,
  is_open boolean DEFAULT true NOT NULL,
  ends_at timestamp with time zone,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT polls_pkey PRIMARY KEY (id),
  CONSTRAINT polls_options_check CHECK (((jsonb_typeof(options) = 'array'::text) AND ((jsonb_array_length(options) >= 2) AND (jsonb_array_length(options) <= 6)))),
  CONSTRAINT polls_question_check CHECK (((char_length(TRIM(BOTH FROM question)) >= 3) AND (char_length(TRIM(BOTH FROM question)) <= 220)))
);

CREATE TABLE IF NOT EXISTS public.question_attempts (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  user_id uuid NOT NULL,
  question_id uuid NOT NULL,
  duel_id uuid,
  mode text DEFAULT 'single'::text NOT NULL,
  issued_at timestamp with time zone DEFAULT now() NOT NULL,
  answered_at timestamp with time zone,
  elapsed_ms_server integer,
  time_joker_used boolean DEFAULT false NOT NULL,
  selected_option text,
  CONSTRAINT question_attempts_pkey PRIMARY KEY (id),
  CONSTRAINT question_attempts_selected_option_check CHECK (((selected_option IS NULL) OR (selected_option = ANY (ARRAY[''::text, 'A'::text, 'B'::text, 'C'::text, 'D'::text]))))
);

CREATE TABLE IF NOT EXISTS public.questions (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  topic_id uuid NOT NULL,
  question_text text NOT NULL,
  option_a text NOT NULL,
  option_b text NOT NULL,
  option_c text NOT NULL,
  option_d text NOT NULL,
  correct_option character(1) NOT NULL,
  difficulty text NOT NULL,
  explanation text,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT questions_pkey PRIMARY KEY (id),
  CONSTRAINT questions_correct_option_check CHECK ((correct_option = ANY (ARRAY['A'::bpchar, 'B'::bpchar, 'C'::bpchar, 'D'::bpchar]))),
  CONSTRAINT questions_difficulty_check CHECK ((difficulty = ANY (ARRAY['easy'::text, 'medium'::text, 'hard'::text])))
);

CREATE TABLE IF NOT EXISTS public.rate_limits (
  bucket text NOT NULL,
  failed_attempts integer DEFAULT 0 NOT NULL,
  window_started_at timestamp with time zone DEFAULT now() NOT NULL,
  locked_until timestamp with time zone,
  updated_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT rate_limits_pkey PRIMARY KEY (bucket)
);

CREATE TABLE IF NOT EXISTS public.score_events (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  user_id uuid NOT NULL,
  points integer NOT NULL,
  mode text NOT NULL,
  topic_id uuid,
  earned_at timestamp with time zone DEFAULT now() NOT NULL,
  duel_id uuid,
  CONSTRAINT score_events_pkey PRIMARY KEY (id),
  CONSTRAINT score_events_mode_check CHECK ((mode = ANY (ARRAY['single'::text, 'mixed'::text, 'mixed_8'::text, 'duel_bonus'::text, 'streak_bonus'::text, 'daily'::text, 'daily_bonus'::text])))
);

CREATE TABLE IF NOT EXISTS public.topics (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  name text NOT NULL,
  is_active boolean DEFAULT true NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  is_special boolean DEFAULT false NOT NULL,
  CONSTRAINT topics_pkey PRIMARY KEY (id),
  CONSTRAINT topics_name_key UNIQUE (name)
);

CREATE TABLE IF NOT EXISTS public.user_question_history (
  user_id uuid NOT NULL,
  question_id uuid NOT NULL,
  is_correct boolean NOT NULL,
  answered_at timestamp with time zone DEFAULT now() NOT NULL,
  CONSTRAINT user_question_history_pkey PRIMARY KEY (user_id, question_id)
);

CREATE TABLE IF NOT EXISTS public.users (
  id uuid DEFAULT gen_random_uuid() NOT NULL,
  name text NOT NULL,
  email text,
  email_opt_in boolean DEFAULT false NOT NULL,
  created_at timestamp with time zone DEFAULT now() NOT NULL,
  invited_by uuid,
  last_active_at timestamp with time zone DEFAULT now() NOT NULL,
  mixed_streak_current integer DEFAULT 0 NOT NULL,
  mixed_streak_points integer DEFAULT 0 NOT NULL,
  mixed_streak_best integer DEFAULT 0 NOT NULL,
  mixed_streak_count integer DEFAULT 0 NOT NULL,
  recovery_code_hash text NOT NULL,
  time_jokers integer DEFAULT 0 NOT NULL,
  is_bot boolean DEFAULT false NOT NULL,
  show_in_activity_feed boolean DEFAULT true NOT NULL,
  activity_feed_kinds text[] DEFAULT ARRAY['duel_completed'::text, 'daily_completed'::text, 'joker_won'::text, 'duel_reaction'::text] NOT NULL,
  CONSTRAINT users_pkey PRIMARY KEY (id),
  CONSTRAINT users_name_key UNIQUE (name),
  CONSTRAINT users_time_jokers_range CHECK (((time_jokers >= 0) AND (time_jokers <= 10)))
);

-- -----------------------------------------------------------------------------
-- 2. FOREIGN-KEY-CONSTRAINTS
-- -----------------------------------------------------------------------------

ALTER TABLE public.bot_daily_duel_log
  ADD CONSTRAINT bot_daily_duel_log_duel_id_fkey FOREIGN KEY (duel_id) REFERENCES duels(id) ON DELETE SET NULL;
ALTER TABLE public.bot_daily_duel_log
  ADD CONSTRAINT bot_daily_duel_log_target_user_id_fkey FOREIGN KEY (target_user_id) REFERENCES users(id) ON DELETE CASCADE;
ALTER TABLE public.daily_challenge_attempts
  ADD CONSTRAINT daily_challenge_attempts_challenge_date_fkey FOREIGN KEY (challenge_date) REFERENCES daily_challenges(challenge_date) ON DELETE CASCADE;
ALTER TABLE public.daily_challenge_attempts
  ADD CONSTRAINT daily_challenge_attempts_user_id_fkey FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE;
ALTER TABLE public.daily_joker_awards
  ADD CONSTRAINT daily_joker_awards_award_date_fkey FOREIGN KEY (award_date) REFERENCES daily_joker_settlements(settled_date) ON DELETE CASCADE;
ALTER TABLE public.daily_joker_awards
  ADD CONSTRAINT daily_joker_awards_user_id_fkey FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE;
ALTER TABLE public.duel_reactions
  ADD CONSTRAINT duel_reactions_duel_id_fkey FOREIGN KEY (duel_id) REFERENCES duels(id) ON DELETE CASCADE;
ALTER TABLE public.duel_reactions
  ADD CONSTRAINT duel_reactions_sender_id_fkey FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE public.duels
  ADD CONSTRAINT duels_challenger_id_fkey FOREIGN KEY (challenger_id) REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE public.duels
  ADD CONSTRAINT duels_close_announced_by_fkey FOREIGN KEY (close_announced_by) REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE public.duels
  ADD CONSTRAINT duels_current_turn_user_id_fkey FOREIGN KEY (current_turn_user_id) REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE public.duels
  ADD CONSTRAINT duels_forfeited_by_fkey FOREIGN KEY (forfeited_by) REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE public.duels
  ADD CONSTRAINT duels_open_topic_id_fkey FOREIGN KEY (open_topic_id) REFERENCES topics(id) ON DELETE SET NULL;
ALTER TABLE public.duels
  ADD CONSTRAINT duels_opponent_id_fkey FOREIGN KEY (opponent_id) REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE public.feedback_items
  ADD CONSTRAINT feedback_items_user_id_fkey FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE public.player_hearts
  ADD CONSTRAINT player_hearts_duel_id_fkey FOREIGN KEY (duel_id) REFERENCES duels(id) ON DELETE SET NULL;
ALTER TABLE public.player_hearts
  ADD CONSTRAINT player_hearts_recipient_id_fkey FOREIGN KEY (recipient_id) REFERENCES users(id) ON DELETE CASCADE;
ALTER TABLE public.player_hearts
  ADD CONSTRAINT player_hearts_sender_id_fkey FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE SET NULL;
ALTER TABLE public.poll_votes
  ADD CONSTRAINT poll_votes_poll_id_fkey FOREIGN KEY (poll_id) REFERENCES polls(id) ON DELETE CASCADE;
ALTER TABLE public.poll_votes
  ADD CONSTRAINT poll_votes_user_id_fkey FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE;
ALTER TABLE public.question_attempts
  ADD CONSTRAINT question_attempts_duel_id_fkey FOREIGN KEY (duel_id) REFERENCES duels(id) ON DELETE CASCADE;
ALTER TABLE public.question_attempts
  ADD CONSTRAINT question_attempts_question_id_fkey FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE;
ALTER TABLE public.question_attempts
  ADD CONSTRAINT question_attempts_user_id_fkey FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE;
ALTER TABLE public.questions
  ADD CONSTRAINT questions_topic_id_fkey FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE;
ALTER TABLE public.score_events
  ADD CONSTRAINT score_events_duel_id_fkey FOREIGN KEY (duel_id) REFERENCES duels(id) ON DELETE SET NULL;
ALTER TABLE public.score_events
  ADD CONSTRAINT score_events_topic_id_fkey FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE SET NULL;
ALTER TABLE public.score_events
  ADD CONSTRAINT score_events_user_id_fkey FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE;
ALTER TABLE public.user_question_history
  ADD CONSTRAINT user_question_history_question_id_fkey FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE;
ALTER TABLE public.user_question_history
  ADD CONSTRAINT user_question_history_user_id_fkey FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE;
ALTER TABLE public.users
  ADD CONSTRAINT users_invited_by_fkey FOREIGN KEY (invited_by) REFERENCES users(id) ON DELETE SET NULL;

-- -----------------------------------------------------------------------------
-- 3. INDIZES
-- -----------------------------------------------------------------------------

CREATE INDEX IF NOT EXISTS duel_reactions_created_at_idx ON public.duel_reactions USING btree (created_at DESC);
CREATE UNIQUE INDEX IF NOT EXISTS duel_reactions_duel_sender_idx ON public.duel_reactions USING btree (duel_id, sender_id) WHERE (sender_id IS NOT NULL);
CREATE INDEX IF NOT EXISTS duels_open_challenge_idx ON public.duels USING btree (open_expires_at) WHERE ((is_open_challenge = true) AND (opponent_id IS NULL) AND (status = 'active'::text));
CREATE INDEX IF NOT EXISTS idx_duels_challenger ON public.duels USING btree (challenger_id, status);
CREATE INDEX IF NOT EXISTS idx_duels_opponent ON public.duels USING btree (opponent_id, status);
CREATE INDEX IF NOT EXISTS idx_duels_turn ON public.duels USING btree (current_turn_user_id, status);
CREATE INDEX IF NOT EXISTS idx_feedback_items_status_prio ON public.feedback_items USING btree (status, priority, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_player_hearts_recipient ON public.player_hearts USING btree (recipient_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_player_hearts_sender_recipient_day ON public.player_hearts USING btree (sender_id, recipient_id, created_at DESC);
CREATE INDEX IF NOT EXISTS poll_votes_poll_id_idx ON public.poll_votes USING btree (poll_id);
CREATE INDEX IF NOT EXISTS poll_votes_user_id_idx ON public.poll_votes USING btree (user_id);
CREATE INDEX IF NOT EXISTS idx_question_attempts_lookup ON public.question_attempts USING btree (user_id, question_id, duel_id, issued_at DESC);
CREATE UNIQUE INDEX IF NOT EXISTS uq_question_attempts_duel_open ON public.question_attempts USING btree (user_id, question_id, duel_id) WHERE ((duel_id IS NOT NULL) AND (answered_at IS NULL));
CREATE UNIQUE INDEX IF NOT EXISTS uq_question_attempts_solo_open ON public.question_attempts USING btree (user_id, question_id) WHERE ((duel_id IS NULL) AND (answered_at IS NULL));
CREATE INDEX IF NOT EXISTS idx_questions_difficulty ON public.questions USING btree (difficulty);
CREATE INDEX IF NOT EXISTS idx_questions_topic_id ON public.questions USING btree (topic_id);
CREATE INDEX IF NOT EXISTS idx_score_events_duel_user ON public.score_events USING btree (duel_id, user_id);
CREATE INDEX IF NOT EXISTS idx_score_events_earned ON public.score_events USING btree (earned_at DESC);
CREATE INDEX IF NOT EXISTS idx_score_events_user_earned ON public.score_events USING btree (user_id, earned_at DESC);
CREATE UNIQUE INDEX IF NOT EXISTS uq_score_events_duel_bonus ON public.score_events USING btree (duel_id) WHERE ((mode = 'duel_bonus'::text) AND (duel_id IS NOT NULL));
CREATE INDEX IF NOT EXISTS idx_history_user_answered ON public.user_question_history USING btree (user_id, answered_at DESC);
CREATE INDEX IF NOT EXISTS idx_users_invited_by ON public.users USING btree (invited_by);
CREATE UNIQUE INDEX IF NOT EXISTS uq_users_recovery_code_hash ON public.users USING btree (recovery_code_hash);

-- -----------------------------------------------------------------------------
-- 4. ROW LEVEL SECURITY (RLS) & TABELLENRECHTE
-- -----------------------------------------------------------------------------
-- Alle Tabellen haben RLS aktiviert und 0 direkte Rechte für PUBLIC, anon und
-- authenticated. Sämtliche Zugriffe laufen über gehärtete SECURITY-DEFINER-RPCs.

ALTER TABLE public.admin_sessions ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.admin_sessions FROM PUBLIC, anon, authenticated;
ALTER TABLE public.app_settings ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.app_settings FROM PUBLIC, anon, authenticated;
ALTER TABLE public.bot_daily_duel_log ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.bot_daily_duel_log FROM PUBLIC, anon, authenticated;
ALTER TABLE public.daily_challenge_attempts ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.daily_challenge_attempts FROM PUBLIC, anon, authenticated;
ALTER TABLE public.daily_challenges ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.daily_challenges FROM PUBLIC, anon, authenticated;
ALTER TABLE public.daily_joker_awards ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.daily_joker_awards FROM PUBLIC, anon, authenticated;
ALTER TABLE public.daily_joker_settlements ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.daily_joker_settlements FROM PUBLIC, anon, authenticated;
ALTER TABLE public.duel_reactions ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.duel_reactions FROM PUBLIC, anon, authenticated;
ALTER TABLE public.duels ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.duels FROM PUBLIC, anon, authenticated;
ALTER TABLE public.feedback_items ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.feedback_items FROM PUBLIC, anon, authenticated;
ALTER TABLE public.player_hearts ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.player_hearts FROM PUBLIC, anon, authenticated;
ALTER TABLE public.poll_votes ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.poll_votes FROM PUBLIC, anon, authenticated;
ALTER TABLE public.polls ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.polls FROM PUBLIC, anon, authenticated;
ALTER TABLE public.question_attempts ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.question_attempts FROM PUBLIC, anon, authenticated;
ALTER TABLE public.questions ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.questions FROM PUBLIC, anon, authenticated;
ALTER TABLE public.rate_limits ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.rate_limits FROM PUBLIC, anon, authenticated;
ALTER TABLE public.score_events ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.score_events FROM PUBLIC, anon, authenticated;
ALTER TABLE public.topics ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.topics FROM PUBLIC, anon, authenticated;
ALTER TABLE public.user_question_history ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.user_question_history FROM PUBLIC, anon, authenticated;
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.users FROM PUBLIC, anon, authenticated;

DROP POLICY IF EXISTS feedback_no_direct_access ON public.feedback_items;
CREATE POLICY feedback_no_direct_access ON public.feedback_items FOR ALL TO PUBLIC USING (false) WITH CHECK (false);
DROP POLICY IF EXISTS hearts_no_direct_access ON public.player_hearts;
CREATE POLICY hearts_no_direct_access ON public.player_hearts FOR ALL TO PUBLIC USING (false) WITH CHECK (false);
DROP POLICY IF EXISTS topics_public_read ON public.topics;
CREATE POLICY topics_public_read ON public.topics FOR SELECT TO anon, authenticated USING (is_active = true);

-- -----------------------------------------------------------------------------
-- 5. FUNKTIONEN & EXAKTE EXECUTE-RECHTE (pg_get_functiondef)
-- -----------------------------------------------------------------------------
-- Hinweis: Funktionen mit anon_exec=false (z. B. interne _*-Helfer und
-- Auth-Gateway-RPCs wie register_or_login, login_by_recovery,
-- verify_admin_password, delete_account) sind nur für service_role / postgres
-- ausführbar.

-- public._assert_admin(p_admin_password text)
CREATE OR REPLACE FUNCTION public._assert_admin(p_admin_password text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_token_hash TEXT;
  v_valid BOOLEAN := FALSE;
BEGIN
  IF p_admin_password IS NULL OR length(p_admin_password) < 32 OR length(p_admin_password) > 128 THEN
    RAISE EXCEPTION 'Admin-Sitzung abgelaufen oder ungültig. Bitte melde dich erneut an.' USING ERRCODE = '28000';
  END IF;

  v_token_hash := public._hash_session_token(p_admin_password);

  SELECT EXISTS (
    SELECT 1 FROM public.admin_sessions
    WHERE token_hash = v_token_hash
      AND expires_at > NOW()
  ) INTO v_valid;

  IF NOT v_valid THEN
    RAISE EXCEPTION 'Admin-Sitzung abgelaufen oder ungültig. Bitte melde dich erneut an.' USING ERRCODE = '28000';
  END IF;
END;
$function$;
REVOKE ALL ON FUNCTION public._assert_admin(p_admin_password text) FROM PUBLIC, anon, authenticated;

-- public._assert_player(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public._assert_player(p_user_id uuid, p_recovery_code text)
 RETURNS users
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_norm TEXT := public._normalize_recovery_code(p_recovery_code);
  v_hash TEXT;
BEGIN
  IF p_user_id IS NULL OR length(v_norm) NOT IN (8, 12) THEN
    RAISE EXCEPTION 'Authentifizierung fehlgeschlagen: Bitte erneut anmelden.';
  END IF;

  v_hash := public._hash_recovery_code(v_norm);

  SELECT * INTO v_user
  FROM public.users
  WHERE id = p_user_id
    AND recovery_code_hash = v_hash;

  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Authentifizierung fehlgeschlagen: Ungültiger Wiederherstellungscode.';
  END IF;

  RETURN v_user;
END;
$function$;
REVOKE ALL ON FUNCTION public._assert_player(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;

-- public._build_poll_json(p_poll polls, p_user_id uuid, p_is_admin boolean)
CREATE OR REPLACE FUNCTION public._build_poll_json(p_poll polls, p_user_id uuid, p_is_admin boolean DEFAULT false)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_opt_count integer := jsonb_array_length(p_poll.options);
  v_my_votes jsonb := '[]'::jsonb;
  v_has_voted boolean := FALSE;
  v_effectively_open boolean := p_poll.is_open AND (p_poll.ends_at IS NULL OR p_poll.ends_at > NOW());
  v_hide_counts boolean := FALSE;
  v_total_voters integer := 0;
  v_total_votes integer := 0;
  v_counts jsonb := '[]'::jsonb;
BEGIN
  IF p_user_id IS NOT NULL THEN
    SELECT COALESCE(jsonb_agg(pv.option_index ORDER BY pv.option_index), '[]'::jsonb)
    INTO v_my_votes
    FROM public.poll_votes pv
    WHERE pv.poll_id = p_poll.id
      AND pv.user_id = p_user_id;
    v_has_voted := (jsonb_array_length(v_my_votes) > 0);
  END IF;

  SELECT
    COUNT(DISTINCT pv.user_id)::int,
    COUNT(*)::int
  INTO v_total_voters, v_total_votes
  FROM public.poll_votes pv
  WHERE pv.poll_id = p_poll.id;

  v_hide_counts := (NOT p_is_admin)
    AND p_poll.hide_results_until_voted
    AND v_effectively_open
    AND (NOT v_has_voted);

  IF v_hide_counts THEN
    SELECT COALESCE(jsonb_agg(0 ORDER BY idx), '[]'::jsonb)
    INTO v_counts
    FROM generate_series(0, v_opt_count - 1) AS idx;
  ELSE
    SELECT COALESCE(
      jsonb_agg(
        COALESCE((
          SELECT COUNT(*)::int
          FROM public.poll_votes pv
          WHERE pv.poll_id = p_poll.id AND pv.option_index = idx
        ), 0)
        ORDER BY idx
      ),
      '[]'::jsonb
    )
    INTO v_counts
    FROM generate_series(0, v_opt_count - 1) AS idx;
  END IF;

  RETURN jsonb_build_object(
    'id', p_poll.id,
    'question', p_poll.question,
    'options', p_poll.options,
    'allow_multiple', p_poll.allow_multiple,
    'hide_results_until_voted', p_poll.hide_results_until_voted,
    'is_open', v_effectively_open,
    'is_open_flag', p_poll.is_open,
    'ends_at', p_poll.ends_at,
    'created_at', p_poll.created_at,
    'my_votes', v_my_votes,
    'total_voters', v_total_voters,
    'total_votes', v_total_votes,
    'results_hidden', v_hide_counts,
    'counts', v_counts
  );
END;
$function$;
REVOKE ALL ON FUNCTION public._build_poll_json(p_poll polls, p_user_id uuid, p_is_admin boolean) FROM PUBLIC, anon, authenticated;

-- public._check_rate_limit(p_bucket text)
CREATE OR REPLACE FUNCTION public._check_rate_limit(p_bucket text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_msg TEXT;
BEGIN
  v_msg := public._get_rate_limit_message(p_bucket);
  IF v_msg IS NOT NULL THEN
    RAISE EXCEPTION '%', v_msg USING ERRCODE = '28000';
  END IF;
END;
$function$;
REVOKE ALL ON FUNCTION public._check_rate_limit(p_bucket text) FROM PUBLIC, anon, authenticated;

-- public._cleanup_privacy_and_rate_limits()
CREATE OR REPLACE FUNCTION public._cleanup_privacy_and_rate_limits()
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_inquiries_deleted INTEGER := 0;
  v_rate_limits_deleted INTEGER := 0;
BEGIN
  -- 1. Abgeschlossene Datenschutzanfragen nach 30 Tagen automatisch löschen
  DELETE FROM public.feedback_items
  WHERE player_name LIKE '[Datenschutz] %'
    AND status = 'done'
    AND updated_at <= (NOW() - INTERVAL '30 days');

  GET DIAGNOSTICS v_inquiries_deleted = ROW_COUNT;

  -- 2. Abgelaufene Rate-Limit-Einträge (pseudonymisierte IP-Hashes) nach 24 Stunden löschen
  DELETE FROM public.rate_limits
  WHERE updated_at <= (NOW() - INTERVAL '24 hours')
    AND (locked_until IS NULL OR locked_until <= NOW());

  GET DIAGNOSTICS v_rate_limits_deleted = ROW_COUNT;

  RETURN jsonb_build_object(
    'privacy_inquiries_deleted', v_inquiries_deleted,
    'rate_limits_deleted', v_rate_limits_deleted
  );
END;
$function$;
REVOKE ALL ON FUNCTION public._cleanup_privacy_and_rate_limits() FROM PUBLIC, anon, authenticated;

-- public._clear_rate_limit(p_bucket text)
CREATE OR REPLACE FUNCTION public._clear_rate_limit(p_bucket text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  DELETE FROM public.rate_limits WHERE bucket = p_bucket;
END;
$function$;
REVOKE ALL ON FUNCTION public._clear_rate_limit(p_bucket text) FROM PUBLIC, anon, authenticated;

-- public._difficulty_points(p_difficulty text)
CREATE OR REPLACE FUNCTION public._difficulty_points(p_difficulty text)
 RETURNS integer
 LANGUAGE sql
 IMMUTABLE
 SET search_path TO 'public', 'extensions'
AS $function$
  SELECT CASE p_difficulty
    WHEN 'easy' THEN 10
    WHEN 'medium' THEN 20
    WHEN 'hard' THEN 30
    ELSE 10
  END;
$function$;
REVOKE ALL ON FUNCTION public._difficulty_points(p_difficulty text) FROM PUBLIC, anon, authenticated;

-- public._duel_player_next_round(p_duel duels, p_user_id uuid)
CREATE OR REPLACE FUNCTION public._duel_player_next_round(p_duel duels, p_user_id uuid)
 RETURNS integer
 LANGUAGE plpgsql
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_total INTEGER := coalesce(p_duel.total_rounds, 4);
  v_is_challenger BOOLEAN;
  v_r INTEGER;
  v_round JSONB;
  v_ans JSONB;
BEGIN
  IF p_user_id IS NULL THEN
    RETURN NULL;
  END IF;

  v_is_challenger := (p_user_id = p_duel.challenger_id);

  FOR v_r IN 1..v_total LOOP
    SELECT elem INTO v_round
    FROM jsonb_array_elements(coalesce(p_duel.rounds_json, '[]'::jsonb)) elem
    WHERE (elem->>'round_number')::int = v_r
    LIMIT 1;

    IF v_round IS NULL THEN
      RETURN v_r;
    END IF;

    v_ans := CASE WHEN v_is_challenger THEN v_round->'challenger_answers' ELSE v_round->'opponent_answers' END;
    IF v_ans IS NULL OR jsonb_typeof(v_ans) <> 'array' THEN
      RETURN v_r;
    END IF;
  END LOOP;

  RETURN NULL;
END;
$function$;
REVOKE ALL ON FUNCTION public._duel_player_next_round(p_duel duels, p_user_id uuid) FROM PUBLIC, anon, authenticated;

-- public._format_recovery_code(p_code text)
CREATE OR REPLACE FUNCTION public._format_recovery_code(p_code text)
 RETURNS text
 LANGUAGE plpgsql
 IMMUTABLE
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_norm TEXT := public._normalize_recovery_code(p_code);
BEGIN
  IF length(v_norm) = 12 THEN
    RETURN substr(v_norm, 1, 4) || '-' || substr(v_norm, 5, 4) || '-' || substr(v_norm, 9, 4);
  ELSIF length(v_norm) = 8 THEN
    RETURN substr(v_norm, 1, 4) || '-' || substr(v_norm, 5, 4);
  END IF;
  RETURN upper(trim(coalesce(p_code, '')));
END;
$function$;
REVOKE ALL ON FUNCTION public._format_recovery_code(p_code text) FROM PUBLIC, anon, authenticated;

-- public._generate_recovery_code()
CREATE OR REPLACE FUNCTION public._generate_recovery_code()
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_chars TEXT := 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  v_code TEXT;
  v_hash TEXT;
  v_exists BOOLEAN;
  i INTEGER;
  v_bytes BYTEA;
BEGIN
  LOOP
    v_bytes := gen_random_bytes(12);
    v_code := '';
    FOR i IN 0..11 LOOP
      v_code := v_code || substr(v_chars, (get_byte(v_bytes, i) % 32) + 1, 1);
      IF i = 3 OR i = 7 THEN
        v_code := v_code || '-';
      END IF;
    END LOOP;

    v_hash := public._hash_recovery_code(v_code);
    SELECT EXISTS(SELECT 1 FROM public.users WHERE recovery_code_hash = v_hash) INTO v_exists;
    EXIT WHEN NOT v_exists;
  END LOOP;

  RETURN v_code;
END;
$function$;
REVOKE ALL ON FUNCTION public._generate_recovery_code() FROM PUBLIC, anon, authenticated;

-- public._get_or_create_daily_challenge(p_date date)
CREATE OR REPLACE FUNCTION public._get_or_create_daily_challenge(p_date date)
 RETURNS daily_challenges
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_row public.daily_challenges%ROWTYPE;
  v_recent_qids UUID[];
  v_picked UUID[] := ARRAY[]::UUID[];
  v_extra UUID[];
BEGIN
  SELECT * INTO v_row
  FROM public.daily_challenges
  WHERE challenge_date = p_date;

  IF v_row.challenge_date IS NOT NULL THEN
    RETURN v_row;
  END IF;

  -- Fragen der letzten 30 Tage nach Möglichkeit vermeiden
  SELECT coalesce(array_agg(DISTINCT qid), ARRAY[]::UUID[])
  INTO v_recent_qids
  FROM public.daily_challenges dc, unnest(dc.question_ids) AS qid
  WHERE dc.challenge_date >= (p_date - INTERVAL '30 days')::date;

  -- 2× leicht
  SELECT coalesce(array_agg(id), ARRAY[]::UUID[]) INTO v_extra
  FROM (
    SELECT q.id
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND coalesce(t.is_special, FALSE) = FALSE
      AND q.difficulty = 'easy'
      AND NOT (q.id = ANY(v_recent_qids))
    ORDER BY random()
    LIMIT 2
  ) s;
  v_picked := v_picked || v_extra;

  -- 2× mittel
  SELECT coalesce(array_agg(id), ARRAY[]::UUID[]) INTO v_extra
  FROM (
    SELECT q.id
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND coalesce(t.is_special, FALSE) = FALSE
      AND q.difficulty = 'medium'
      AND NOT (q.id = ANY(v_recent_qids))
      AND NOT (q.id = ANY(v_picked))
    ORDER BY random()
    LIMIT 2
  ) s;
  v_picked := v_picked || v_extra;

  -- 1× schwer
  SELECT coalesce(array_agg(id), ARRAY[]::UUID[]) INTO v_extra
  FROM (
    SELECT q.id
    FROM public.questions q
    JOIN public.topics t ON t.id = q.topic_id
    WHERE t.is_active = TRUE
      AND coalesce(t.is_special, FALSE) = FALSE
      AND q.difficulty = 'hard'
      AND NOT (q.id = ANY(v_recent_qids))
      AND NOT (q.id = ANY(v_picked))
    ORDER BY random()
    LIMIT 1
  ) s;
  v_picked := v_picked || v_extra;

  -- Fallback: falls weniger als 5 gefunden wurden, mit beliebigen Standardfragen auffüllen
  IF coalesce(array_length(v_picked, 1), 0) < 5 THEN
    SELECT coalesce(array_agg(id), ARRAY[]::UUID[]) INTO v_extra
    FROM (
      SELECT q.id
      FROM public.questions q
      JOIN public.topics t ON t.id = q.topic_id
      WHERE t.is_active = TRUE
        AND coalesce(t.is_special, FALSE) = FALSE
        AND NOT (q.id = ANY(v_picked))
      ORDER BY random()
      LIMIT (5 - coalesce(array_length(v_picked, 1), 0))
    ) s;
    v_picked := v_picked || v_extra;
  END IF;

  INSERT INTO public.daily_challenges (challenge_date, question_ids)
  VALUES (p_date, v_picked)
  ON CONFLICT (challenge_date) DO NOTHING;

  SELECT * INTO v_row
  FROM public.daily_challenges
  WHERE challenge_date = p_date;

  RETURN v_row;
END;
$function$;
REVOKE ALL ON FUNCTION public._get_or_create_daily_challenge(p_date date) FROM PUBLIC, anon, authenticated;

-- public._get_rate_limit_message(p_bucket text)
CREATE OR REPLACE FUNCTION public._get_rate_limit_message(p_bucket text)
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_locked_until TIMESTAMPTZ;
  v_wait_min INTEGER;
BEGIN
  SELECT locked_until INTO v_locked_until
  FROM public.rate_limits
  WHERE bucket = p_bucket;

  IF v_locked_until IS NOT NULL AND v_locked_until > NOW() THEN
    v_wait_min := GREATEST(1, CEIL(EXTRACT(EPOCH FROM (v_locked_until - NOW())) / 60.0)::int);
    RETURN format('Zu viele Fehlversuche. Bitte warte %s Minute(n) und versuche es erneut.', v_wait_min);
  END IF;

  RETURN NULL;
END;
$function$;
REVOKE ALL ON FUNCTION public._get_rate_limit_message(p_bucket text) FROM PUBLIC, anon, authenticated;

-- public._hash_recovery_code(p_code text)
CREATE OR REPLACE FUNCTION public._hash_recovery_code(p_code text)
 RETURNS text
 LANGUAGE sql
 IMMUTABLE SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
  SELECT encode(digest('qc-rc-v1:' || public._normalize_recovery_code(p_code), 'sha256'), 'hex');
$function$;
REVOKE ALL ON FUNCTION public._hash_recovery_code(p_code text) FROM PUBLIC, anon, authenticated;

-- public._hash_session_token(p_token text)
CREATE OR REPLACE FUNCTION public._hash_session_token(p_token text)
 RETURNS text
 LANGUAGE sql
 IMMUTABLE SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
  SELECT encode(digest('qc-admin-sess-v1:' || coalesce(p_token, ''), 'sha256'), 'hex');
$function$;
REVOKE ALL ON FUNCTION public._hash_session_token(p_token text) FROM PUBLIC, anon, authenticated;

-- public._normalize_recovery_code(p_code text)
CREATE OR REPLACE FUNCTION public._normalize_recovery_code(p_code text)
 RETURNS text
 LANGUAGE sql
 IMMUTABLE
 SET search_path TO 'public', 'extensions'
AS $function$
  SELECT upper(regexp_replace(coalesce(p_code, ''), '[^A-Za-z0-9]', '', 'g'));
$function$;
REVOKE ALL ON FUNCTION public._normalize_recovery_code(p_code text) FROM PUBLIC, anon, authenticated;

-- public._perform_user_deletion(p_user_id uuid)
CREATE OR REPLACE FUNCTION public._perform_user_deletion(p_user_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_deleted_points INTEGER := 0;
  v_deleted_hearts INTEGER := 0;
  v_deleted_pending INTEGER := 0;
  v_aborted_active INTEGER := 0;
  v_deleted_users INTEGER := 0;
BEGIN
  SELECT * INTO v_user FROM public.users WHERE id = p_user_id FOR UPDATE;
  IF v_user.id IS NULL THEN
    RAISE EXCEPTION 'Spieler nicht gefunden.';
  END IF;

  IF COALESCE(v_user.is_bot, FALSE) THEN
    RAISE EXCEPTION 'Bot-Accounts können nicht gelöscht werden. Nutze stattdessen den Pause-Schalter in den Einstellungen.';
  END IF;

  SELECT coalesce(sum(points), 0)::int INTO v_deleted_points
  FROM public.score_events
  WHERE user_id = p_user_id;

  SELECT count(*)::int INTO v_deleted_hearts
  FROM public.player_hearts
  WHERE recipient_id = p_user_id;

  -- Unbeantwortete Einladungen löschen
  DELETE FROM public.duels
  WHERE (challenger_id = p_user_id OR opponent_id = p_user_id)
    AND status = 'pending';
  GET DIAGNOSTICS v_deleted_pending = ROW_COUNT;

  -- Laufende Duelle sauber als abgebrochen beenden (Gegner behält seine Punkte!)
  UPDATE public.duels
  SET status = 'aborted',
      forfeited_by = p_user_id,
      close_announced_at = NULL,
      close_announced_by = NULL,
      close_deadline_at = NULL,
      current_turn_user_id = NULL,
      updated_at = NOW()
  WHERE (challenger_id = p_user_id OR opponent_id = p_user_id)
    AND status = 'active';
  GET DIAGNOSTICS v_aborted_active = ROW_COUNT;

  -- DSGVO: Klartext-Spielernamen in versendeten Herzen anonymisieren
  UPDATE public.player_hearts
  SET sender_name = 'Spieler ausgetreten'
  WHERE sender_id = p_user_id;

  -- DSGVO: Reguläre eigene Feedback-Einträge dieses Spielers entfernen
  DELETE FROM public.feedback_items
  WHERE user_id = p_user_id;

  -- Spieler endgültig löschen (CASCADE für score_events, user_question_history,
  -- question_attempts, daily_challenge_attempts, daily_joker_awards, bot_daily_duel_log, empfangene Herzen)
  DELETE FROM public.users WHERE id = p_user_id;
  GET DIAGNOSTICS v_deleted_users = ROW_COUNT;

  IF v_deleted_users = 0 THEN
    RAISE EXCEPTION 'Spieler konnte nicht gelöscht werden.';
  END IF;

  RETURN jsonb_build_object(
    'deleted_points', v_deleted_points,
    'deleted_hearts', v_deleted_hearts,
    'deleted_pending_duels', v_deleted_pending,
    'aborted_active_duels', v_aborted_active
  );
END;
$function$;
REVOKE ALL ON FUNCTION public._perform_user_deletion(p_user_id uuid) FROM PUBLIC, anon, authenticated;

-- public._quci_cleanup_expired_duels()
CREATE OR REPLACE FUNCTION public._quci_cleanup_expired_duels()
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_bot_id UUID;
  v_pending_deleted INTEGER := 0;
  v_active_aborted INTEGER := 0;
  v_duel RECORD;
  v_human_id UUID;
BEGIN
  SELECT id INTO v_bot_id
  FROM public.users
  WHERE name = 'Qu·Ci' AND COALESCE(is_bot, FALSE) = TRUE
  LIMIT 1;

  IF v_bot_id IS NULL THEN
    RETURN jsonb_build_object(
      'pending_deleted', 0,
      'active_aborted', 0
    );
  END IF;

  -- 1. Unbeantwortete Einladungen von Qu·Ci nach 72 Stunden zurückziehen/löschen
  DELETE FROM public.duels
  WHERE status = 'pending'
    AND challenger_id = v_bot_id
    AND created_at <= (NOW() - INTERVAL '72 hours');

  GET DIAGNOSTICS v_pending_deleted = ROW_COUNT;

  -- 2. Aktive Duelle gegen Qu·Ci nach 72 Std. Inaktivität fair ohne Punktverlust abbrechen
  FOR v_duel IN
    SELECT d.id, d.challenger_id, d.opponent_id, d.challenger_score, d.opponent_score
    FROM public.duels d
    WHERE d.status = 'active'
      AND (d.challenger_id = v_bot_id OR d.opponent_id = v_bot_id)
      AND COALESCE(d.last_activity_at, d.updated_at, d.created_at) <= (NOW() - INTERVAL '72 hours')
    FOR UPDATE
  LOOP
    v_human_id := CASE
      WHEN v_duel.challenger_id = v_bot_id THEN v_duel.opponent_id
      ELSE v_duel.challenger_id
    END;

    -- Bereits erspielte Punkte in public.score_events bleiben bewusst erhalten!
    UPDATE public.duels
    SET status = 'aborted',
        forfeited_by = v_human_id,
        current_turn_user_id = NULL,
        close_announced_at = NULL,
        close_announced_by = NULL,
        close_deadline_at = NULL,
        updated_at = NOW()
    WHERE id = v_duel.id;

    v_active_aborted := v_active_aborted + 1;
  END LOOP;

  RETURN jsonb_build_object(
    'pending_deleted', v_pending_deleted,
    'active_aborted', v_active_aborted
  );
END;
$function$;
REVOKE ALL ON FUNCTION public._quci_cleanup_expired_duels() FROM PUBLIC, anon, authenticated;

-- public._quci_get_bot_id(p_require_enabled boolean)
CREATE OR REPLACE FUNCTION public._quci_get_bot_id(p_require_enabled boolean DEFAULT true)
 RETURNS uuid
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
REVOKE ALL ON FUNCTION public._quci_get_bot_id(p_require_enabled boolean) FROM PUBLIC, anon, authenticated;

-- public._quci_maybe_create_duel()
CREATE OR REPLACE FUNCTION public._quci_maybe_create_duel()
 RETURNS boolean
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
  v_claimed_user UUID;
BEGIN
  -- Pausiert? Dann keine neuen automatischen Duelle starten!
  v_bot_id := public._quci_get_bot_id(TRUE);
  IF v_bot_id IS NULL THEN
    RETURN FALSE;
  END IF;

  -- Serialisiere gleichzeitige Aufrufe
  PERFORM pg_advisory_xact_lock(hashtext('quizcircle_quci_daily_duel'));

  -- Rückwirkende Synchronisation für heute bereits vorhandene Qu·Ci-Duelle (pro Zielspieler)
  INSERT INTO public.bot_daily_duel_log (duel_date, target_user_id, duel_id, created_at)
  SELECT DISTINCT ON (d.opponent_id)
    v_today,
    d.opponent_id,
    d.id,
    d.created_at
  FROM public.duels d
  WHERE d.challenger_id = v_bot_id
    AND (d.created_at AT TIME ZONE 'Europe/Berlin')::date = v_today
  ORDER BY d.opponent_id, d.created_at ASC
  ON CONFLICT (duel_date, target_user_id) DO NOTHING;

  -- Aktiven Spieler wählen, der heute noch kein automatisches Qu·Ci-Duell erhalten hat
  -- und aktuell kein offenes Duell mit Qu·Ci hat
  SELECT u.id INTO v_target_id
  FROM public.users u
  WHERE NOT COALESCE(u.is_bot, FALSE)
    AND u.last_active_at >= (NOW() - INTERVAL '14 days')
    AND NOT EXISTS (
      SELECT 1
      FROM public.bot_daily_duel_log bdl
      WHERE bdl.duel_date = v_today
        AND bdl.target_user_id = u.id
    )
    AND NOT EXISTS (
      SELECT 1
      FROM public.duels d
      WHERE d.challenger_id = v_bot_id
        AND d.opponent_id = u.id
        AND (d.created_at AT TIME ZONE 'Europe/Berlin')::date = v_today
    )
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

  -- Tagesslot pro Spieler atomar reservieren (PK (duel_date, target_user_id) verhindert > 1 Duell/Tag/Spieler)
  INSERT INTO public.bot_daily_duel_log (duel_date, target_user_id, duel_id)
  VALUES (v_today, v_target_id, NULL)
  ON CONFLICT (duel_date, target_user_id) DO NOTHING
  RETURNING target_user_id INTO v_claimed_user;

  IF v_claimed_user IS NULL THEN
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
  WHERE duel_date = v_today
    AND target_user_id = v_target_id;

  RETURN TRUE;
END;
$function$;
REVOKE ALL ON FUNCTION public._quci_maybe_create_duel() FROM PUBLIC, anon, authenticated;

-- public._quci_maybe_send_heart()
CREATE OR REPLACE FUNCTION public._quci_maybe_send_heart()
 RETURNS boolean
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
REVOKE ALL ON FUNCTION public._quci_maybe_send_heart() FROM PUBLIC, anon, authenticated;

-- public._quci_play_duels()
CREATE OR REPLACE FUNCTION public._quci_play_duels()
 RETURNS integer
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
  v_human_id UUID;
  v_mode TEXT;
  v_topic_id UUID;
  v_topic_name TEXT;
  v_standard_ids UUID[];
  v_selected_topic_ids UUID[];
  v_duel_used_ids UUID[];
  v_duel_used_topic_ids UUID[];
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
  v_bot_id := public._quci_get_bot_id(FALSE);
  IF v_bot_id IS NULL THEN
    RETURN 0;
  END IF;

  UPDATE public.users SET last_active_at = NOW() WHERE id = v_bot_id;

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
    v_human_id := CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END;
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
      SELECT COALESCE(array_agg(DISTINCT qid::uuid), ARRAY[]::UUID[])
      INTO v_duel_used_ids
      FROM jsonb_array_elements(v_rounds) AS r
      CROSS JOIN LATERAL jsonb_array_elements_text(COALESCE(r -> 'question_ids', '[]'::jsonb)) AS qid
      WHERE qid ~ '^[0-9a-fA-F-]{36}$';

      SELECT COALESCE(array_agg(DISTINCT (r ->> 'topic_id')::uuid), ARRAY[]::UUID[])
      INTO v_duel_used_topic_ids
      FROM jsonb_array_elements(v_rounds) AS r
      WHERE COALESCE(r ->> 'topic_id', '') ~ '^[0-9a-fA-F-]{36}$';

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
        ORDER BY
          CASE WHEN t.id = ANY(v_duel_used_topic_ids) THEN 1 ELSE 0 END ASC,
          CASE
            WHEN (
              SELECT COUNT(*)
              FROM public.questions q
              WHERE q.topic_id = t.id
                AND (v_duel.difficulty IS NULL OR q.difficulty = v_duel.difficulty)
                AND NOT (q.id = ANY(v_duel_used_ids))
                AND NOT EXISTS (
                  SELECT 1
                  FROM public.user_question_history uqh
                  WHERE uqh.user_id = v_human_id
                    AND uqh.question_id = q.id
                )
            ) >= v_qpr THEN 0
            ELSE 1
          END ASC,
          random()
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
        ORDER BY
          CASE
            WHEN q.id = ANY(v_duel_used_ids) THEN 2
            WHEN EXISTS (
              SELECT 1
              FROM public.user_question_history uqh
              WHERE uqh.user_id = v_human_id
                AND uqh.question_id = q.id
            ) THEN 1
            ELSE 0
          END ASC,
          random()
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
REVOKE ALL ON FUNCTION public._quci_play_duels() FROM PUBLIC, anon, authenticated;

-- public._record_rate_limit_failure(p_bucket text, p_max_attempts integer, p_window interval, p_lock interval)
CREATE OR REPLACE FUNCTION public._record_rate_limit_failure(p_bucket text, p_max_attempts integer DEFAULT 5, p_window interval DEFAULT '00:15:00'::interval, p_lock interval DEFAULT '00:15:00'::interval)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
$function$;
REVOKE ALL ON FUNCTION public._record_rate_limit_failure(p_bucket text, p_max_attempts integer, p_window interval, p_lock interval) FROM PUBLIC, anon, authenticated;

-- public._settle_daily_jokers()
CREATE OR REPLACE FUNCTION public._settle_daily_jokers()
 RETURNS integer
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
REVOKE ALL ON FUNCTION public._settle_daily_jokers() FROM PUBLIC, anon, authenticated;

-- public._submit_answer_internal(p_user_id uuid, p_question_id uuid, p_selected_option text, p_elapsed_ms integer, p_mode text, p_topic_id uuid, p_duel_id uuid, p_recovery_code text, p_mixed_difficulty boolean)
CREATE OR REPLACE FUNCTION public._submit_answer_internal(p_user_id uuid, p_question_id uuid, p_selected_option text, p_elapsed_ms integer, p_mode text, p_topic_id uuid DEFAULT NULL::uuid, p_duel_id uuid DEFAULT NULL::uuid, p_recovery_code text DEFAULT NULL::text, p_mixed_difficulty boolean DEFAULT false)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_q public.questions%ROWTYPE;
  v_topic_is_special BOOLEAN := FALSE;
  v_attempt public.question_attempts%ROWTYPE;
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
  v_elapsed INTEGER;
  v_timeout_limit_ms INTEGER := 47000;
  v_selected TEXT := upper(trim(coalesce(p_selected_option, '')));
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  SELECT * INTO v_user FROM public.users WHERE id = p_user_id FOR UPDATE;

  IF v_selected NOT IN ('', 'A', 'B', 'C', 'D') THEN
    v_selected := '';
  END IF;

  SELECT * INTO v_q FROM public.questions WHERE id = p_question_id;
  IF v_q.id IS NULL THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  SELECT COALESCE(t.is_special, FALSE) INTO v_topic_is_special
  FROM public.topics t
  WHERE t.id = v_q.topic_id;

  SELECT * INTO v_attempt
  FROM public.question_attempts
  WHERE user_id = p_user_id
    AND question_id = p_question_id
    AND (
      (p_duel_id IS NULL AND duel_id IS NULL)
      OR (p_duel_id IS NOT NULL AND duel_id = p_duel_id)
    )
  ORDER BY issued_at DESC
  LIMIT 1
  FOR UPDATE;

  IF v_attempt.id IS NULL THEN
    RAISE EXCEPTION 'Kein serverseitiger Frageversuch gefunden. Bitte lade die Seite neu.';
  END IF;

  -- Im Solo-Modus verbindlich den serverseitig beim Ausgeben gespeicherten Modus verwenden
  IF p_duel_id IS NULL AND v_attempt.mode IN ('single', 'mixed', 'mixed_8') THEN
    v_safe_mode := v_attempt.mode;
  END IF;

  -- 'mixed' (1.5x + Streak-Fähigkeit) darf ausschließlich für Standardthemen (is_special = FALSE) gelten
  IF v_safe_mode = 'mixed' AND v_topic_is_special THEN
    v_safe_mode := 'single';
  END IF;

  IF COALESCE(v_attempt.time_joker_used, FALSE) THEN
    v_timeout_limit_ms := 67000;
  END IF;

  IF v_attempt.answered_at IS NOT NULL AND v_attempt.elapsed_ms_server IS NOT NULL THEN
    v_elapsed := GREATEST(0, v_attempt.elapsed_ms_server);
    IF v_attempt.selected_option IS NOT NULL THEN
      v_selected := v_attempt.selected_option;
    END IF;
  ELSE
    v_elapsed := GREATEST(0, (EXTRACT(EPOCH FROM (NOW() - v_attempt.issued_at)) * 1000)::int);
    UPDATE public.question_attempts
    SET selected_option = v_selected,
        answered_at = NOW(),
        elapsed_ms_server = v_elapsed
    WHERE id = v_attempt.id;
  END IF;

  v_is_correct := (v_selected <> '') AND (v_selected = v_q.correct_option) AND (v_elapsed <= v_timeout_limit_ms);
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
      'selected_option', v_selected,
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
    IF v_elapsed < 10500 THEN
      v_speed_bonus := GREATEST(1, LEAST(5, CEIL((10500 - v_elapsed) / 2000.0)::int));
    END IF;
    v_points_earned := round(v_base_points * v_multiplier)::int + v_speed_bonus;
  END IF;

  INSERT INTO public.user_question_history (user_id, question_id, is_correct, answered_at)
  VALUES (p_user_id, p_question_id, v_is_correct, NOW())
  ON CONFLICT (user_id, question_id)
  DO UPDATE SET is_correct = EXCLUDED.is_correct, answered_at = NOW();

  INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
  VALUES (p_user_id, v_points_earned, v_safe_mode, coalesce(p_topic_id, v_q.topic_id), p_duel_id, NOW());

  v_streak_eligible := (v_safe_mode = 'mixed') AND (NOT v_topic_is_special) AND (p_duel_id IS NULL) AND coalesce(p_mixed_difficulty, FALSE);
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
    'selected_option', v_selected,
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
$function$;
REVOKE ALL ON FUNCTION public._submit_answer_internal(p_user_id uuid, p_question_id uuid, p_selected_option text, p_elapsed_ms integer, p_mode text, p_topic_id uuid, p_duel_id uuid, p_recovery_code text, p_mixed_difficulty boolean) FROM PUBLIC, anon, authenticated;

-- public.accept_duel(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.accept_duel(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_bot_id UUID;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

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
      last_activity_at = NOW(),
      updated_at = NOW()
  WHERE id = v_duel.id
  RETURNING * INTO v_duel;

  v_bot_id := public._quci_get_bot_id(FALSE);
  IF v_bot_id IS NOT NULL AND v_duel.challenger_id = v_bot_id THEN
    PERFORM public._quci_play_duels();
    SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id;
  END IF;

  RETURN to_jsonb(v_duel);
END;
$function$;
REVOKE ALL ON FUNCTION public.accept_duel(p_duel_id uuid, p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.accept_duel(p_duel_id uuid, p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.accept_open_challenge(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.accept_open_challenge(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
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
REVOKE ALL ON FUNCTION public.accept_open_challenge(p_duel_id uuid, p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.accept_open_challenge(p_duel_id uuid, p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.admin_bulk_import_questions(p_admin_password text, p_items jsonb)
CREATE OR REPLACE FUNCTION public.admin_bulk_import_questions(p_admin_password text, p_items jsonb)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
$function$;
REVOKE ALL ON FUNCTION public.admin_bulk_import_questions(p_admin_password text, p_items jsonb) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_bulk_import_questions(p_admin_password text, p_items jsonb) TO anon, authenticated;

-- public.admin_create_poll(p_admin_password text, p_question text, p_options text[], p_allow_multiple boolean, p_hide_results_until_voted boolean, p_ends_at timestamp with time zone)
CREATE OR REPLACE FUNCTION public.admin_create_poll(p_admin_password text, p_question text, p_options text[], p_allow_multiple boolean DEFAULT false, p_hide_results_until_voted boolean DEFAULT false, p_ends_at timestamp with time zone DEFAULT NULL::timestamp with time zone)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_question text := trim(coalesce(p_question, ''));
  v_clean_opts jsonb;
  v_opt_count integer;
  v_poll public.polls%ROWTYPE;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  IF char_length(v_question) < 3 OR char_length(v_question) > 220 THEN
    RAISE EXCEPTION 'Die Frage muss zwischen 3 und 220 Zeichen lang sein.';
  END IF;

  SELECT COALESCE(jsonb_agg(left(trim(o), 80)), '[]'::jsonb)
  INTO v_clean_opts
  FROM unnest(COALESCE(p_options, ARRAY[]::text[])) AS o
  WHERE trim(coalesce(o, '')) <> '';

  v_opt_count := jsonb_array_length(v_clean_opts);
  IF v_opt_count < 2 OR v_opt_count > 6 THEN
    RAISE EXCEPTION 'Bitte gib zwischen 2 und 6 Antwortoptionen an.';
  END IF;

  IF p_ends_at IS NOT NULL AND p_ends_at <= NOW() THEN
    RAISE EXCEPTION 'Das Enddatum muss in der Zukunft liegen.';
  END IF;

  INSERT INTO public.polls (
    question, options, allow_multiple, hide_results_until_voted, is_open, ends_at
  )
  VALUES (
    v_question,
    v_clean_opts,
    COALESCE(p_allow_multiple, FALSE),
    COALESCE(p_hide_results_until_voted, FALSE),
    TRUE,
    p_ends_at
  )
  RETURNING * INTO v_poll;

  RETURN public._build_poll_json(v_poll, NULL, TRUE);
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_create_poll(p_admin_password text, p_question text, p_options text[], p_allow_multiple boolean, p_hide_results_until_voted boolean, p_ends_at timestamp with time zone) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_create_poll(p_admin_password text, p_question text, p_options text[], p_allow_multiple boolean, p_hide_results_until_voted boolean, p_ends_at timestamp with time zone) TO anon, authenticated;

-- public.admin_delete_feedback(p_admin_password text, p_id uuid)
CREATE OR REPLACE FUNCTION public.admin_delete_feedback(p_admin_password text, p_id uuid)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  DELETE FROM public.feedback_items WHERE id = p_id;
  RETURN FOUND;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_delete_feedback(p_admin_password text, p_id uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_delete_feedback(p_admin_password text, p_id uuid) TO anon, authenticated;

-- public.admin_delete_poll(p_admin_password text, p_poll_id uuid)
CREATE OR REPLACE FUNCTION public.admin_delete_poll(p_admin_password text, p_poll_id uuid)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  DELETE FROM public.polls WHERE id = p_poll_id;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'Umfrage nicht gefunden.';
  END IF;

  RETURN TRUE;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_delete_poll(p_admin_password text, p_poll_id uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_delete_poll(p_admin_password text, p_poll_id uuid) TO anon, authenticated;

-- public.admin_delete_question(p_admin_password text, p_question_id uuid)
CREATE OR REPLACE FUNCTION public.admin_delete_question(p_admin_password text, p_question_id uuid)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_admin(p_admin_password);
  DELETE FROM public.questions WHERE id = p_question_id;
  RETURN TRUE;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_delete_question(p_admin_password text, p_question_id uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_delete_question(p_admin_password text, p_question_id uuid) TO anon, authenticated;

-- public.admin_delete_user(p_admin_password text, p_user_id uuid)
CREATE OR REPLACE FUNCTION public.admin_delete_user(p_admin_password text, p_user_id uuid)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_admin(p_admin_password);
  PERFORM public._perform_user_deletion(p_user_id);
  RETURN TRUE;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_delete_user(p_admin_password text, p_user_id uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_delete_user(p_admin_password text, p_user_id uuid) TO anon, authenticated;

-- public.admin_get_activity_feed_config(p_admin_password text)
CREATE OR REPLACE FUNCTION public.admin_get_activity_feed_config(p_admin_password text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_raw text;
  v_arr jsonb;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT value INTO v_raw
  FROM public.app_settings
  WHERE key = 'activity_feed_enabled_kinds';

  IF v_raw IS NULL OR trim(v_raw) = '' THEN
    RETURN '["duel_completed","daily_completed","joker_won","duel_reaction","new_topic"]'::jsonb;
  END IF;

  BEGIN
    v_arr := v_raw::jsonb;
  EXCEPTION WHEN others THEN
    RETURN '["duel_completed","daily_completed","joker_won","duel_reaction","new_topic"]'::jsonb;
  END;

  IF jsonb_typeof(v_arr) <> 'array' THEN
    RETURN '["duel_completed","daily_completed","joker_won","duel_reaction","new_topic"]'::jsonb;
  END IF;

  RETURN COALESCE(
    (
      SELECT jsonb_agg(DISTINCT elem)
      FROM jsonb_array_elements_text(v_arr) AS elem
      WHERE elem IN ('duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'new_topic')
    ),
    '[]'::jsonb
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_get_activity_feed_config(p_admin_password text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_get_activity_feed_config(p_admin_password text) TO anon, authenticated;

-- public.admin_get_settings(p_admin_password text)
CREATE OR REPLACE FUNCTION public.admin_get_settings(p_admin_password text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_has_group_code BOOLEAN := FALSE;
  v_bot_raw TEXT;
  v_bot_enabled BOOLEAN := TRUE;
  v_topics JSONB;
  v_user_count BIGINT;
  v_opt_in_count BIGINT;
  v_question_count BIGINT;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT EXISTS(SELECT 1 FROM public.app_settings WHERE key = 'group_access_code_hash')
  INTO v_has_group_code;

  SELECT lower(trim(value)) INTO v_bot_raw
  FROM public.app_settings
  WHERE key = 'bot_enabled';

  v_bot_enabled := COALESCE(v_bot_raw, 'true') NOT IN ('false', '0', 'off', 'no');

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
    'group_access_code', '',
    'has_group_code', v_has_group_code,
    'bot_enabled', v_bot_enabled,
    'user_count', v_user_count,
    'opt_in_count', v_opt_in_count,
    'question_count', v_question_count,
    'topics', v_topics
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_get_settings(p_admin_password text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_get_settings(p_admin_password text) TO anon, authenticated;

-- public.admin_get_stats(p_admin_password text)
CREATE OR REPLACE FUNCTION public.admin_get_stats(p_admin_password text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_result jsonb;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  WITH non_bot_users AS (
    SELECT u.id, u.name, u.last_active_at, COALESCE(u.time_jokers, 0) AS time_jokers
    FROM public.users u
    WHERE COALESCE(u.is_bot, FALSE) = FALSE
  ),
  bot_users AS (
    SELECT u.id
    FROM public.users u
    WHERE COALESCE(u.is_bot, FALSE) = TRUE
  ),
  answer_events AS (
    SELECT se.user_id, se.topic_id, se.mode, se.points, se.earned_at
    FROM public.score_events se
    JOIN non_bot_users u ON u.id = se.user_id
    WHERE se.mode IN ('single', 'mixed', 'mixed_8', 'daily')
  ),
  duel_user_rows AS (
    SELECT
      d.id AS duel_id,
      d.status,
      d.challenger_id,
      d.opponent_id,
      d.challenger_score,
      d.opponent_score,
      d.forfeited_by
    FROM public.duels d
  ),
  user_duel_counts AS (
    SELECT u_id AS user_id, COUNT(DISTINCT duel_id) AS duels_played
    FROM (
      SELECT challenger_id AS u_id, duel_id FROM duel_user_rows
      UNION ALL
      SELECT opponent_id AS u_id, duel_id FROM duel_user_rows
    ) s
    JOIN non_bot_users nbu ON nbu.id = s.u_id
    GROUP BY u_id
  ),
  top_active AS (
    SELECT
      u.id AS user_id,
      u.name,
      COUNT(ae.*)::int AS total_answers,
      COALESCE((SELECT SUM(se2.points) FROM public.score_events se2 WHERE se2.user_id = u.id), 0)::bigint AS total_points,
      COALESCE(udc.duels_played, 0)::int AS duels_played,
      u.last_active_at
    FROM non_bot_users u
    LEFT JOIN answer_events ae ON ae.user_id = u.id
    LEFT JOIN user_duel_counts udc ON udc.user_id = u.id
    GROUP BY u.id, u.name, u.last_active_at, udc.duels_played
    ORDER BY total_answers DESC, total_points DESC, u.last_active_at DESC NULLS LAST
    LIMIT 3
  ),
  quci_duels AS (
    SELECT
      d.id,
      d.status,
      CASE
        WHEN d.challenger_id IN (SELECT id FROM bot_users) THEN d.opponent_id
        ELSE d.challenger_id
      END AS human_id,
      CASE
        WHEN d.challenger_id IN (SELECT id FROM bot_users) THEN d.opponent_score
        ELSE d.challenger_score
      END AS human_score,
      CASE
        WHEN d.challenger_id IN (SELECT id FROM bot_users) THEN d.challenger_score
        ELSE d.opponent_score
      END AS bot_score
    FROM public.duels d
    WHERE (d.challenger_id IN (SELECT id FROM bot_users)
       OR d.opponent_id IN (SELECT id FROM bot_users))
      AND d.status <> 'cancelled'
  ),
  top_quci AS (
    SELECT
      u.id AS user_id,
      u.name,
      COUNT(*)::int AS duels_count,
      COUNT(*) FILTER (WHERE qd.status = 'completed')::int AS completed_count,
      COUNT(*) FILTER (WHERE qd.status = 'completed' AND qd.human_score > qd.bot_score)::int AS wins,
      COUNT(*) FILTER (WHERE qd.status = 'completed' AND qd.human_score < qd.bot_score)::int AS losses,
      COUNT(*) FILTER (WHERE qd.status = 'completed' AND qd.human_score = qd.bot_score)::int AS draws
    FROM quci_duels qd
    JOIN non_bot_users u ON u.id = qd.human_id
    GROUP BY u.id, u.name
    ORDER BY duels_count DESC, completed_count DESC, wins DESC, u.name ASC
    LIMIT 3
  ),
  top_topics AS (
    SELECT
      t.id AS topic_id,
      t.name AS topic_name,
      COALESCE(t.is_special, FALSE) AS is_special,
      COUNT(*)::int AS plays_count,
      COUNT(DISTINCT ae.user_id)::int AS unique_players
    FROM answer_events ae
    JOIN public.topics t ON t.id = ae.topic_id
    WHERE ae.mode = 'single' AND ae.topic_id IS NOT NULL
    GROUP BY t.id, t.name, t.is_special
    ORDER BY plays_count DESC, unique_players DESC, t.name ASC
    LIMIT 3
  ),
  top_kids AS (
    SELECT
      u.id AS user_id,
      u.name,
      COUNT(*)::int AS total_answers,
      COUNT(*) FILTER (WHERE ae.points > 0)::int AS correct_answers,
      COALESCE(SUM(ae.points), 0)::bigint AS total_points,
      ROUND((COUNT(*) FILTER (WHERE ae.points > 0)::numeric * 100.0) / GREATEST(COUNT(*), 1), 1)::float AS accuracy_pct
    FROM answer_events ae
    JOIN public.topics t ON t.id = ae.topic_id
    JOIN non_bot_users u ON u.id = ae.user_id
    WHERE ae.topic_id IS NOT NULL
      AND (
        lower(trim(t.name)) LIKE '%kids%'
        OR lower(trim(t.name)) LIKE '%kinder%'
        OR lower(trim(t.name)) LIKE '%cleverle%'
        OR lower(trim(t.name)) LIKE '%leseratten%'
        OR lower(trim(t.name)) LIKE '%bookworms%'
      )
    GROUP BY u.id, u.name
    ORDER BY total_answers DESC, total_points DESC, correct_answers DESC, u.name ASC
    LIMIT 3
  ),
  duel_round_topics AS (
    SELECT
      NULLIF(r->>'topic_id', '') AS topic_id_text,
      NULLIF(r->>'topic_name', '') AS topic_name,
      NULLIF(r->>'picker_id', '') AS picker_id_text
    FROM public.duels d
    CROSS JOIN LATERAL jsonb_array_elements(COALESCE(d.rounds_json, '[]'::jsonb)) AS r
    WHERE r->>'mode' = 'single'
      AND COALESCE(r->>'topic_id', '') <> ''
  ),
  top_duel_topics AS (
    SELECT
      COALESCE(t.id::text, drt.topic_id_text) AS topic_id,
      COALESCE(t.name, drt.topic_name, 'Unbekannt') AS topic_name,
      COUNT(*)::int AS picks_count
    FROM duel_round_topics drt
    LEFT JOIN public.topics t ON t.id::text = drt.topic_id_text
    WHERE drt.picker_id_text IS NULL
       OR drt.picker_id_text NOT IN (SELECT id::text FROM bot_users)
    GROUP BY COALESCE(t.id::text, drt.topic_id_text), COALESCE(t.name, drt.topic_name, 'Unbekannt')
    ORDER BY picks_count DESC, topic_name ASC
    LIMIT 3
  ),
  top_accuracy AS (
    SELECT
      u.id AS user_id,
      u.name,
      COUNT(*)::int AS total_answers,
      COUNT(*) FILTER (WHERE ae.points > 0)::int AS correct_answers,
      ROUND((COUNT(*) FILTER (WHERE ae.points > 0)::numeric * 100.0) / GREATEST(COUNT(*), 1), 1)::float AS accuracy_pct
    FROM answer_events ae
    JOIN non_bot_users u ON u.id = ae.user_id
    GROUP BY u.id, u.name
    HAVING COUNT(*) >= 20
    ORDER BY accuracy_pct DESC, correct_answers DESC, total_answers DESC
    LIMIT 3
  ),
  top_hearts AS (
    SELECT
      u.id AS user_id,
      u.name,
      COUNT(*)::int AS hearts_count
    FROM public.player_hearts ph
    JOIN non_bot_users u ON u.id = ph.recipient_id
    GROUP BY u.id, u.name
    ORDER BY hearts_count DESC, u.name ASC
    LIMIT 3
  ),
  top_jokers AS (
    SELECT
      u.id AS user_id,
      u.name,
      COUNT(*)::int AS jokers_won,
      u.time_jokers::int AS current_jokers
    FROM public.daily_joker_awards dja
    JOIN non_bot_users u ON u.id = dja.user_id
    GROUP BY u.id, u.name, u.time_jokers
    ORDER BY jokers_won DESC, current_jokers DESC, u.name ASC
    LIMIT 3
  )
  SELECT jsonb_build_object(
    'generated_at', NOW(),
    'overview', jsonb_build_object(
      'total_players', (SELECT COUNT(*)::int FROM non_bot_users),
      'active_players_7d', (SELECT COUNT(*)::int FROM non_bot_users WHERE last_active_at >= NOW() - INTERVAL '7 days'),
      'active_players_24h', (SELECT COUNT(*)::int FROM non_bot_users WHERE last_active_at >= NOW() - INTERVAL '24 hours'),
      'total_answers', (SELECT COUNT(*)::int FROM answer_events),
      'total_correct', (SELECT COUNT(*)::int FROM answer_events WHERE points > 0),
      'total_duels', (SELECT COUNT(*)::int FROM public.duels),
      'completed_duels', (SELECT COUNT(*)::int FROM public.duels WHERE status = 'completed'),
      'active_duels', (SELECT COUNT(*)::int FROM public.duels WHERE status IN ('pending', 'active')),
      'quci_duels_total', (SELECT COUNT(*)::int FROM quci_duels),
      'daily_challenges_completed', (SELECT COUNT(*)::int FROM public.daily_challenge_attempts dca JOIN non_bot_users u ON u.id = dca.user_id),
      'total_hearts', (SELECT COUNT(*)::int FROM public.player_hearts),
      'jokers_in_circulation', (SELECT COALESCE(SUM(time_jokers), 0)::int FROM non_bot_users),
      'jokers_used', (SELECT COUNT(*)::int FROM public.question_attempts qa JOIN non_bot_users u ON u.id = qa.user_id WHERE COALESCE(qa.time_joker_used, FALSE) = TRUE)
    ),
    'mode_breakdown', jsonb_build_object(
      'single', (SELECT COUNT(*)::int FROM answer_events WHERE mode = 'single'),
      'mixed', (SELECT COUNT(*)::int FROM answer_events WHERE mode = 'mixed'),
      'mixed_8', (SELECT COUNT(*)::int FROM answer_events WHERE mode = 'mixed_8'),
      'daily', (SELECT COUNT(*)::int FROM answer_events WHERE mode = 'daily')
    ),
    'top_active_players', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_active x), '[]'::jsonb),
    'top_quci_challengers', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_quci x), '[]'::jsonb),
    'top_topics', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_topics x), '[]'::jsonb),
    'top_kids_players', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_kids x), '[]'::jsonb),
    'top_duel_topics', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_duel_topics x), '[]'::jsonb),
    'top_accuracy_players', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_accuracy x), '[]'::jsonb),
    'top_hearts_received', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_hearts x), '[]'::jsonb),
    'top_joker_winners', COALESCE((SELECT jsonb_agg(row_to_json(x)) FROM top_jokers x), '[]'::jsonb)
  ) INTO v_result;

  RETURN v_result;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_get_stats(p_admin_password text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_get_stats(p_admin_password text) TO anon, authenticated;

-- public.admin_hard_reset(p_admin_password text, p_delete_active_duels boolean, p_reset_question_history boolean)
CREATE OR REPLACE FUNCTION public.admin_hard_reset(p_admin_password text, p_delete_active_duels boolean DEFAULT false, p_reset_question_history boolean DEFAULT false)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_deleted_scores INTEGER := 0;
  v_deleted_duels INTEGER := 0;
  v_deleted_history INTEGER := 0;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  DELETE FROM public.score_events WHERE TRUE;
  GET DIAGNOSTICS v_deleted_scores = ROW_COUNT;

  IF coalesce(p_delete_active_duels, FALSE) THEN
    DELETE FROM public.duels WHERE TRUE;
  ELSE
    DELETE FROM public.duels WHERE status IN ('completed', 'aborted');
  END IF;
  GET DIAGNOSTICS v_deleted_duels = ROW_COUNT;

  IF coalesce(p_reset_question_history, FALSE) THEN
    DELETE FROM public.user_question_history WHERE TRUE;
    GET DIAGNOSTICS v_deleted_history = ROW_COUNT;
  END IF;

  -- Saison-Filter ebenfalls bereinigen, damit ein echter sauberer Neustart entsteht
  DELETE FROM public.app_settings WHERE key IN ('season_started_at', 'season_name');

  RETURN jsonb_build_object(
    'deleted_scores', v_deleted_scores,
    'deleted_duels', v_deleted_duels,
    'deleted_history', v_deleted_history
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_hard_reset(p_admin_password text, p_delete_active_duels boolean, p_reset_question_history boolean) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_hard_reset(p_admin_password text, p_delete_active_duels boolean, p_reset_question_history boolean) TO anon, authenticated;

-- public.admin_list_feedback(p_admin_password text)
CREATE OR REPLACE FUNCTION public.admin_list_feedback(p_admin_password text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_result JSONB;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT coalesce(
    jsonb_agg(
      jsonb_build_object(
        'id', f.id,
        'user_id', f.user_id,
        'player_name', f.player_name,
        'category', f.category,
        'message', f.message,
        'status', f.status,
        'priority', f.priority,
        'admin_note', f.admin_note,
        'created_at', f.created_at,
        'updated_at', f.updated_at
      )
      ORDER BY
        CASE f.status WHEN 'open' THEN 0 ELSE 1 END,
        CASE f.priority WHEN 'high' THEN 0 WHEN 'medium' THEN 1 ELSE 2 END,
        f.created_at DESC
    ),
    '[]'::jsonb
  )
  INTO v_result
  FROM public.feedback_items f;

  RETURN v_result;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_list_feedback(p_admin_password text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_list_feedback(p_admin_password text) TO anon, authenticated;

-- public.admin_list_opt_in_users(p_admin_password text)
CREATE OR REPLACE FUNCTION public.admin_list_opt_in_users(p_admin_password text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
$function$;
REVOKE ALL ON FUNCTION public.admin_list_opt_in_users(p_admin_password text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_list_opt_in_users(p_admin_password text) TO anon, authenticated;

-- public.admin_list_polls(p_admin_password text)
CREATE OR REPLACE FUNCTION public.admin_list_polls(p_admin_password text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  RETURN COALESCE(
    (
      SELECT jsonb_agg(
        public._build_poll_json(p, NULL, TRUE)
        ORDER BY p.is_open DESC, p.created_at DESC
      )
      FROM public.polls p
    ),
    '[]'::jsonb
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_list_polls(p_admin_password text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_list_polls(p_admin_password text) TO anon, authenticated;

-- public.admin_list_questions(p_admin_password text)
CREATE OR REPLACE FUNCTION public.admin_list_questions(p_admin_password text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
$function$;
REVOKE ALL ON FUNCTION public.admin_list_questions(p_admin_password text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_list_questions(p_admin_password text) TO anon, authenticated;

-- public.admin_list_users(p_admin_password text)
CREATE OR REPLACE FUNCTION public.admin_list_users(p_admin_password text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
      ''::TEXT AS recovery_code,
      TRUE AS has_recovery_code,
      u.invited_by,
      ui.name AS invited_by_name,
      COALESCE((
        SELECT COUNT(*)::BIGINT
        FROM public.users ref
        WHERE ref.invited_by = u.id
      ), 0) AS invited_count,
      u.created_at,
      u.last_active_at,
      COALESCE((
        SELECT SUM(se.points)::BIGINT
        FROM public.score_events se
        WHERE se.user_id = u.id
      ), 0) AS total_points,
      COALESCE((
        SELECT COUNT(*)::BIGINT
        FROM public.score_events se
        WHERE se.user_id = u.id
          AND se.mode IN ('single', 'mixed', 'mixed_8', 'daily')
      ), 0) AS answered_count
    FROM public.users u
    LEFT JOIN public.users ui ON ui.id = u.invited_by
    ORDER BY lower(u.name) ASC
  ) sub;

  RETURN v_result;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_list_users(p_admin_password text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_list_users(p_admin_password text) TO anon, authenticated;

-- public.admin_login(p_password text)
CREATE OR REPLACE FUNCTION public.admin_login(p_password text)
 RETURNS jsonb
 LANGUAGE sql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
  SELECT public.admin_login_ip(p_password, 'global');
$function$;
REVOKE ALL ON FUNCTION public.admin_login(p_password text) FROM PUBLIC, anon, authenticated;

-- public.admin_login_ip(p_password text, p_client_ip_hash text)
CREATE OR REPLACE FUNCTION public.admin_login_ip(p_password text, p_client_ip_hash text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_bucket TEXT := 'admin_auth:' || coalesce(NULLIF(trim(p_client_ip_hash), ''), 'global');
  v_lock_msg TEXT;
  v_hash TEXT;
  v_ok BOOLEAN := FALSE;
  v_token TEXT;
  v_token_hash TEXT;
  v_expires TIMESTAMPTZ;
BEGIN
  v_lock_msg := public._get_rate_limit_message(v_bucket);
  IF v_lock_msg IS NOT NULL THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', v_lock_msg, 'locked', TRUE);
  END IF;

  IF p_password IS NULL OR length(trim(p_password)) = 0 OR length(p_password) > 256 THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Das Admin-Passwort ist nicht korrekt.');
  END IF;

  SELECT value INTO v_hash
  FROM public.app_settings
  WHERE key = 'admin_password_hash';

  v_ok := (v_hash IS NOT NULL AND crypt(p_password, v_hash) = v_hash);

  IF NOT v_ok THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Das Admin-Passwort ist nicht korrekt.');
  END IF;

  DELETE FROM public.admin_sessions WHERE expires_at <= NOW();

  v_token := encode(gen_random_bytes(32), 'hex');
  v_token_hash := public._hash_session_token(v_token);
  v_expires := NOW() + INTERVAL '2 hours';

  INSERT INTO public.admin_sessions (token_hash, expires_at)
  VALUES (v_token_hash, v_expires);

  RETURN jsonb_build_object(
    'ok', TRUE,
    'session_token', v_token,
    'expires_at', v_expires
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_login_ip(p_password text, p_client_ip_hash text) FROM PUBLIC, anon, authenticated;

-- public.admin_logout(p_session_token text)
CREATE OR REPLACE FUNCTION public.admin_logout(p_session_token text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  IF p_session_token IS NOT NULL AND length(p_session_token) > 0 THEN
    DELETE FROM public.admin_sessions
    WHERE token_hash = public._hash_session_token(p_session_token);
  END IF;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_logout(p_session_token text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_logout(p_session_token text) TO anon, authenticated;

-- public.admin_regenerate_recovery_code(p_admin_password text, p_user_id uuid)
CREATE OR REPLACE FUNCTION public.admin_regenerate_recovery_code(p_admin_password text, p_user_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_new_code TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  v_new_code := public._generate_recovery_code();

  UPDATE public.users
  SET recovery_code_hash = public._hash_recovery_code(v_new_code)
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
    'recovery_code', v_new_code,
    'has_recovery_code', TRUE,
    'created_at', v_user.created_at
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_regenerate_recovery_code(p_admin_password text, p_user_id uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_regenerate_recovery_code(p_admin_password text, p_user_id uuid) TO anon, authenticated;

-- public.admin_reset_season_filter(p_admin_password text)
CREATE OR REPLACE FUNCTION public.admin_reset_season_filter(p_admin_password text)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  DELETE FROM public.app_settings WHERE key IN ('season_started_at', 'season_name');
  RETURN TRUE;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_reset_season_filter(p_admin_password text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_reset_season_filter(p_admin_password text) TO anon, authenticated;

-- public.admin_set_activity_feed_config(p_admin_password text, p_enabled_kinds text[])
CREATE OR REPLACE FUNCTION public.admin_set_activity_feed_config(p_admin_password text, p_enabled_kinds text[])
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_clean jsonb;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT COALESCE(
    jsonb_agg(DISTINCT k ORDER BY k),
    '[]'::jsonb
  )
  INTO v_clean
  FROM unnest(COALESCE(p_enabled_kinds, ARRAY[]::text[])) AS k
  WHERE k IN ('duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'new_topic');

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('activity_feed_enabled_kinds', v_clean::text, NOW())
  ON CONFLICT (key) DO UPDATE
    SET value = EXCLUDED.value,
        updated_at = NOW();

  RETURN v_clean;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_set_activity_feed_config(p_admin_password text, p_enabled_kinds text[]) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_set_activity_feed_config(p_admin_password text, p_enabled_kinds text[]) TO anon, authenticated;

-- public.admin_set_bot_enabled(p_admin_password text, p_enabled boolean)
CREATE OR REPLACE FUNCTION public.admin_set_bot_enabled(p_admin_password text, p_enabled boolean)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_enabled BOOLEAN := COALESCE(p_enabled, TRUE);
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('bot_enabled', CASE WHEN v_enabled THEN 'true' ELSE 'false' END, NOW())
  ON CONFLICT (key) DO UPDATE
    SET value = EXCLUDED.value,
        updated_at = NOW();

  RETURN v_enabled;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_set_bot_enabled(p_admin_password text, p_enabled boolean) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_set_bot_enabled(p_admin_password text, p_enabled boolean) TO anon, authenticated;

-- public.admin_set_poll_open(p_admin_password text, p_poll_id uuid, p_is_open boolean)
CREATE OR REPLACE FUNCTION public.admin_set_poll_open(p_admin_password text, p_poll_id uuid, p_is_open boolean)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_next boolean := COALESCE(p_is_open, FALSE);
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  UPDATE public.polls
  SET is_open = v_next
  WHERE id = p_poll_id;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Umfrage nicht gefunden.';
  END IF;

  RETURN v_next;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_set_poll_open(p_admin_password text, p_poll_id uuid, p_is_open boolean) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_set_poll_open(p_admin_password text, p_poll_id uuid, p_is_open boolean) TO anon, authenticated;

-- public.admin_start_new_season(p_admin_password text, p_season_name text)
CREATE OR REPLACE FUNCTION public.admin_start_new_season(p_admin_password text, p_season_name text DEFAULT NULL::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_now TIMESTAMPTZ := NOW();
  v_name TEXT;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  v_name := NULLIF(trim(coalesce(p_season_name, '')), '');
  IF v_name IS NULL THEN
    v_name := 'Saison ab ' || to_char(v_now AT TIME ZONE 'Europe/Berlin', 'DD.MM.YYYY');
  END IF;

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('season_started_at', v_now::text, v_now)
  ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value, updated_at = v_now;

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('season_name', v_name, v_now)
  ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value, updated_at = v_now;

  RETURN jsonb_build_object(
    'season_started_at', v_now::text,
    'season_name', v_name
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_start_new_season(p_admin_password text, p_season_name text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_start_new_season(p_admin_password text, p_season_name text) TO anon, authenticated;

-- public.admin_toggle_topic(p_admin_password text, p_topic_id uuid, p_is_active boolean)
CREATE OR REPLACE FUNCTION public.admin_toggle_topic(p_admin_password text, p_topic_id uuid, p_is_active boolean)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_admin(p_admin_password);
  UPDATE public.topics SET is_active = coalesce(p_is_active, TRUE) WHERE id = p_topic_id;
  RETURN TRUE;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_toggle_topic(p_admin_password text, p_topic_id uuid, p_is_active boolean) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_toggle_topic(p_admin_password text, p_topic_id uuid, p_is_active boolean) TO anon, authenticated;

-- public.admin_update_feedback(p_admin_password text, p_id uuid, p_priority text, p_status text, p_admin_note text)
CREATE OR REPLACE FUNCTION public.admin_update_feedback(p_admin_password text, p_id uuid, p_priority text DEFAULT NULL::text, p_status text DEFAULT NULL::text, p_admin_note text DEFAULT NULL::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_row public.feedback_items%ROWTYPE;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT * INTO v_row FROM public.feedback_items WHERE id = p_id;
  IF v_row.id IS NULL THEN
    RAISE EXCEPTION 'Einreichung nicht gefunden.';
  END IF;

  IF p_priority IS NOT NULL AND p_priority NOT IN ('low', 'medium', 'high') THEN
    RAISE EXCEPTION 'Ungültige Priorität.';
  END IF;
  IF p_status IS NOT NULL AND p_status NOT IN ('open', 'done') THEN
    RAISE EXCEPTION 'Ungültiger Status.';
  END IF;

  UPDATE public.feedback_items
  SET priority = coalesce(p_priority, priority),
      status = coalesce(p_status, status),
      admin_note = CASE
        WHEN p_admin_note IS NULL THEN admin_note
        ELSE NULLIF(trim(p_admin_note), '')
      END,
      updated_at = NOW()
  WHERE id = p_id
  RETURNING * INTO v_row;

  RETURN to_jsonb(v_row);
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_update_feedback(p_admin_password text, p_id uuid, p_priority text, p_status text, p_admin_note text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_update_feedback(p_admin_password text, p_id uuid, p_priority text, p_status text, p_admin_note text) TO anon, authenticated;

-- public.admin_update_group_code(p_admin_password text, p_new_code text)
CREATE OR REPLACE FUNCTION public.admin_update_group_code(p_admin_password text, p_new_code text)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_clean TEXT := upper(trim(coalesce(p_new_code, '')));
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  IF length(v_clean) < 4 OR length(v_clean) > 64 THEN
    RAISE EXCEPTION 'Der Gruppen-Zugangscode muss zwischen 4 und 64 Zeichen lang sein.';
  END IF;

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('group_access_code_hash', crypt(v_clean, gen_salt('bf')), NOW())
  ON CONFLICT (key) DO UPDATE
    SET value = EXCLUDED.value,
        updated_at = NOW();

  DELETE FROM public.app_settings WHERE key = 'group_access_code';

  RETURN TRUE;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_update_group_code(p_admin_password text, p_new_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_update_group_code(p_admin_password text, p_new_code text) TO anon, authenticated;

-- public.admin_update_password(p_admin_password text, p_new_password text)
CREATE OR REPLACE FUNCTION public.admin_update_password(p_admin_password text, p_new_password text)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  IF p_new_password IS NULL OR length(trim(p_new_password)) < 8 OR length(p_new_password) > 256 THEN
    RAISE EXCEPTION 'Das neue Admin-Passwort muss zwischen 8 und 256 Zeichen lang sein.';
  END IF;

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('admin_password_hash', crypt(p_new_password, gen_salt('bf')), NOW())
  ON CONFLICT (key) DO UPDATE
    SET value = EXCLUDED.value,
        updated_at = NOW();

  DELETE FROM public.admin_sessions
  WHERE token_hash <> public._hash_session_token(p_admin_password);

  RETURN TRUE;
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_update_password(p_admin_password text, p_new_password text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_update_password(p_admin_password text, p_new_password text) TO anon, authenticated;

-- public.admin_update_poll(p_admin_password text, p_poll_id uuid, p_question text, p_options text[], p_allow_multiple boolean, p_hide_results_until_voted boolean, p_ends_at timestamp with time zone)
CREATE OR REPLACE FUNCTION public.admin_update_poll(p_admin_password text, p_poll_id uuid, p_question text, p_options text[], p_allow_multiple boolean DEFAULT false, p_hide_results_until_voted boolean DEFAULT false, p_ends_at timestamp with time zone DEFAULT NULL::timestamp with time zone)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_question text := trim(coalesce(p_question, ''));
  v_clean_opts jsonb;
  v_opt_count integer;
  v_poll public.polls%ROWTYPE;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT * INTO v_poll
  FROM public.polls
  WHERE id = p_poll_id
  FOR UPDATE;

  IF v_poll.id IS NULL THEN
    RAISE EXCEPTION 'Umfrage nicht gefunden.';
  END IF;

  IF char_length(v_question) < 3 OR char_length(v_question) > 220 THEN
    RAISE EXCEPTION 'Die Frage muss zwischen 3 und 220 Zeichen lang sein.';
  END IF;

  SELECT COALESCE(jsonb_agg(left(trim(o), 80)), '[]'::jsonb)
  INTO v_clean_opts
  FROM unnest(COALESCE(p_options, ARRAY[]::text[])) AS o
  WHERE trim(coalesce(o, '')) <> '';

  v_opt_count := jsonb_array_length(v_clean_opts);
  IF v_opt_count < 2 OR v_opt_count > 6 THEN
    RAISE EXCEPTION 'Bitte gib zwischen 2 und 6 Antwortoptionen an.';
  END IF;

  IF p_ends_at IS NOT NULL
     AND p_ends_at IS DISTINCT FROM v_poll.ends_at
     AND p_ends_at <= NOW()
  THEN
    RAISE EXCEPTION 'Das Enddatum muss in der Zukunft liegen.';
  END IF;

  DELETE FROM public.poll_votes
  WHERE poll_id = p_poll_id
    AND option_index >= v_opt_count;

  UPDATE public.polls
  SET question = v_question,
      options = v_clean_opts,
      allow_multiple = COALESCE(p_allow_multiple, FALSE),
      hide_results_until_voted = COALESCE(p_hide_results_until_voted, FALSE),
      ends_at = p_ends_at
  WHERE id = p_poll_id
  RETURNING * INTO v_poll;

  RETURN public._build_poll_json(v_poll, NULL, TRUE);
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_update_poll(p_admin_password text, p_poll_id uuid, p_question text, p_options text[], p_allow_multiple boolean, p_hide_results_until_voted boolean, p_ends_at timestamp with time zone) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_update_poll(p_admin_password text, p_poll_id uuid, p_question text, p_options text[], p_allow_multiple boolean, p_hide_results_until_voted boolean, p_ends_at timestamp with time zone) TO anon, authenticated;

-- public.admin_update_user_access(p_admin_password text, p_user_id uuid, p_name text, p_email text, p_email_opt_in boolean)
CREATE OR REPLACE FUNCTION public.admin_update_user_access(p_admin_password text, p_user_id uuid, p_name text, p_email text DEFAULT NULL::text, p_email_opt_in boolean DEFAULT false)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
  IF v_clean_email IS NOT NULL AND (char_length(v_clean_email) > 254 OR v_clean_email !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$') THEN
    RAISE EXCEPTION 'Bitte gib eine gültige E-Mail-Adresse ein (max. 254 Zeichen).';
  END IF;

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
    'recovery_code', '',
    'has_recovery_code', TRUE,
    'created_at', v_user.created_at
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.admin_update_user_access(p_admin_password text, p_user_id uuid, p_name text, p_email text, p_email_opt_in boolean) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_update_user_access(p_admin_password text, p_user_id uuid, p_name text, p_email text, p_email_opt_in boolean) TO anon, authenticated;

-- public.admin_upsert_question(p_admin_password text, p_payload jsonb)
CREATE OR REPLACE FUNCTION public.admin_upsert_question(p_admin_password text, p_payload jsonb)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
$function$;
REVOKE ALL ON FUNCTION public.admin_upsert_question(p_admin_password text, p_payload jsonb) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_upsert_question(p_admin_password text, p_payload jsonb) TO anon, authenticated;

-- public.announce_duel_close(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.announce_duel_close(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_is_challenger BOOLEAN;
  v_my_next_round INTEGER;
  v_opp_next_round INTEGER;
  v_deadline TIMESTAMPTZ;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RAISE EXCEPTION 'Nur laufende Duelle können zum Abschluss angekündigt werden.';
  END IF;

  v_is_challenger := (p_user_id = v_duel.challenger_id);
  IF NOT v_is_challenger AND p_user_id <> v_duel.opponent_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  IF v_duel.close_announced_at IS NOT NULL THEN
    RAISE EXCEPTION 'Der Abschluss dieses Duells wurde bereits angekündigt.';
  END IF;

  v_my_next_round := public._duel_player_next_round(v_duel, p_user_id);
  v_opp_next_round := public._duel_player_next_round(
    v_duel,
    CASE WHEN v_is_challenger THEN v_duel.opponent_id ELSE v_duel.challenger_id END
  );

  IF v_opp_next_round IS NULL THEN
    RAISE EXCEPTION 'Dein Gegner hat bereits alle Runden abgeschlossen.';
  END IF;

  IF v_my_next_round IS NOT NULL AND v_my_next_round <= v_opp_next_round THEN
    RAISE EXCEPTION 'Du musst zuerst selbst weiter sein als dein Gegner (oder alle Runden beendet haben).';
  END IF;

  IF COALESCE(v_duel.last_activity_at, v_duel.updated_at, v_duel.created_at) > NOW() - INTERVAL '48 hours' THEN
    RAISE EXCEPTION 'Der Abschluss kann erst nach 48 Stunden Inaktivität angekündigt werden.';
  END IF;

  v_deadline := NOW() + INTERVAL '24 hours';

  UPDATE public.duels
  SET close_announced_at = NOW(),
      close_announced_by = p_user_id,
      close_deadline_at = v_deadline,
      updated_at = NOW()
  WHERE id = v_duel.id
  RETURNING * INTO v_duel;

  RETURN jsonb_build_object(
    'duel_id', v_duel.id,
    'close_announced_at', v_duel.close_announced_at,
    'close_announced_by', v_duel.close_announced_by,
    'close_deadline_at', v_duel.close_deadline_at
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.announce_duel_close(p_duel_id uuid, p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.announce_duel_close(p_duel_id uuid, p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.cancel_open_challenge(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.cancel_open_challenge(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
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
REVOKE ALL ON FUNCTION public.cancel_open_challenge(p_duel_id uuid, p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.cancel_open_challenge(p_duel_id uuid, p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.cast_poll_vote(p_user_id uuid, p_recovery_code text, p_poll_id uuid, p_option_indices integer[])
CREATE OR REPLACE FUNCTION public.cast_poll_vote(p_user_id uuid, p_recovery_code text, p_poll_id uuid, p_option_indices integer[])
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_poll public.polls%ROWTYPE;
  v_opt_count integer;
  v_clean_indices integer[];
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_poll FROM public.polls WHERE id = p_poll_id FOR UPDATE;
  IF v_poll.id IS NULL THEN
    RAISE EXCEPTION 'Umfrage nicht gefunden.';
  END IF;

  IF NOT v_poll.is_open OR (v_poll.ends_at IS NOT NULL AND v_poll.ends_at <= NOW()) THEN
    RAISE EXCEPTION 'Diese Umfrage ist bereits geschlossen.';
  END IF;

  v_opt_count := jsonb_array_length(v_poll.options);

  SELECT COALESCE(array_agg(DISTINCT idx ORDER BY idx), ARRAY[]::integer[])
  INTO v_clean_indices
  FROM unnest(COALESCE(p_option_indices, ARRAY[]::integer[])) AS idx
  WHERE idx >= 0 AND idx < v_opt_count;

  IF NOT v_poll.allow_multiple AND COALESCE(array_length(v_clean_indices, 1), 0) > 1 THEN
    RAISE EXCEPTION 'Bei dieser Umfrage ist nur eine Antwort erlaubt.';
  END IF;

  DELETE FROM public.poll_votes
  WHERE poll_id = p_poll_id AND user_id = p_user_id;

  IF COALESCE(array_length(v_clean_indices, 1), 0) > 0 THEN
    INSERT INTO public.poll_votes (poll_id, user_id, option_index, voted_at)
    SELECT p_poll_id, p_user_id, idx, NOW()
    FROM unnest(v_clean_indices) AS idx;
  END IF;

  RETURN public._build_poll_json(v_poll, p_user_id, FALSE);
END;
$function$;
REVOKE ALL ON FUNCTION public.cast_poll_vote(p_user_id uuid, p_recovery_code text, p_poll_id uuid, p_option_indices integer[]) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.cast_poll_vote(p_user_id uuid, p_recovery_code text, p_poll_id uuid, p_option_indices integer[]) TO anon, authenticated;

-- public.create_duel(p_challenger_id uuid, p_opponent_id uuid, p_duel_mode text, p_total_rounds integer, p_questions_per_round integer, p_difficulty text, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.create_duel(p_challenger_id uuid, p_opponent_id uuid, p_duel_mode text DEFAULT 'custom'::text, p_total_rounds integer DEFAULT 3, p_questions_per_round integer DEFAULT 5, p_difficulty text DEFAULT NULL::text, p_recovery_code text DEFAULT NULL::text)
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
REVOKE ALL ON FUNCTION public.create_duel(p_challenger_id uuid, p_opponent_id uuid, p_duel_mode text, p_total_rounds integer, p_questions_per_round integer, p_difficulty text, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.create_duel(p_challenger_id uuid, p_opponent_id uuid, p_duel_mode text, p_total_rounds integer, p_questions_per_round integer, p_difficulty text, p_recovery_code text) TO anon, authenticated;

-- public.create_open_challenge(p_challenger_id uuid, p_duel_mode text, p_difficulty text, p_topic_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.create_open_challenge(p_challenger_id uuid, p_duel_mode text DEFAULT 'blitz'::text, p_difficulty text DEFAULT NULL::text, p_topic_id uuid DEFAULT NULL::uuid, p_recovery_code text DEFAULT NULL::text)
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
REVOKE ALL ON FUNCTION public.create_open_challenge(p_challenger_id uuid, p_duel_mode text, p_difficulty text, p_topic_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.create_open_challenge(p_challenger_id uuid, p_duel_mode text, p_difficulty text, p_topic_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.delete_my_account(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.delete_my_account(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);
  RETURN public._perform_user_deletion(p_user_id);
END;
$function$;
REVOKE ALL ON FUNCTION public.delete_my_account(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.delete_my_account(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.finalize_expired_duel(p_duel_id uuid)
CREATE OR REPLACE FUNCTION public.finalize_expired_duel(p_duel_id uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_inactive_id UUID;
  v_is_challenger_inactive BOOLEAN;
  v_lost_points INTEGER := 0;
  v_deleted_points INTEGER := 0;
BEGIN
  SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id FOR UPDATE;
  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;
  IF v_duel.status <> 'active' THEN
    RETURN jsonb_build_object('status', v_duel.status, 'finalized', FALSE);
  END IF;
  IF v_duel.close_deadline_at IS NULL OR v_duel.close_deadline_at > NOW() THEN
    RAISE EXCEPTION 'Die 24-Stunden-Nachfrist ist noch nicht abgelaufen.';
  END IF;

  v_inactive_id := CASE
    WHEN v_duel.close_announced_by = v_duel.challenger_id THEN v_duel.opponent_id
    ELSE v_duel.challenger_id
  END;
  v_is_challenger_inactive := (v_inactive_id = v_duel.challenger_id);

  v_lost_points := CASE WHEN v_is_challenger_inactive THEN v_duel.challenger_score ELSE v_duel.opponent_score END;

  SELECT COALESCE(SUM(points), 0)::int INTO v_deleted_points
  FROM public.score_events
  WHERE duel_id = p_duel_id AND user_id = v_inactive_id;

  DELETE FROM public.score_events
  WHERE duel_id = p_duel_id AND user_id = v_inactive_id;

  IF v_deleted_points = 0 AND v_lost_points > 0 THEN
    INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
    VALUES (v_inactive_id, -v_lost_points, 'duel_bonus', NULL, p_duel_id, NOW());
  END IF;

  UPDATE public.duels
  SET status = 'aborted',
      forfeited_by = v_inactive_id,
      current_turn_user_id = NULL,
      challenger_score = CASE WHEN v_is_challenger_inactive THEN 0 ELSE challenger_score END,
      opponent_score = CASE WHEN v_is_challenger_inactive THEN opponent_score ELSE 0 END,
      updated_at = NOW()
  WHERE id = v_duel.id
  RETURNING * INTO v_duel;

  RETURN jsonb_build_object(
    'duel_id', v_duel.id,
    'status', v_duel.status,
    'forfeited_by', v_inactive_id,
    'lost_points', v_lost_points,
    'finalized', TRUE
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.finalize_expired_duel(p_duel_id uuid) FROM PUBLIC, anon, authenticated;

-- public.forfeit_duel(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.forfeit_duel(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_is_challenger BOOLEAN;
  v_lost_points INTEGER := 0;
  v_deleted_points INTEGER := 0;
  v_new_challenger_score INTEGER;
  v_new_opponent_score INTEGER;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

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

  v_new_challenger_score := CASE WHEN v_is_challenger THEN 0 ELSE v_duel.challenger_score END;
  v_new_opponent_score := CASE WHEN v_is_challenger THEN v_duel.opponent_score ELSE 0 END;

  IF v_new_challenger_score = 0
     AND v_new_opponent_score = 0
     AND v_lost_points = 0
     AND NOT EXISTS (SELECT 1 FROM public.score_events se WHERE se.duel_id = p_duel_id)
     AND NOT EXISTS (SELECT 1 FROM public.player_hearts ph WHERE ph.duel_id = p_duel_id)
  THEN
    DELETE FROM public.duels WHERE id = v_duel.id;

    RETURN jsonb_build_object(
      'duel_id', v_duel.id,
      'status', 'aborted',
      'deleted', TRUE,
      'forfeited_by', p_user_id,
      'lost_points', 0
    );
  END IF;

  UPDATE public.duels
  SET status = 'aborted',
      forfeited_by = p_user_id,
      current_turn_user_id = NULL,
      challenger_score = v_new_challenger_score,
      opponent_score = v_new_opponent_score,
      updated_at = NOW()
  WHERE id = v_duel.id
  RETURNING * INTO v_duel;

  RETURN jsonb_build_object(
    'duel_id', v_duel.id,
    'status', v_duel.status,
    'deleted', FALSE,
    'forfeited_by', v_duel.forfeited_by,
    'lost_points', v_lost_points
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.forfeit_duel(p_duel_id uuid, p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.forfeit_duel(p_duel_id uuid, p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_active_polls(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_active_polls(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  RETURN COALESCE(
    (
      SELECT jsonb_agg(
        public._build_poll_json(p, p_user_id, FALSE)
        ORDER BY
          (p.is_open AND (p.ends_at IS NULL OR p.ends_at > NOW())) DESC,
          p.created_at DESC
      )
      FROM public.polls p
      WHERE (p.is_open AND (p.ends_at IS NULL OR p.ends_at > NOW()))
         OR COALESCE(p.ends_at, p.created_at) >= NOW() - INTERVAL '2 days'
    ),
    '[]'::jsonb
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_active_polls(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_active_polls(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_activity_feed(p_user_id uuid, p_recovery_code text, p_limit integer)
CREATE OR REPLACE FUNCTION public.get_activity_feed(p_user_id uuid, p_recovery_code text, p_limit integer DEFAULT 10)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_limit integer := GREATEST(1, LEAST(20, COALESCE(p_limit, 10)));
  v_raw text;
  v_enabled_kinds text[] := ARRAY['duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'new_topic'];
  v_default_user_kinds text[] := ARRAY['duel_completed', 'daily_completed', 'joker_won', 'duel_reaction'];
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT value INTO v_raw
  FROM public.app_settings
  WHERE key = 'activity_feed_enabled_kinds';

  IF v_raw IS NOT NULL AND trim(v_raw) <> '' THEN
    BEGIN
      SELECT COALESCE(array_agg(DISTINCT elem), ARRAY[]::text[])
      INTO v_enabled_kinds
      FROM jsonb_array_elements_text(v_raw::jsonb) AS elem
      WHERE elem IN ('duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'new_topic');
    EXCEPTION WHEN others THEN
      v_enabled_kinds := ARRAY['duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'new_topic'];
    END;
  END IF;

  IF COALESCE(array_length(v_enabled_kinds, 1), 0) = 0 THEN
    RETURN '[]'::jsonb;
  END IF;

  RETURN COALESCE(
    (
      WITH feed AS (
        SELECT
          'duel:' || d.id::text AS id,
          'duel_completed' AS kind,
          d.updated_at AS created_at,
          COALESCE(u1.name, 'Spieler ausgetreten') AS actor_name,
          COALESCE(u2.name, 'Spieler ausgetreten') AS target_name,
          GREATEST(d.challenger_score, d.opponent_score)::int AS score_a,
          LEAST(d.challenger_score, d.opponent_score)::int AS score_b,
          CASE
            WHEN d.challenger_score = d.opponent_score THEN 'draw'
            ELSE 'win'
          END AS outcome,
          NULL::text AS detail,
          NULL::int AS value_int,
          (CASE
            WHEN d.challenger_score >= d.opponent_score THEN COALESCE(u1.name, 'Spieler ausgetreten')
            ELSE COALESCE(u2.name, 'Spieler ausgetreten')
          END) AS winner_name,
          (CASE
            WHEN d.challenger_score >= d.opponent_score THEN COALESCE(u2.name, 'Spieler ausgetreten')
            ELSE COALESCE(u1.name, 'Spieler ausgetreten')
          END) AS loser_name
        FROM public.duels d
        LEFT JOIN public.users u1 ON u1.id = d.challenger_id
        LEFT JOIN public.users u2 ON u2.id = d.opponent_id
        WHERE 'duel_completed' = ANY(v_enabled_kinds)
          AND d.status = 'completed'
          AND d.updated_at >= NOW() - INTERVAL '7 days'
          AND (
            u1.id IS NULL
            OR (
              COALESCE(u1.show_in_activity_feed, TRUE) = TRUE
              AND 'duel_completed' = ANY(COALESCE(u1.activity_feed_kinds, v_default_user_kinds))
            )
          )
          AND (
            u2.id IS NULL
            OR (
              COALESCE(u2.show_in_activity_feed, TRUE) = TRUE
              AND 'duel_completed' = ANY(COALESCE(u2.activity_feed_kinds, v_default_user_kinds))
            )
          )

        UNION ALL

        SELECT
          'daily:' || dca.challenge_date::text || ':' || dca.user_id::text AS id,
          'daily_completed' AS kind,
          dca.completed_at AS created_at,
          COALESCE(u.name, 'Spieler ausgetreten') AS actor_name,
          NULL::text AS target_name,
          dca.correct_count::int AS score_a,
          5 AS score_b,
          CASE WHEN COALESCE(dca.bonus_awarded, 0) > 0 THEN 'streak' ELSE 'normal' END AS outcome,
          NULL::text AS detail,
          dca.points_earned::int AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM public.daily_challenge_attempts dca
        JOIN public.users u ON u.id = dca.user_id
        WHERE 'daily_completed' = ANY(v_enabled_kinds)
          AND COALESCE(u.is_bot, FALSE) = FALSE
          AND COALESCE(u.show_in_activity_feed, TRUE) = TRUE
          AND 'daily_completed' = ANY(COALESCE(u.activity_feed_kinds, v_default_user_kinds))
          AND dca.completed_at >= NOW() - INTERVAL '7 days'

        UNION ALL

        SELECT
          'joker:' || dja.award_date::text || ':' || dja.user_id::text AS id,
          'joker_won' AS kind,
          dja.awarded_at AS created_at,
          COALESCE(u.name, 'Spieler ausgetreten') AS actor_name,
          NULL::text AS target_name,
          dja.points::int AS score_a,
          NULL::int AS score_b,
          'win' AS outcome,
          to_char(dja.award_date, 'DD.MM.') AS detail,
          1 AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM public.daily_joker_awards dja
        JOIN public.users u ON u.id = dja.user_id
        WHERE 'joker_won' = ANY(v_enabled_kinds)
          AND COALESCE(u.is_bot, FALSE) = FALSE
          AND COALESCE(u.show_in_activity_feed, TRUE) = TRUE
          AND 'joker_won' = ANY(COALESCE(u.activity_feed_kinds, v_default_user_kinds))
          AND dja.awarded_at >= NOW() - INTERVAL '7 days'

        UNION ALL

        SELECT
          'react:' || dr.id::text AS id,
          'duel_reaction' AS kind,
          dr.created_at AS created_at,
          COALESCE(us.name, 'Spieler ausgetreten') AS actor_name,
          CASE
            WHEN d.challenger_id = dr.sender_id THEN COALESCE(u2.name, 'Spieler ausgetreten')
            ELSE COALESCE(u1.name, 'Spieler ausgetreten')
          END AS target_name,
          NULL::int AS score_a,
          NULL::int AS score_b,
          NULL::text AS outcome,
          dr.reaction_key AS detail,
          NULL::int AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM public.duel_reactions dr
        JOIN public.duels d ON d.id = dr.duel_id
        LEFT JOIN public.users us ON us.id = dr.sender_id
        LEFT JOIN public.users u1 ON u1.id = d.challenger_id
        LEFT JOIN public.users u2 ON u2.id = d.opponent_id
        WHERE 'duel_reaction' = ANY(v_enabled_kinds)
          AND dr.created_at >= NOW() - INTERVAL '7 days'
          AND (
            us.id IS NULL
            OR (
              COALESCE(us.show_in_activity_feed, TRUE) = TRUE
              AND 'duel_reaction' = ANY(COALESCE(us.activity_feed_kinds, v_default_user_kinds))
            )
          )

        UNION ALL

        SELECT
          'topic:' || t.id::text AS id,
          'new_topic' AS kind,
          t.created_at AS created_at,
          t.name AS actor_name,
          NULL::text AS target_name,
          (SELECT COUNT(*)::int FROM public.questions q WHERE q.topic_id = t.id) AS score_a,
          NULL::int AS score_b,
          CASE WHEN COALESCE(t.is_special, FALSE) THEN 'special' ELSE 'standard' END AS outcome,
          NULL::text AS detail,
          NULL::int AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM public.topics t
        WHERE 'new_topic' = ANY(v_enabled_kinds)
          AND t.is_active = TRUE
          AND t.created_at >= NOW() - INTERVAL '7 days'
      )
      SELECT jsonb_agg(
        jsonb_build_object(
          'id', f.id,
          'kind', f.kind,
          'created_at', f.created_at,
          'actor_name', f.actor_name,
          'target_name', f.target_name,
          'winner_name', f.winner_name,
          'loser_name', f.loser_name,
          'score_a', f.score_a,
          'score_b', f.score_b,
          'outcome', f.outcome,
          'detail', f.detail,
          'value_int', f.value_int
        )
        ORDER BY f.created_at DESC
      )
      FROM (
        SELECT * FROM feed ORDER BY created_at DESC LIMIT v_limit
      ) f
    ),
    '[]'::jsonb
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_activity_feed(p_user_id uuid, p_recovery_code text, p_limit integer) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_activity_feed(p_user_id uuid, p_recovery_code text, p_limit integer) TO anon, authenticated;

-- public.get_daily_challenge_status(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_daily_challenge_status(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_today DATE := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_yesterday DATE := v_today - 1;
  v_today_attempt public.daily_challenge_attempts%ROWTYPE;
  v_yesterday_streak INTEGER := 0;
  v_display_streak INTEGER := 0;
  v_participants INTEGER := 0;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_today_attempt
  FROM public.daily_challenge_attempts
  WHERE challenge_date = v_today AND user_id = p_user_id;

  SELECT COUNT(*)::int INTO v_participants
  FROM public.daily_challenge_attempts
  WHERE challenge_date = v_today;

  IF v_today_attempt.user_id IS NOT NULL THEN
    v_display_streak := v_today_attempt.streak_day;
  ELSE
    SELECT streak_day INTO v_yesterday_streak
    FROM public.daily_challenge_attempts
    WHERE challenge_date = v_yesterday AND user_id = p_user_id;

    -- Nach Tag 3 (Bonus erhalten) startet die nächste Runde wieder bei 0 -> nächster Abschluss ist Tag 1
    IF coalesce(v_yesterday_streak, 0) IN (1, 2) THEN
      v_display_streak := v_yesterday_streak;
    ELSE
      v_display_streak := 0;
    END IF;
  END IF;

  RETURN jsonb_build_object(
    'challenge_date', v_today,
    'completed_today', (v_today_attempt.user_id IS NOT NULL),
    'current_streak', v_display_streak,
    'participants_count', v_participants,
    'today_correct', v_today_attempt.correct_count,
    'today_points', v_today_attempt.points_earned,
    'today_bonus', v_today_attempt.bonus_awarded,
    'today_streak_day', v_today_attempt.streak_day
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_daily_challenge_status(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_daily_challenge_status(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_duel_full_review(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_duel_full_review(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
$function$;
REVOKE ALL ON FUNCTION public.get_duel_full_review(p_duel_id uuid, p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_duel_full_review(p_duel_id uuid, p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_duel_reactions_for_user(p_user_id uuid, p_recovery_code text, p_duel_ids uuid[])
CREATE OR REPLACE FUNCTION public.get_duel_reactions_for_user(p_user_id uuid, p_recovery_code text, p_duel_ids uuid[])
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  IF p_duel_ids IS NULL OR COALESCE(array_length(p_duel_ids, 1), 0) = 0 THEN
    RETURN '[]'::jsonb;
  END IF;

  RETURN COALESCE(
    (
      SELECT jsonb_agg(
        jsonb_build_object(
          'duel_id', dr.duel_id,
          'sender_id', dr.sender_id,
          'sender_name', COALESCE(u.name, 'Spieler ausgetreten'),
          'reaction_key', dr.reaction_key,
          'created_at', dr.created_at
        )
        ORDER BY dr.created_at ASC
      )
      FROM public.duel_reactions dr
      JOIN public.duels d ON d.id = dr.duel_id
      LEFT JOIN public.users u ON u.id = dr.sender_id
      WHERE dr.duel_id = ANY(p_duel_ids)
        AND (d.challenger_id = p_user_id OR d.opponent_id = p_user_id)
    ),
    '[]'::jsonb
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_duel_reactions_for_user(p_user_id uuid, p_recovery_code text, p_duel_ids uuid[]) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_duel_reactions_for_user(p_user_id uuid, p_recovery_code text, p_duel_ids uuid[]) TO anon, authenticated;

-- public.get_group_code_for_invite(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_group_code_for_invite(p_user_id uuid, p_recovery_code text)
 RETURNS text
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);
  RETURN '';
END;
$function$;
REVOKE ALL ON FUNCTION public.get_group_code_for_invite(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_group_code_for_invite(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_invite_info(p_ref_user_id uuid)
CREATE OR REPLACE FUNCTION public.get_invite_info(p_ref_user_id uuid)
 RETURNS jsonb
 LANGUAGE sql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
  SELECT jsonb_build_object(
    'inviter_id', u.id,
    'inviter_name', u.name
  )
  FROM public.users u
  WHERE u.id = p_ref_user_id
  LIMIT 1;
$function$;
REVOKE ALL ON FUNCTION public.get_invite_info(p_ref_user_id uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_invite_info(p_ref_user_id uuid) TO anon, authenticated;

-- public.get_leaderboard(p_period text, p_all_seasons boolean)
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
      COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed', 'mixed_8', 'daily'))::BIGINT AS answered_count,
      COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed', 'mixed_8', 'daily') AND se.points > 0)::BIGINT AS correct_count
    FROM public.score_events se
    WHERE v_start_utc IS NULL OR se.earned_at >= v_start_utc
    GROUP BY se.user_id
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
      COALESCE(sa.answered_count, 0)::BIGINT AS answered_count,
      COALESCE(sa.correct_count, 0)::BIGINT AS correct_count,
      COALESCE(ht.hearts_count, 0)::BIGINT AS hearts_count
    FROM public.users u
    LEFT JOIN score_agg sa ON sa.user_id = u.id
    LEFT JOIN hearts_agg ht ON ht.user_id = u.id
    WHERE NOT COALESCE(u.is_bot, FALSE)
      AND (COALESCE(sa.total_points, 0) > 0 OR COALESCE(sa.answered_count, 0) > 0)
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
REVOKE ALL ON FUNCTION public.get_leaderboard(p_period text, p_all_seasons boolean) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_leaderboard(p_period text, p_all_seasons boolean) TO anon, authenticated;

-- public.get_my_activity_feed_kinds(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_my_activity_feed_kinds(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_show boolean := TRUE;
  v_kinds text[];
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT
    COALESCE(show_in_activity_feed, TRUE),
    COALESCE(activity_feed_kinds, ARRAY['duel_completed', 'daily_completed', 'joker_won', 'duel_reaction']::text[])
  INTO v_show, v_kinds
  FROM public.users
  WHERE id = p_user_id;

  IF NOT COALESCE(v_show, TRUE) THEN
    RETURN '[]'::jsonb;
  END IF;

  RETURN COALESCE(
    (
      SELECT jsonb_agg(DISTINCT k ORDER BY k)
      FROM unnest(COALESCE(v_kinds, ARRAY[]::text[])) AS k
      WHERE k IN ('duel_completed', 'daily_completed', 'joker_won', 'duel_reaction')
    ),
    '[]'::jsonb
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_activity_feed_kinds(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_activity_feed_kinds(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_my_activity_feed_visibility(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_my_activity_feed_visibility(p_user_id uuid, p_recovery_code text)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_show boolean := TRUE;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT COALESCE(show_in_activity_feed, TRUE) INTO v_show
  FROM public.users
  WHERE id = p_user_id;

  RETURN COALESCE(v_show, TRUE);
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_activity_feed_visibility(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_activity_feed_visibility(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_my_daily_challenge_stats(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_my_daily_challenge_stats(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_today DATE := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_yesterday DATE := v_today - 1;
  v_participations INTEGER := 0;
  v_completed_streaks INTEGER := 0;
  v_total_bonus_points INTEGER := 0;
  v_total_correct INTEGER := 0;
  v_today_streak INTEGER := NULL;
  v_yesterday_streak INTEGER := NULL;
  v_current_streak INTEGER := 0;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT
    COUNT(*)::int,
    COUNT(*) FILTER (WHERE bonus_awarded > 0)::int,
    COALESCE(SUM(bonus_awarded), 0)::int,
    COALESCE(SUM(correct_count), 0)::int
  INTO
    v_participations,
    v_completed_streaks,
    v_total_bonus_points,
    v_total_correct
  FROM public.daily_challenge_attempts
  WHERE user_id = p_user_id;

  SELECT streak_day INTO v_today_streak
  FROM public.daily_challenge_attempts
  WHERE challenge_date = v_today AND user_id = p_user_id;

  IF v_today_streak IS NOT NULL THEN
    v_current_streak := v_today_streak;
  ELSE
    SELECT streak_day INTO v_yesterday_streak
    FROM public.daily_challenge_attempts
    WHERE challenge_date = v_yesterday AND user_id = p_user_id;

    IF COALESCE(v_yesterday_streak, 0) IN (1, 2) THEN
      v_current_streak := v_yesterday_streak;
    ELSE
      v_current_streak := 0;
    END IF;
  END IF;

  RETURN jsonb_build_object(
    'participations', v_participations,
    'completed_streaks', v_completed_streaks,
    'total_bonus_points', v_total_bonus_points,
    'total_correct', v_total_correct,
    'current_streak', v_current_streak
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_daily_challenge_stats(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_daily_challenge_stats(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_my_difficulty_stats(p_user_id uuid, p_recovery_code text)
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

-- public.get_my_duel_stats(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_my_duel_stats(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_played INTEGER := 0;
  v_won INTEGER := 0;
  v_lost INTEGER := 0;
  v_drawn INTEGER := 0;
  v_win_rate INTEGER := 0;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT
    COUNT(*)::int,
    COUNT(*) FILTER (
      WHERE (d.challenger_id = p_user_id AND d.challenger_score > d.opponent_score)
         OR (d.opponent_id = p_user_id AND d.opponent_score > d.challenger_score)
    )::int,
    COUNT(*) FILTER (
      WHERE (d.challenger_id = p_user_id AND d.challenger_score < d.opponent_score)
         OR (d.opponent_id = p_user_id AND d.opponent_score < d.challenger_score)
    )::int,
    COUNT(*) FILTER (
      WHERE d.challenger_score = d.opponent_score
    )::int
  INTO v_played, v_won, v_lost, v_drawn
  FROM public.duels d
  WHERE d.status = 'completed'
    AND (d.challenger_id = p_user_id OR d.opponent_id = p_user_id);

  IF v_played > 0 THEN
    v_win_rate := ROUND((v_won * 100.0) / v_played)::int;
  END IF;

  RETURN jsonb_build_object(
    'played', v_played,
    'won', v_won,
    'lost', v_lost,
    'drawn', v_drawn,
    'win_rate', v_win_rate
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_duel_stats(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_duel_stats(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_my_feedback(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_my_feedback(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_result JSONB;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT coalesce(
    jsonb_agg(
      jsonb_build_object(
        'id', f.id,
        'user_id', f.user_id,
        'player_name', f.player_name,
        'category', f.category,
        'message', f.message,
        'status', f.status,
        'priority', f.priority,
        'admin_note', f.admin_note,
        'created_at', f.created_at,
        'updated_at', f.updated_at
      )
      ORDER BY f.created_at DESC
    ),
    '[]'::jsonb
  )
  INTO v_result
  FROM public.feedback_items f
  WHERE f.user_id = p_user_id;

  RETURN v_result;
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_feedback(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_feedback(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_my_hearts(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_my_hearts(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_total INTEGER;
  v_unread INTEGER;
  v_items JSONB;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT
    COUNT(*)::int,
    COUNT(*) FILTER (WHERE NOT is_read)::int
  INTO v_total, v_unread
  FROM public.player_hearts
  WHERE recipient_id = p_user_id;

  SELECT coalesce(
    jsonb_agg(
      jsonb_build_object(
        'id', h.id,
        'sender_id', h.sender_id,
        'sender_name', h.sender_name,
        'recipient_id', h.recipient_id,
        'message', h.message,
        'duel_id', h.duel_id,
        'is_read', h.is_read,
        'created_at', h.created_at
      )
      ORDER BY h.created_at DESC
    ),
    '[]'::jsonb
  )
  INTO v_items
  FROM (
    SELECT * FROM public.player_hearts
    WHERE recipient_id = p_user_id
    ORDER BY created_at DESC
    LIMIT 50
  ) h;

  RETURN jsonb_build_object(
    'total_received', v_total,
    'unread_count', v_unread,
    'items', v_items
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_hearts(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_hearts(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_my_profile_insights(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_my_profile_insights(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_min_answered INTEGER := 10;
  v_topic_count_10 INTEGER := 0;
  v_topic_count_3 INTEGER := 0;
  v_favorite_topics JSONB := '[]'::jsonb;
  v_strengths JSONB := '[]'::jsonb;
  v_weaknesses JSONB := '[]'::jsonb;
  v_strength_ids UUID[] := ARRAY[]::UUID[];
  v_timed_count INTEGER := 0;
  v_avg_ms INTEGER := NULL;
  v_fastest_correct_ms INTEGER := NULL;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  WITH fav_rows AS (
    SELECT
      t.id AS topic_id,
      t.name AS topic_name,
      COUNT(*)::int AS answered,
      COUNT(*) FILTER (WHERE se.points > 0)::int AS correct,
      ROUND((COUNT(*) FILTER (WHERE se.points > 0) * 100.0) / COUNT(*))::int AS accuracy
    FROM public.score_events se
    JOIN public.topics t ON t.id = se.topic_id
    WHERE se.user_id = p_user_id
      AND se.mode IN ('single', 'mixed', 'mixed_8', 'daily')
      AND se.topic_id IS NOT NULL
    GROUP BY t.id, t.name
    ORDER BY answered DESC, accuracy DESC, lower(topic_name) ASC
    LIMIT 3
  )
  SELECT coalesce(jsonb_agg(jsonb_build_object(
    'topic_id', topic_id,
    'topic_name', topic_name,
    'answered', answered,
    'correct', correct,
    'accuracy', accuracy
  ) ORDER BY answered DESC, accuracy DESC, lower(topic_name) ASC), '[]'::jsonb)
  INTO v_favorite_topics
  FROM fav_rows;

  SELECT
    COUNT(*) FILTER (WHERE cnt >= 10)::int,
    COUNT(*) FILTER (WHERE cnt >= 3)::int
  INTO v_topic_count_10, v_topic_count_3
  FROM (
    SELECT se.topic_id, COUNT(*)::int AS cnt
    FROM public.score_events se
    WHERE se.user_id = p_user_id
      AND se.mode IN ('single', 'mixed', 'mixed_8', 'daily')
      AND se.topic_id IS NOT NULL
    GROUP BY se.topic_id
  ) sub;

  IF v_topic_count_10 >= 2 THEN
    v_min_answered := 10;
  ELSIF v_topic_count_3 >= 2 THEN
    v_min_answered := 3;
  ELSE
    v_min_answered := 1;
  END IF;

  WITH topic_stats AS (
    SELECT
      t.id AS topic_id,
      t.name AS topic_name,
      COUNT(*)::int AS answered,
      COUNT(*) FILTER (WHERE se.points > 0)::int AS correct,
      ROUND((COUNT(*) FILTER (WHERE se.points > 0) * 100.0) / COUNT(*))::int AS accuracy
    FROM public.score_events se
    JOIN public.topics t ON t.id = se.topic_id
    WHERE se.user_id = p_user_id
      AND se.mode IN ('single', 'mixed', 'mixed_8', 'daily')
      AND se.topic_id IS NOT NULL
    GROUP BY t.id, t.name
    HAVING COUNT(*) >= v_min_answered
  ),
  top_rows AS (
    SELECT * FROM topic_stats
    ORDER BY accuracy DESC, answered DESC, lower(topic_name) ASC
    LIMIT 3
  )
  SELECT
    coalesce(jsonb_agg(jsonb_build_object(
      'topic_id', topic_id,
      'topic_name', topic_name,
      'answered', answered,
      'correct', correct,
      'accuracy', accuracy
    ) ORDER BY accuracy DESC, answered DESC, lower(topic_name) ASC), '[]'::jsonb),
    coalesce(array_agg(topic_id), ARRAY[]::UUID[])
  INTO v_strengths, v_strength_ids
  FROM top_rows;

  WITH topic_stats AS (
    SELECT
      t.id AS topic_id,
      t.name AS topic_name,
      COUNT(*)::int AS answered,
      COUNT(*) FILTER (WHERE se.points > 0)::int AS correct,
      ROUND((COUNT(*) FILTER (WHERE se.points > 0) * 100.0) / COUNT(*))::int AS accuracy
    FROM public.score_events se
    JOIN public.topics t ON t.id = se.topic_id
    WHERE se.user_id = p_user_id
      AND se.mode IN ('single', 'mixed', 'mixed_8', 'daily')
      AND se.topic_id IS NOT NULL
      AND NOT (t.id = ANY(v_strength_ids))
    GROUP BY t.id, t.name
    HAVING COUNT(*) >= v_min_answered
  ),
  bottom_rows AS (
    SELECT * FROM topic_stats
    ORDER BY accuracy ASC, answered DESC, lower(topic_name) ASC
    LIMIT 3
  )
  SELECT
    coalesce(jsonb_agg(jsonb_build_object(
      'topic_id', topic_id,
      'topic_name', topic_name,
      'answered', answered,
      'correct', correct,
      'accuracy', accuracy
    ) ORDER BY accuracy ASC, answered DESC, lower(topic_name) ASC), '[]'::jsonb)
  INTO v_weaknesses
  FROM bottom_rows;

  SELECT
    COUNT(*)::int,
    ROUND(AVG(LEAST(47000, GREATEST(0, qa.elapsed_ms_server))))::int
  INTO v_timed_count, v_avg_ms
  FROM public.question_attempts qa
  WHERE qa.user_id = p_user_id
    AND qa.elapsed_ms_server IS NOT NULL
    AND qa.elapsed_ms_server >= 0
    AND qa.elapsed_ms_server <= 47000;

  SELECT
    MIN(GREATEST(0, qa.elapsed_ms_server))::int
  INTO v_fastest_correct_ms
  FROM public.question_attempts qa
  LEFT JOIN public.questions q
    ON q.id = qa.question_id
  LEFT JOIN public.user_question_history h
    ON h.user_id = qa.user_id
   AND h.question_id = qa.question_id
  WHERE qa.user_id = p_user_id
    AND qa.elapsed_ms_server IS NOT NULL
    AND qa.elapsed_ms_server >= 0
    AND qa.elapsed_ms_server <= 47000
    AND (
      (qa.selected_option IS NOT NULL AND qa.selected_option = q.correct_option)
      OR (qa.selected_option IS NULL AND h.is_correct = TRUE)
    );

  RETURN jsonb_build_object(
    'favorite_topics', v_favorite_topics,
    'strengths', v_strengths,
    'weaknesses', v_weaknesses,
    'timed_answers_count', v_timed_count,
    'avg_response_ms', v_avg_ms,
    'fastest_correct_ms', v_fastest_correct_ms
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_profile_insights(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_profile_insights(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_my_referrals(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_my_referrals(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_norm_code TEXT;
  v_exists BOOLEAN;
  v_result JSONB;
BEGIN
  v_norm_code := upper(regexp_replace(coalesce(p_recovery_code, ''), '[^A-Za-z0-9]', '', 'g'));

  SELECT EXISTS (
    SELECT 1 FROM public.users
    WHERE id = p_user_id
      AND upper(replace(recovery_code, '-', '')) = v_norm_code
  ) INTO v_exists;

  IF NOT v_exists THEN
    RAISE EXCEPTION 'Profil oder Wiederherstellungscode ungültig.';
  END IF;

  SELECT coalesce(jsonb_agg(row_to_json(sub)), '[]'::jsonb)
  INTO v_result
  FROM (
    SELECT id, name, created_at
    FROM public.users
    WHERE invited_by = p_user_id
    ORDER BY created_at DESC
  ) sub;

  RETURN v_result;
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_referrals(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_referrals(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_my_streak(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_my_streak(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);

  RETURN jsonb_build_object(
    'current_streak', coalesce(v_user.mixed_streak_current, 0),
    'progress_in_block', coalesce(v_user.mixed_streak_current, 0) % 5,
    'block_points', coalesce(v_user.mixed_streak_points, 0),
    'best_streak', coalesce(v_user.mixed_streak_best, 0),
    'total_streaks', coalesce(v_user.mixed_streak_count, 0)
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_streak(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_streak(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_my_time_jokers(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_my_time_jokers(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_awards_count INTEGER := 0;
  v_recent_dates JSONB := '[]'::jsonb;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);
  PERFORM public._settle_daily_jokers();

  SELECT * INTO v_user FROM public.users WHERE id = p_user_id;

  SELECT COUNT(*)::int INTO v_awards_count
  FROM public.daily_joker_awards
  WHERE user_id = p_user_id;

  SELECT COALESCE(jsonb_agg(d.award_date ORDER BY d.award_date DESC), '[]'::jsonb)
  INTO v_recent_dates
  FROM (
    SELECT award_date
    FROM public.daily_joker_awards
    WHERE user_id = p_user_id
    ORDER BY award_date DESC
    LIMIT 5
  ) d;

  RETURN jsonb_build_object(
    'time_jokers', COALESCE(v_user.time_jokers, 0),
    'max_jokers', 10,
    'bonus_seconds', 20,
    'total_daily_wins', v_awards_count,
    'recent_win_dates', v_recent_dates
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_time_jokers(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_time_jokers(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.get_season_info()
CREATE OR REPLACE FUNCTION public.get_season_info()
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_started_at TEXT;
  v_name TEXT;
BEGIN
  SELECT value INTO v_started_at FROM public.app_settings WHERE key = 'season_started_at';
  SELECT value INTO v_name FROM public.app_settings WHERE key = 'season_name';

  RETURN jsonb_build_object(
    'season_started_at', NULLIF(trim(coalesce(v_started_at, '')), ''),
    'season_name', NULLIF(trim(coalesce(v_name, '')), '')
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_season_info() FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_season_info() TO anon, authenticated;

-- public.get_topics()
CREATE OR REPLACE FUNCTION public.get_topics()
 RETURNS TABLE(id uuid, name text, is_active boolean, question_count bigint)
 LANGUAGE sql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
$function$;
REVOKE ALL ON FUNCTION public.get_topics() FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_topics() TO anon, authenticated;

-- public.get_unplayed_questions(p_user_id uuid, p_topic_id uuid, p_limit integer, p_difficulty text, p_topic_ids uuid[], p_recovery_code text)
CREATE OR REPLACE FUNCTION public.get_unplayed_questions(p_user_id uuid, p_topic_id uuid DEFAULT NULL::uuid, p_limit integer DEFAULT 6, p_difficulty text DEFAULT NULL::text, p_topic_ids uuid[] DEFAULT NULL::uuid[], p_recovery_code text DEFAULT NULL::text)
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
REVOKE ALL ON FUNCTION public.get_unplayed_questions(p_user_id uuid, p_topic_id uuid, p_limit integer, p_difficulty text, p_topic_ids uuid[], p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_unplayed_questions(p_user_id uuid, p_topic_id uuid, p_limit integer, p_difficulty text, p_topic_ids uuid[], p_recovery_code text) TO anon, authenticated;

-- public.list_open_challenges(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.list_open_challenges(p_user_id uuid, p_recovery_code text)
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
REVOKE ALL ON FUNCTION public.list_open_challenges(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.list_open_challenges(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.list_players_public()
CREATE OR REPLACE FUNCTION public.list_players_public()
 RETURNS TABLE(id uuid, name text, created_at timestamp with time zone, last_active_at timestamp with time zone, is_online boolean)
 LANGUAGE sql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
  SELECT
    u.id,
    u.name,
    u.created_at,
    u.last_active_at,
    coalesce(u.last_active_at >= (NOW() - INTERVAL '5 minutes'), FALSE) AS is_online
  FROM public.users u
  ORDER BY
    coalesce(u.last_active_at >= (NOW() - INTERVAL '5 minutes'), FALSE) DESC,
    u.last_active_at DESC NULLS LAST,
    lower(u.name) ASC;
$function$;
REVOKE ALL ON FUNCTION public.list_players_public() FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.list_players_public() TO anon, authenticated;

-- public.list_user_duels(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.list_user_duels(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_expired RECORD;
  v_result JSONB;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  FOR v_expired IN
    SELECT id FROM public.duels
    WHERE (challenger_id = p_user_id OR opponent_id = p_user_id)
      AND status = 'active'
      AND close_deadline_at IS NOT NULL
      AND close_deadline_at <= NOW()
  LOOP
    PERFORM public.finalize_expired_duel(v_expired.id);
  END LOOP;

  SELECT coalesce(jsonb_agg(row_to_json(sub) ORDER BY sub.sort_order ASC, sub.updated_at DESC), '[]'::jsonb)
  INTO v_result
  FROM (
    SELECT
      d.id,
      d.challenger_id,
      coalesce(uc.name, 'Spieler ausgetreten') AS challenger_name,
      d.opponent_id,
      coalesce(uo.name, 'Spieler ausgetreten') AS opponent_name,
      d.status,
      d.duel_mode,
      d.difficulty,
      d.total_rounds,
      d.questions_per_round,
      d.current_round,
      d.current_turn_user_id,
      d.challenger_score,
      d.opponent_score,
      d.challenger_completed_at,
      d.opponent_completed_at,
      d.last_activity_at,
      d.close_announced_at,
      d.close_announced_by,
      ua.name AS close_announced_by_name,
      d.close_deadline_at,
      d.forfeited_by,
      CASE
        WHEN uf.name IS NOT NULL THEN uf.name
        WHEN d.status = 'aborted' AND (d.challenger_id IS NULL OR d.opponent_id IS NULL) THEN 'Spieler ausgetreten'
        ELSE NULL
      END AS forfeited_by_name,
      public._duel_player_next_round(d, p_user_id) AS my_next_round,
      public._duel_player_next_round(
        d,
        CASE WHEN d.challenger_id = p_user_id THEN d.opponent_id ELSE d.challenger_id END
      ) AS opponent_next_round,
      -- Bereinigtes rounds_json: keine geleakten Lösungen/Frage-IDs für noch ungespielte Runden
      COALESCE(
        (
          SELECT jsonb_agg(
            CASE
              WHEN d.status = 'completed'
                OR (d.challenger_id = p_user_id AND jsonb_typeof(r -> 'challenger_answers') = 'array')
                OR (d.opponent_id = p_user_id AND jsonb_typeof(r -> 'opponent_answers') = 'array')
              THEN r
              ELSE jsonb_build_object(
                'round_number', r -> 'round_number',
                'picker_id', r -> 'picker_id',
                'topic_id', r -> 'topic_id',
                'topic_name', r -> 'topic_name',
                'mode', r -> 'mode',
                'question_ids', '[]'::jsonb,
                'challenger_answers', CASE
                  WHEN d.challenger_id = p_user_id THEN r -> 'challenger_answers'
                  WHEN jsonb_typeof(r -> 'challenger_answers') = 'array' THEN (
                    SELECT COALESCE(jsonb_agg(jsonb_build_object('answered', TRUE)), '[]'::jsonb)
                    FROM jsonb_array_elements(r -> 'challenger_answers')
                  )
                  ELSE NULL
                END,
                'opponent_answers', CASE
                  WHEN d.opponent_id = p_user_id THEN r -> 'opponent_answers'
                  WHEN jsonb_typeof(r -> 'opponent_answers') = 'array' THEN (
                    SELECT COALESCE(jsonb_agg(jsonb_build_object('answered', TRUE)), '[]'::jsonb)
                    FROM jsonb_array_elements(r -> 'opponent_answers')
                  )
                  ELSE NULL
                END,
                'challenger_points', COALESCE(r -> 'challenger_points', '0'::jsonb),
                'opponent_points', COALESCE(r -> 'opponent_points', '0'::jsonb)
              )
            END
            ORDER BY COALESCE((r ->> 'round_number')::int, 0) ASC
          )
          FROM jsonb_array_elements(COALESCE(d.rounds_json, '[]'::jsonb)) AS r
        ),
        '[]'::jsonb
      ) AS rounds_json,
      d.created_at,
      d.updated_at,
      CASE
        WHEN d.status = 'active' AND d.close_deadline_at IS NOT NULL AND d.close_announced_by <> p_user_id THEN 0
        WHEN d.status = 'active' AND public._duel_player_next_round(d, p_user_id) IS NOT NULL THEN 1
        WHEN d.status = 'pending' AND d.opponent_id = p_user_id THEN 2
        WHEN d.status = 'active' THEN 3
        WHEN d.status = 'pending' THEN 4
        ELSE 5
      END AS sort_order
    FROM public.duels d
    LEFT JOIN public.users uc ON uc.id = d.challenger_id
    LEFT JOIN public.users uo ON uo.id = d.opponent_id
    LEFT JOIN public.users uf ON uf.id = d.forfeited_by
    LEFT JOIN public.users ua ON ua.id = d.close_announced_by
    WHERE d.challenger_id = p_user_id OR d.opponent_id = p_user_id
    ORDER BY sort_order ASC, d.updated_at DESC
    LIMIT 40
  ) sub;

  RETURN v_result;
END;
$function$;
REVOKE ALL ON FUNCTION public.list_user_duels(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.list_user_duels(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.lock_question_answer(p_user_id uuid, p_question_id uuid, p_selected_option text, p_recovery_code text, p_duel_id uuid)
CREATE OR REPLACE FUNCTION public.lock_question_answer(p_user_id uuid, p_question_id uuid, p_selected_option text, p_recovery_code text, p_duel_id uuid DEFAULT NULL::uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_attempt public.question_attempts%ROWTYPE;
  v_selected TEXT := upper(trim(coalesce(p_selected_option, '')));
  v_elapsed INTEGER;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  IF v_selected NOT IN ('', 'A', 'B', 'C', 'D') THEN
    v_selected := '';
  END IF;

  SELECT * INTO v_attempt
  FROM public.question_attempts
  WHERE user_id = p_user_id
    AND question_id = p_question_id
    AND (
      (p_duel_id IS NULL AND duel_id IS NULL)
      OR (p_duel_id IS NOT NULL AND duel_id = p_duel_id)
    )
  ORDER BY issued_at DESC
  LIMIT 1
  FOR UPDATE;

  IF v_attempt.id IS NULL THEN
    RAISE EXCEPTION 'Kein serverseitiger Frageversuch gefunden. Bitte lade die Seite neu.';
  END IF;

  -- Bereits eingeloggt: weder Antwort noch Zeit dürfen nachträglich überschrieben werden
  IF v_attempt.answered_at IS NOT NULL AND v_attempt.elapsed_ms_server IS NOT NULL THEN
    RETURN jsonb_build_object(
      'locked', TRUE,
      'already_locked', TRUE,
      'selected_option', COALESCE(v_attempt.selected_option, ''),
      'elapsed_ms', v_attempt.elapsed_ms_server
    );
  END IF;

  v_elapsed := GREATEST(0, (EXTRACT(EPOCH FROM (NOW() - v_attempt.issued_at)) * 1000)::int);

  UPDATE public.question_attempts
  SET selected_option = v_selected,
      answered_at = NOW(),
      elapsed_ms_server = v_elapsed
  WHERE id = v_attempt.id;

  RETURN jsonb_build_object(
    'locked', TRUE,
    'already_locked', FALSE,
    'selected_option', v_selected,
    'elapsed_ms', v_elapsed
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.lock_question_answer(p_user_id uuid, p_question_id uuid, p_selected_option text, p_recovery_code text, p_duel_id uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.lock_question_answer(p_user_id uuid, p_question_id uuid, p_selected_option text, p_recovery_code text, p_duel_id uuid) TO anon, authenticated;

-- public.mark_hearts_read(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.mark_hearts_read(p_user_id uuid, p_recovery_code text)
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_updated INTEGER := 0;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  UPDATE public.player_hearts
  SET is_read = TRUE
  WHERE recipient_id = p_user_id
    AND NOT is_read;

  GET DIAGNOSTICS v_updated = ROW_COUNT;
  RETURN v_updated;
END;
$function$;
REVOKE ALL ON FUNCTION public.mark_hearts_read(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.mark_hearts_read(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.mark_question_issued(p_user_id uuid, p_question_id uuid, p_recovery_code text, p_duel_id uuid, p_mode text)
CREATE OR REPLACE FUNCTION public.mark_question_issued(p_user_id uuid, p_question_id uuid, p_recovery_code text, p_duel_id uuid DEFAULT NULL::uuid, p_mode text DEFAULT 'single'::text)
 RETURNS timestamp with time zone
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_issued_at TIMESTAMPTZ;
  v_duel public.duels%ROWTYPE;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  IF NOT EXISTS (SELECT 1 FROM public.questions WHERE id = p_question_id) THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  IF p_duel_id IS NULL THEN
    INSERT INTO public.question_attempts (user_id, question_id, duel_id, mode, issued_at)
    VALUES (p_user_id, p_question_id, NULL, v_safe_mode, NOW())
    ON CONFLICT (user_id, question_id) WHERE (duel_id IS NULL AND answered_at IS NULL)
    DO UPDATE SET
      issued_at = CASE
        WHEN public.question_attempts.issued_at < NOW() - INTERVAL '5 minutes' THEN NOW()
        ELSE public.question_attempts.issued_at
      END,
      mode = CASE
        WHEN public.question_attempts.issued_at < NOW() - INTERVAL '5 minutes' THEN EXCLUDED.mode
        ELSE public.question_attempts.mode
      END,
      time_joker_used = CASE
        WHEN public.question_attempts.issued_at < NOW() - INTERVAL '5 minutes' THEN FALSE
        ELSE public.question_attempts.time_joker_used
      END;

    SELECT issued_at INTO v_issued_at
    FROM public.question_attempts
    WHERE user_id = p_user_id AND question_id = p_question_id AND duel_id IS NULL AND answered_at IS NULL
    LIMIT 1;
  ELSE
    SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id;
    IF v_duel.id IS NULL THEN
      RAISE EXCEPTION 'Duell nicht gefunden.';
    END IF;
    IF v_duel.status <> 'active' THEN
      RAISE EXCEPTION 'Dieses Duell ist nicht mehr aktiv.';
    END IF;
    IF p_user_id <> v_duel.challenger_id AND p_user_id <> v_duel.opponent_id THEN
      RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
    END IF;

    INSERT INTO public.question_attempts (user_id, question_id, duel_id, mode, issued_at)
    VALUES (p_user_id, p_question_id, p_duel_id, v_safe_mode, NOW())
    ON CONFLICT (user_id, question_id, duel_id) WHERE (duel_id IS NOT NULL AND answered_at IS NULL)
    DO UPDATE SET
      issued_at = CASE
        WHEN public.question_attempts.issued_at < NOW() - INTERVAL '5 minutes' THEN NOW()
        ELSE public.question_attempts.issued_at
      END,
      mode = CASE
        WHEN public.question_attempts.issued_at < NOW() - INTERVAL '5 minutes' THEN EXCLUDED.mode
        ELSE public.question_attempts.mode
      END,
      time_joker_used = CASE
        WHEN public.question_attempts.issued_at < NOW() - INTERVAL '5 minutes' THEN FALSE
        ELSE public.question_attempts.time_joker_used
      END;

    SELECT issued_at INTO v_issued_at
    FROM public.question_attempts
    WHERE user_id = p_user_id AND question_id = p_question_id AND duel_id = p_duel_id AND answered_at IS NULL
    LIMIT 1;
  END IF;

  RETURN coalesce(v_issued_at, NOW());
END;
$function$;
REVOKE ALL ON FUNCTION public.mark_question_issued(p_user_id uuid, p_question_id uuid, p_recovery_code text, p_duel_id uuid, p_mode text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.mark_question_issued(p_user_id uuid, p_question_id uuid, p_recovery_code text, p_duel_id uuid, p_mode text) TO anon, authenticated;

-- public.record_duel_answer_time(p_duel_id uuid, p_user_id uuid, p_question_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.record_duel_answer_time(p_duel_id uuid, p_user_id uuid, p_question_id uuid, p_recovery_code text)
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_attempt public.question_attempts%ROWTYPE;
  v_elapsed INTEGER;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_attempt
  FROM public.question_attempts
  WHERE user_id = p_user_id
    AND question_id = p_question_id
    AND duel_id = p_duel_id
  ORDER BY issued_at DESC
  LIMIT 1
  FOR UPDATE;

  IF v_attempt.id IS NULL THEN
    RETURN NULL;
  END IF;

  IF v_attempt.elapsed_ms_server IS NOT NULL THEN
    RETURN v_attempt.elapsed_ms_server;
  END IF;

  v_elapsed := GREATEST(0, (EXTRACT(EPOCH FROM (NOW() - v_attempt.issued_at)) * 1000)::int);

  UPDATE public.question_attempts
  SET answered_at = NOW(),
      elapsed_ms_server = v_elapsed
  WHERE id = v_attempt.id;

  RETURN v_elapsed;
END;
$function$;
REVOKE ALL ON FUNCTION public.record_duel_answer_time(p_duel_id uuid, p_user_id uuid, p_question_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;

-- public.record_question_answer_time(p_user_id uuid, p_question_id uuid, p_recovery_code text, p_duel_id uuid)
CREATE OR REPLACE FUNCTION public.record_question_answer_time(p_user_id uuid, p_question_id uuid, p_recovery_code text, p_duel_id uuid DEFAULT NULL::uuid)
 RETURNS integer
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_attempt public.question_attempts%ROWTYPE;
  v_elapsed INTEGER;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_attempt
  FROM public.question_attempts
  WHERE user_id = p_user_id
    AND question_id = p_question_id
    AND (
      (p_duel_id IS NULL AND duel_id IS NULL)
      OR (p_duel_id IS NOT NULL AND duel_id = p_duel_id)
    )
  ORDER BY issued_at DESC
  LIMIT 1
  FOR UPDATE;

  IF v_attempt.id IS NULL THEN
    RETURN NULL;
  END IF;

  IF v_attempt.elapsed_ms_server IS NOT NULL THEN
    RETURN v_attempt.elapsed_ms_server;
  END IF;

  v_elapsed := GREATEST(0, (EXTRACT(EPOCH FROM (NOW() - v_attempt.issued_at)) * 1000)::int);

  UPDATE public.question_attempts
  SET answered_at = NOW(),
      elapsed_ms_server = v_elapsed
  WHERE id = v_attempt.id;

  RETURN v_elapsed;
END;
$function$;
REVOKE ALL ON FUNCTION public.record_question_answer_time(p_user_id uuid, p_question_id uuid, p_recovery_code text, p_duel_id uuid) FROM PUBLIC, anon, authenticated;

-- public.recover_player(p_recovery_code text)
CREATE OR REPLACE FUNCTION public.recover_player(p_recovery_code text)
 RETURNS jsonb
 LANGUAGE sql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
  SELECT public.recover_player_ip(p_recovery_code, 'global');
$function$;
REVOKE ALL ON FUNCTION public.recover_player(p_recovery_code text) FROM PUBLIC, anon, authenticated;

-- public.recover_player_ip(p_recovery_code text, p_client_ip_hash text)
CREATE OR REPLACE FUNCTION public.recover_player_ip(p_recovery_code text, p_client_ip_hash text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_bucket TEXT := 'recover_player:' || coalesce(NULLIF(trim(p_client_ip_hash), ''), 'global');
  v_lock_msg TEXT;
  v_norm TEXT;
  v_hash TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  v_lock_msg := public._get_rate_limit_message(v_bucket);
  IF v_lock_msg IS NOT NULL THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', v_lock_msg, 'locked', TRUE);
  END IF;

  IF length(coalesce(p_recovery_code, '')) > 64 THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Bitte gib einen gültigen Wiederherstellungscode ein.');
  END IF;

  v_norm := public._normalize_recovery_code(p_recovery_code);
  IF length(v_norm) NOT IN (8, 12) THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Bitte gib einen gültigen Wiederherstellungscode ein.');
  END IF;

  v_hash := public._hash_recovery_code(v_norm);

  UPDATE public.users
  SET last_active_at = NOW()
  WHERE recovery_code_hash = v_hash
  RETURNING * INTO v_user;

  IF v_user.id IS NULL THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Kein Spielerprofil mit diesem Wiederherstellungscode gefunden.');
  END IF;

  RETURN jsonb_build_object(
    'ok', TRUE,
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', public._format_recovery_code(v_norm),
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.recover_player_ip(p_recovery_code text, p_client_ip_hash text) FROM PUBLIC, anon, authenticated;

-- public.register_player(p_group_code text, p_name text, p_email text, p_email_opt_in boolean, p_invited_by uuid)
CREATE OR REPLACE FUNCTION public.register_player(p_group_code text, p_name text, p_email text DEFAULT NULL::text, p_email_opt_in boolean DEFAULT false, p_invited_by uuid DEFAULT NULL::uuid)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_lock_msg TEXT;
  v_clean_name TEXT;
  v_clean_email TEXT;
  v_code TEXT;
  v_inviter_id UUID := NULL;
  v_user public.users%ROWTYPE;
BEGIN
  v_lock_msg := public._get_rate_limit_message('group_code');
  IF v_lock_msg IS NOT NULL THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', v_lock_msg, 'locked', TRUE);
  END IF;

  IF NOT public.verify_group_code(p_group_code) THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Der eingegebene Gruppen-Zugangscode ist nicht gültig.');
  END IF;

  v_clean_name := trim(coalesce(p_name, ''));
  IF char_length(v_clean_name) < 2 OR char_length(v_clean_name) > 28 THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Der Spielername muss zwischen 2 und 28 Zeichen lang sein.');
  END IF;

  IF EXISTS (SELECT 1 FROM public.users WHERE lower(name) = lower(v_clean_name)) THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Dieser Spielername ist bereits vergeben. Bitte wähle einen anderen oder stelle dein Profil mit dem Wiederherstellungscode wieder her.');
  END IF;

  IF p_invited_by IS NOT NULL THEN
    SELECT id INTO v_inviter_id FROM public.users WHERE id = p_invited_by;
  END IF;

  v_clean_email := NULLIF(trim(coalesce(p_email, '')), '');
  IF v_clean_email IS NOT NULL THEN
    IF char_length(v_clean_email) > 254 OR v_clean_email !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$' THEN
      RETURN jsonb_build_object('ok', FALSE, 'error', 'Bitte gib eine gültige E-Mail-Adresse ein (max. 254 Zeichen).');
    END IF;
  END IF;

  v_code := public._generate_recovery_code();

  INSERT INTO public.users (name, email, email_opt_in, recovery_code_hash, invited_by, last_active_at)
  VALUES (
    v_clean_name,
    v_clean_email,
    coalesce(p_email_opt_in, FALSE) AND v_clean_email IS NOT NULL,
    public._hash_recovery_code(v_code),
    v_inviter_id,
    NOW()
  )
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'ok', TRUE,
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_code,
    'invited_by', v_user.invited_by,
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.register_player(p_group_code text, p_name text, p_email text, p_email_opt_in boolean, p_invited_by uuid) FROM PUBLIC, anon, authenticated;

-- public.register_player_ip(p_group_code text, p_name text, p_email text, p_email_opt_in boolean, p_invited_by uuid, p_client_ip_hash text)
CREATE OR REPLACE FUNCTION public.register_player_ip(p_group_code text, p_name text, p_email text DEFAULT NULL::text, p_email_opt_in boolean DEFAULT false, p_invited_by uuid DEFAULT NULL::uuid, p_client_ip_hash text DEFAULT NULL::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_code_res JSONB;
  v_clean_name TEXT;
  v_clean_email TEXT;
  v_code TEXT;
  v_inviter_id UUID := NULL;
  v_user public.users%ROWTYPE;
BEGIN
  v_code_res := public.verify_group_code_ip(p_group_code, p_client_ip_hash);
  IF coalesce((v_code_res ->> 'locked')::boolean, FALSE) THEN
    RETURN v_code_res;
  END IF;
  IF NOT coalesce((v_code_res ->> 'valid')::boolean, FALSE) THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Der eingegebene Gruppen-Zugangscode ist nicht gültig.');
  END IF;

  v_clean_name := trim(coalesce(p_name, ''));
  IF char_length(v_clean_name) < 2 OR char_length(v_clean_name) > 28 THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Der Spielername muss zwischen 2 und 28 Zeichen lang sein.');
  END IF;

  IF EXISTS (SELECT 1 FROM public.users WHERE lower(name) = lower(v_clean_name)) THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Dieser Spielername ist bereits vergeben. Bitte wähle einen anderen oder stelle dein Profil mit dem Wiederherstellungscode wieder her.');
  END IF;

  IF p_invited_by IS NOT NULL THEN
    SELECT id INTO v_inviter_id FROM public.users WHERE id = p_invited_by;
  END IF;

  v_clean_email := NULLIF(trim(coalesce(p_email, '')), '');
  IF v_clean_email IS NOT NULL THEN
    IF char_length(v_clean_email) > 254 OR v_clean_email !~ '^[^@\s]+@[^@\s]+\.[^@\s]+$' THEN
      RETURN jsonb_build_object('ok', FALSE, 'error', 'Bitte gib eine gültige E-Mail-Adresse ein (max. 254 Zeichen).');
    END IF;
  END IF;

  v_code := public._generate_recovery_code();

  INSERT INTO public.users (name, email, email_opt_in, recovery_code_hash, invited_by, last_active_at)
  VALUES (
    v_clean_name,
    v_clean_email,
    coalesce(p_email_opt_in, FALSE) AND v_clean_email IS NOT NULL,
    public._hash_recovery_code(v_code),
    v_inviter_id,
    NOW()
  )
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'ok', TRUE,
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', v_code,
    'invited_by', v_user.invited_by,
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.register_player_ip(p_group_code text, p_name text, p_email text, p_email_opt_in boolean, p_invited_by uuid, p_client_ip_hash text) FROM PUBLIC, anon, authenticated;

-- public.send_heart(p_sender_id uuid, p_recipient_id uuid, p_message text, p_duel_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.send_heart(p_sender_id uuid, p_recipient_id uuid, p_message text DEFAULT NULL::text, p_duel_id uuid DEFAULT NULL::uuid, p_recovery_code text DEFAULT NULL::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
$function$;
REVOKE ALL ON FUNCTION public.send_heart(p_sender_id uuid, p_recipient_id uuid, p_message text, p_duel_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.send_heart(p_sender_id uuid, p_recipient_id uuid, p_message text, p_duel_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.set_duel_reaction(p_user_id uuid, p_duel_id uuid, p_reaction_key text, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.set_duel_reaction(p_user_id uuid, p_duel_id uuid, p_reaction_key text, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_duel public.duels%ROWTYPE;
  v_key text := lower(trim(coalesce(p_reaction_key, '')));
  v_existing text;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT * INTO v_duel
  FROM public.duels
  WHERE id = p_duel_id;

  IF v_duel.id IS NULL THEN
    RAISE EXCEPTION 'Duell nicht gefunden.';
  END IF;

  IF v_duel.challenger_id IS DISTINCT FROM p_user_id
     AND v_duel.opponent_id IS DISTINCT FROM p_user_id THEN
    RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
  END IF;

  IF v_duel.status NOT IN ('completed', 'aborted') THEN
    RAISE EXCEPTION 'Reaktionen sind erst nach Abschluss des Duells möglich.';
  END IF;

  IF v_key = '' THEN
    DELETE FROM public.duel_reactions
    WHERE duel_id = p_duel_id AND sender_id = p_user_id;
  ELSE
    IF v_key NOT IN ('gg', 'close', 'rematch', 'fairplay', 'uff', 'wow') THEN
      RAISE EXCEPTION 'Ungültige Reaktion.';
    END IF;

    SELECT reaction_key INTO v_existing
    FROM public.duel_reactions
    WHERE duel_id = p_duel_id AND sender_id = p_user_id;

    IF v_existing = v_key THEN
      -- Gleichen Chip erneut antippen -> Reaktion zurücknehmen
      DELETE FROM public.duel_reactions
      WHERE duel_id = p_duel_id AND sender_id = p_user_id;
    ELSIF v_existing IS NOT NULL THEN
      UPDATE public.duel_reactions
      SET reaction_key = v_key,
          created_at = NOW()
      WHERE duel_id = p_duel_id AND sender_id = p_user_id;
    ELSE
      INSERT INTO public.duel_reactions (duel_id, sender_id, reaction_key, created_at)
      VALUES (p_duel_id, p_user_id, v_key, NOW());
    END IF;
  END IF;

  RETURN COALESCE(
    (
      SELECT jsonb_agg(
        jsonb_build_object(
          'duel_id', dr.duel_id,
          'sender_id', dr.sender_id,
          'sender_name', COALESCE(u.name, 'Spieler ausgetreten'),
          'reaction_key', dr.reaction_key,
          'created_at', dr.created_at
        )
        ORDER BY dr.created_at ASC
      )
      FROM public.duel_reactions dr
      LEFT JOIN public.users u ON u.id = dr.sender_id
      WHERE dr.duel_id = p_duel_id
    ),
    '[]'::jsonb
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.set_duel_reaction(p_user_id uuid, p_duel_id uuid, p_reaction_key text, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.set_duel_reaction(p_user_id uuid, p_duel_id uuid, p_reaction_key text, p_recovery_code text) TO anon, authenticated;

-- public.start_daily_challenge(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.start_daily_challenge(p_user_id uuid, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_today DATE := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_challenge public.daily_challenges%ROWTYPE;
  v_questions JSONB;
  v_participants INTEGER := 0;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  IF EXISTS (
    SELECT 1 FROM public.daily_challenge_attempts
    WHERE challenge_date = v_today AND user_id = p_user_id
  ) THEN
    RAISE EXCEPTION 'Du hast die heutige Tägliche Challenge bereits abgeschlossen!';
  END IF;

  v_challenge := public._get_or_create_daily_challenge(v_today);

  SELECT coalesce(jsonb_agg(row_to_json(sub) ORDER BY sub.ord), '[]'::jsonb)
  INTO v_questions
  FROM (
    SELECT
      u.ord,
      q.id,
      q.topic_id,
      t.name AS topic_name,
      q.question_text,
      q.option_a,
      q.option_b,
      q.option_c,
      q.option_d,
      q.difficulty
    FROM unnest(v_challenge.question_ids) WITH ORDINALITY AS u(qid, ord)
    JOIN public.questions q ON q.id = u.qid
    JOIN public.topics t ON t.id = q.topic_id
  ) sub;

  SELECT COUNT(*)::int INTO v_participants
  FROM public.daily_challenge_attempts
  WHERE challenge_date = v_today;

  RETURN jsonb_build_object(
    'challenge_date', v_today,
    'participants_count', v_participants,
    'questions', v_questions
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.start_daily_challenge(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.start_daily_challenge(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.start_duel_round(p_duel_id uuid, p_user_id uuid, p_topic_id uuid, p_topic_ids uuid[], p_recovery_code text)
CREATE OR REPLACE FUNCTION public.start_duel_round(p_duel_id uuid, p_user_id uuid, p_topic_id uuid DEFAULT NULL::uuid, p_topic_ids uuid[] DEFAULT NULL::uuid[], p_recovery_code text DEFAULT NULL::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
$function$;
REVOKE ALL ON FUNCTION public.start_duel_round(p_duel_id uuid, p_user_id uuid, p_topic_id uuid, p_topic_ids uuid[], p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.start_duel_round(p_duel_id uuid, p_user_id uuid, p_topic_id uuid, p_topic_ids uuid[], p_recovery_code text) TO anon, authenticated;

-- public.submit_answer(p_user_id uuid, p_question_id uuid, p_selected_option text, p_elapsed_ms integer, p_mode text, p_topic_id uuid, p_duel_id uuid, p_recovery_code text, p_mixed_difficulty boolean)
CREATE OR REPLACE FUNCTION public.submit_answer(p_user_id uuid, p_question_id uuid, p_selected_option text, p_elapsed_ms integer, p_mode text, p_topic_id uuid DEFAULT NULL::uuid, p_duel_id uuid DEFAULT NULL::uuid, p_recovery_code text DEFAULT NULL::text, p_mixed_difficulty boolean DEFAULT false)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
$function$;
REVOKE ALL ON FUNCTION public.submit_answer(p_user_id uuid, p_question_id uuid, p_selected_option text, p_elapsed_ms integer, p_mode text, p_topic_id uuid, p_duel_id uuid, p_recovery_code text, p_mixed_difficulty boolean) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_answer(p_user_id uuid, p_question_id uuid, p_selected_option text, p_elapsed_ms integer, p_mode text, p_topic_id uuid, p_duel_id uuid, p_recovery_code text, p_mixed_difficulty boolean) TO anon, authenticated;

-- public.submit_daily_challenge(p_user_id uuid, p_recovery_code text, p_answers jsonb)
CREATE OR REPLACE FUNCTION public.submit_daily_challenge(p_user_id uuid, p_recovery_code text, p_answers jsonb)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_today DATE := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_today_start_utc TIMESTAMPTZ := date_trunc('day', NOW() AT TIME ZONE 'Europe/Berlin') AT TIME ZONE 'Europe/Berlin';
  v_yesterday DATE := v_today - 1;
  v_user public.users%ROWTYPE;
  v_challenge public.daily_challenges%ROWTYPE;
  v_expected_count INTEGER := 0;
  v_ans JSONB;
  v_qid UUID;
  v_seen UUID[] := ARRAY[]::UUID[];
  v_q public.questions%ROWTYPE;
  v_attempt public.question_attempts%ROWTYPE;
  v_elapsed INTEGER;
  v_timeout_limit_ms INTEGER;
  v_selected TEXT;
  v_is_correct BOOLEAN;
  v_base_points INTEGER;
  v_speed_bonus INTEGER;
  v_points_earned INTEGER;
  v_total_points INTEGER := 0;
  v_correct_count INTEGER := 0;
  v_results JSONB := '[]'::jsonb;
  v_yesterday_streak INTEGER := 0;
  v_streak_day INTEGER := 1;
  v_bonus INTEGER := 0;
  v_participants INTEGER := 0;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  SELECT * INTO v_user FROM public.users WHERE id = p_user_id FOR UPDATE;

  IF p_answers IS NULL OR jsonb_typeof(p_answers) <> 'array' THEN
    RAISE EXCEPTION 'Ungültiges Antwortformat.';
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.daily_challenge_attempts
    WHERE challenge_date = v_today AND user_id = p_user_id
  ) THEN
    RAISE EXCEPTION 'Du hast die heutige Tägliche Challenge bereits abgeschlossen!';
  END IF;

  SELECT * INTO v_challenge
  FROM public.daily_challenges
  WHERE challenge_date = v_today;

  IF v_challenge.challenge_date IS NULL THEN
    RAISE EXCEPTION 'Die heutige Challenge wurde noch nicht gestartet.';
  END IF;

  v_expected_count := COALESCE(array_length(v_challenge.question_ids, 1), 0);
  IF v_expected_count <> 5 THEN
    RAISE EXCEPTION 'Die heutige Challenge ist ungültig konfiguriert (erwartet 5 Fragen).';
  END IF;

  IF jsonb_array_length(p_answers) <> v_expected_count THEN
    RAISE EXCEPTION 'Die Tägliche Challenge erfordert exakt % Antworten.', v_expected_count;
  END IF;

  FOR v_ans IN SELECT * FROM jsonb_array_elements(p_answers) LOOP
    v_qid := NULLIF(trim(coalesce(v_ans ->> 'question_id', '')), '')::uuid;
    IF v_qid IS NULL OR NOT (v_qid = ANY(v_challenge.question_ids)) THEN
      RAISE EXCEPTION 'Eine Antwort gehört nicht zur heutigen Challenge.';
    END IF;
    IF v_qid = ANY(v_seen) THEN
      RAISE EXCEPTION 'Doppelte Antwort für dieselbe Frage ist nicht erlaubt.';
    END IF;
    v_seen := array_append(v_seen, v_qid);

    SELECT * INTO v_q FROM public.questions WHERE id = v_qid;
    v_selected := upper(trim(coalesce(v_ans ->> 'selected_option', '')));
    IF v_selected NOT IN ('', 'A', 'B', 'C', 'D') THEN
      v_selected := '';
    END IF;

    -- Serverseitiger Frageversuch muss zwingend HEUTE gestartet und abgeschlossen worden sein
    v_timeout_limit_ms := 47000;
    SELECT * INTO v_attempt
    FROM public.question_attempts
    WHERE user_id = p_user_id
      AND question_id = v_qid
      AND duel_id IS NULL
      AND issued_at >= v_today_start_utc
    ORDER BY issued_at DESC
    LIMIT 1
    FOR UPDATE;

    IF v_attempt.id IS NULL THEN
      RAISE EXCEPTION 'Serverseitiger Frageversuch für die heutige Challenge fehlt.';
    END IF;

    IF v_attempt.answered_at IS NULL OR v_attempt.elapsed_ms_server IS NULL THEN
      RAISE EXCEPTION 'Mindestens eine Frage der Täglichen Challenge wurde nicht serverseitig abgeschlossen.';
    END IF;

    IF COALESCE(v_attempt.time_joker_used, FALSE) THEN
      v_timeout_limit_ms := 67000;
    END IF;

    v_elapsed := GREATEST(0, v_attempt.elapsed_ms_server);
    IF v_attempt.selected_option IS NOT NULL THEN
      v_selected := v_attempt.selected_option;
    END IF;

    v_is_correct := (v_selected <> '') AND (v_selected = v_q.correct_option) AND (v_elapsed <= v_timeout_limit_ms);
    v_base_points := public._difficulty_points(v_q.difficulty);
    v_speed_bonus := 0;
    v_points_earned := 0;

    IF v_is_correct THEN
      v_correct_count := v_correct_count + 1;
      IF v_elapsed < 10500 THEN
        v_speed_bonus := GREATEST(1, LEAST(5, CEIL((10500 - v_elapsed) / 2000.0)::int));
      END IF;
      v_points_earned := round(v_base_points * 1.5)::int + v_speed_bonus;
    END IF;

    v_total_points := v_total_points + v_points_earned;

    INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
    VALUES (p_user_id, v_points_earned, 'daily', v_q.topic_id, NULL, NOW());

    v_results := v_results || jsonb_build_array(
      jsonb_build_object(
        'question_id', v_qid,
        'selected_option', v_selected,
        'is_correct', v_is_correct,
        'correct_option', v_q.correct_option,
        'explanation', v_q.explanation,
        'base_points', v_base_points,
        'multiplier', 1.5,
        'speed_bonus', v_speed_bonus,
        'points_earned', v_points_earned
      )
    );
  END LOOP;

  IF COALESCE(array_length(v_seen, 1), 0) <> v_expected_count THEN
    RAISE EXCEPTION 'Es müssen exakt alle % Fragen der Täglichen Challenge beantwortet werden.', v_expected_count;
  END IF;

  SELECT streak_day INTO v_yesterday_streak
  FROM public.daily_challenge_attempts
  WHERE challenge_date = v_yesterday AND user_id = p_user_id;

  IF coalesce(v_yesterday_streak, 0) IN (1, 2) THEN
    v_streak_day := v_yesterday_streak + 1;
  ELSE
    v_streak_day := 1;
  END IF;

  IF v_streak_day = 3 THEN
    v_bonus := 200;
    INSERT INTO public.score_events (user_id, points, mode, topic_id, duel_id, earned_at)
    VALUES (p_user_id, 200, 'daily_bonus', NULL, NULL, NOW());
  END IF;

  INSERT INTO public.daily_challenge_attempts (
    challenge_date, user_id, answers_json, correct_count, points_earned, streak_day, bonus_awarded, completed_at
  )
  VALUES (
    v_today, p_user_id, v_results, v_correct_count, v_total_points, v_streak_day, v_bonus, NOW()
  );

  UPDATE public.users SET last_active_at = NOW() WHERE id = p_user_id;

  SELECT COUNT(*)::int INTO v_participants
  FROM public.daily_challenge_attempts
  WHERE challenge_date = v_today;

  RETURN jsonb_build_object(
    'challenge_date', v_today,
    'correct_count', v_correct_count,
    'total_questions', v_expected_count,
    'points_earned', v_total_points,
    'bonus_awarded', v_bonus,
    'streak_day', v_streak_day,
    'participants_count', v_participants,
    'results', v_results
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.submit_daily_challenge(p_user_id uuid, p_recovery_code text, p_answers jsonb) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_daily_challenge(p_user_id uuid, p_recovery_code text, p_answers jsonb) TO anon, authenticated;

-- public.submit_duel_round(p_duel_id uuid, p_user_id uuid, p_round_number integer, p_answers jsonb, p_recovery_code text)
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
$function$;
REVOKE ALL ON FUNCTION public.submit_duel_round(p_duel_id uuid, p_user_id uuid, p_round_number integer, p_answers jsonb, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_duel_round(p_duel_id uuid, p_user_id uuid, p_round_number integer, p_answers jsonb, p_recovery_code text) TO anon, authenticated;

-- public.submit_feedback(p_user_id uuid, p_category text, p_message text, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.submit_feedback(p_user_id uuid, p_category text, p_message text, p_recovery_code text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_cat TEXT := lower(trim(coalesce(p_category, 'wish')));
  v_msg TEXT := trim(coalesce(p_message, ''));
  v_row public.feedback_items%ROWTYPE;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);

  IF v_cat NOT IN ('wish', 'improvement', 'bug', 'question') THEN
    v_cat := 'wish';
  END IF;

  IF char_length(v_msg) < 3 THEN
    RAISE EXCEPTION 'Bitte schreibe mindestens 3 Zeichen.';
  END IF;
  IF char_length(v_msg) > 1000 THEN
    RAISE EXCEPTION 'Deine Nachricht darf höchstens 1.000 Zeichen lang sein.';
  END IF;

  INSERT INTO public.feedback_items (user_id, player_name, category, message)
  VALUES (v_user.id, v_user.name, v_cat, v_msg)
  RETURNING * INTO v_row;

  UPDATE public.users SET last_active_at = NOW() WHERE id = v_user.id;

  RETURN to_jsonb(v_row);
END;
$function$;
REVOKE ALL ON FUNCTION public.submit_feedback(p_user_id uuid, p_category text, p_message text, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_feedback(p_user_id uuid, p_category text, p_message text, p_recovery_code text) TO anon, authenticated;

-- public.submit_privacy_inquiry_ip(p_name text, p_reply_contact text, p_message text, p_client_ip_hash text)
CREATE OR REPLACE FUNCTION public.submit_privacy_inquiry_ip(p_name text, p_reply_contact text, p_message text, p_client_ip_hash text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_bucket TEXT := 'privacy_inquiry:' || COALESCE(NULLIF(trim(p_client_ip_hash), ''), 'unknown');
  v_limit public.rate_limits%ROWTYPE;
  v_name TEXT := left(trim(COALESCE(p_name, '')), 60);
  v_contact TEXT := left(trim(COALESCE(p_reply_contact, '')), 120);
  v_msg TEXT := trim(COALESCE(p_message, ''));
  v_combined TEXT;
BEGIN
  IF char_length(v_msg) < 10 THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Bitte schreibe mindestens 10 Zeichen.');
  END IF;
  IF char_length(v_msg) > 900 THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', 'Deine Nachricht darf höchstens 900 Zeichen lang sein.');
  END IF;

  -- Strenges Rate-Limit pro IP-Hash: max. 3 Anfragen innerhalb von 60 Minuten
  SELECT * INTO v_limit
  FROM public.rate_limits
  WHERE bucket = v_bucket
  FOR UPDATE;

  IF v_limit.bucket IS NOT NULL THEN
    IF v_limit.window_started_at <= (NOW() - INTERVAL '60 minutes') THEN
      UPDATE public.rate_limits
      SET failed_attempts = 1,
          window_started_at = NOW(),
          locked_until = NULL,
          updated_at = NOW()
      WHERE bucket = v_bucket;
    ELSIF v_limit.failed_attempts >= 3 THEN
      RETURN jsonb_build_object(
        'ok', FALSE,
        'error', 'Zu viele Anfragen in kurzer Zeit. Bitte versuche es in einer Stunde erneut.'
      );
    ELSE
      UPDATE public.rate_limits
      SET failed_attempts = failed_attempts + 1,
          updated_at = NOW()
      WHERE bucket = v_bucket;
    END IF;
  ELSE
    INSERT INTO public.rate_limits (bucket, failed_attempts, window_started_at, locked_until, updated_at)
    VALUES (v_bucket, 1, NOW(), NULL, NOW());
  END IF;

  v_combined := CASE
    WHEN v_contact <> '' THEN format('[Rückmeldung: %s] %s', v_contact, v_msg)
    ELSE v_msg
  END;

  INSERT INTO public.feedback_items (user_id, player_name, category, message, status, priority)
  VALUES (
    NULL,
    '[Datenschutz] ' || CASE WHEN v_name <> '' THEN v_name ELSE 'Anonym' END,
    'question',
    left(v_combined, 1000),
    'open',
    'high'
  );

  RETURN jsonb_build_object('ok', TRUE);
END;
$function$;
REVOKE ALL ON FUNCTION public.submit_privacy_inquiry_ip(p_name text, p_reply_contact text, p_message text, p_client_ip_hash text) FROM PUBLIC, anon, authenticated;

-- public.touch_player_activity(p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.touch_player_activity(p_user_id uuid, p_recovery_code text)
 RETURNS timestamp with time zone
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_now TIMESTAMPTZ := NOW();
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  UPDATE public.users
  SET last_active_at = v_now
  WHERE id = p_user_id;

  RETURN v_now;
END;
$function$;
REVOKE ALL ON FUNCTION public.touch_player_activity(p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.touch_player_activity(p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- public.update_activity_feed_kinds(p_user_id uuid, p_recovery_code text, p_kinds text[])
CREATE OR REPLACE FUNCTION public.update_activity_feed_kinds(p_user_id uuid, p_recovery_code text, p_kinds text[])
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_clean_arr text[];
  v_clean_json jsonb;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT COALESCE(array_agg(DISTINCT k ORDER BY k), ARRAY[]::text[])
  INTO v_clean_arr
  FROM unnest(COALESCE(p_kinds, ARRAY[]::text[])) AS k
  WHERE k IN ('duel_completed', 'daily_completed', 'joker_won', 'duel_reaction');

  UPDATE public.users
  SET activity_feed_kinds = v_clean_arr,
      show_in_activity_feed = (COALESCE(array_length(v_clean_arr, 1), 0) > 0)
  WHERE id = p_user_id;

  v_clean_json := COALESCE(to_jsonb(v_clean_arr), '[]'::jsonb);
  RETURN v_clean_json;
END;
$function$;
REVOKE ALL ON FUNCTION public.update_activity_feed_kinds(p_user_id uuid, p_recovery_code text, p_kinds text[]) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.update_activity_feed_kinds(p_user_id uuid, p_recovery_code text, p_kinds text[]) TO anon, authenticated;

-- public.update_activity_feed_visibility(p_user_id uuid, p_recovery_code text, p_show boolean)
CREATE OR REPLACE FUNCTION public.update_activity_feed_visibility(p_user_id uuid, p_recovery_code text, p_show boolean)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_next boolean := COALESCE(p_show, TRUE);
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  UPDATE public.users
  SET show_in_activity_feed = v_next,
      activity_feed_kinds = CASE
        WHEN v_next THEN ARRAY['duel_completed', 'daily_completed', 'joker_won', 'duel_reaction']::text[]
        ELSE ARRAY[]::text[]
      END
  WHERE id = p_user_id;

  RETURN v_next;
END;
$function$;
REVOKE ALL ON FUNCTION public.update_activity_feed_visibility(p_user_id uuid, p_recovery_code text, p_show boolean) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.update_activity_feed_visibility(p_user_id uuid, p_recovery_code text, p_show boolean) TO anon, authenticated;

-- public.update_player_email(p_user_id uuid, p_recovery_code text, p_email text, p_email_opt_in boolean)
CREATE OR REPLACE FUNCTION public.update_player_email(p_user_id uuid, p_recovery_code text, p_email text DEFAULT NULL::text, p_email_opt_in boolean DEFAULT false)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
    'recovery_code', public._format_recovery_code(p_recovery_code),
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.update_player_email(p_user_id uuid, p_recovery_code text, p_email text, p_email_opt_in boolean) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.update_player_email(p_user_id uuid, p_recovery_code text, p_email text, p_email_opt_in boolean) TO anon, authenticated;

-- public.update_player_name(p_user_id uuid, p_recovery_code text, p_new_name text)
CREATE OR REPLACE FUNCTION public.update_player_name(p_user_id uuid, p_recovery_code text, p_new_name text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_clean_name TEXT;
  v_user public.users%ROWTYPE;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  v_clean_name := trim(coalesce(p_new_name, ''));

  IF length(v_clean_name) < 2 OR length(v_clean_name) > 28 THEN
    RAISE EXCEPTION 'Der Spielername muss zwischen 2 und 28 Zeichen lang sein.';
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.users
    WHERE lower(name) = lower(v_clean_name) AND id <> p_user_id
  ) THEN
    RAISE EXCEPTION 'Dieser Spielername ist bereits vergeben. Bitte wähle einen anderen.';
  END IF;

  UPDATE public.users
  SET name = v_clean_name,
      last_active_at = NOW()
  WHERE id = v_user.id
  RETURNING * INTO v_user;

  RETURN jsonb_build_object(
    'id', v_user.id,
    'name', v_user.name,
    'email', v_user.email,
    'email_opt_in', v_user.email_opt_in,
    'recovery_code', public._format_recovery_code(p_recovery_code),
    'created_at', v_user.created_at,
    'last_active_at', v_user.last_active_at
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.update_player_name(p_user_id uuid, p_recovery_code text, p_new_name text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.update_player_name(p_user_id uuid, p_recovery_code text, p_new_name text) TO anon, authenticated;

-- public.use_time_joker(p_user_id uuid, p_question_id uuid, p_recovery_code text, p_duel_id uuid, p_mode text)
CREATE OR REPLACE FUNCTION public.use_time_joker(p_user_id uuid, p_question_id uuid, p_recovery_code text, p_duel_id uuid DEFAULT NULL::uuid, p_mode text DEFAULT 'single'::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_duel public.duels%ROWTYPE;
  v_attempt public.question_attempts%ROWTYPE;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
  v_new_count INTEGER;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);
  PERFORM public._settle_daily_jokers();

  IF NOT EXISTS (SELECT 1 FROM public.questions WHERE id = p_question_id) THEN
    RAISE EXCEPTION 'Frage nicht gefunden.';
  END IF;

  IF p_duel_id IS NOT NULL THEN
    SELECT * INTO v_duel FROM public.duels WHERE id = p_duel_id;
    IF v_duel.id IS NULL THEN
      RAISE EXCEPTION 'Duell nicht gefunden.';
    END IF;
    IF v_duel.status <> 'active' THEN
      RAISE EXCEPTION 'Dieses Duell ist nicht mehr aktiv.';
    END IF;
    IF p_user_id <> v_duel.challenger_id AND p_user_id <> v_duel.opponent_id THEN
      RAISE EXCEPTION 'Du bist kein Teilnehmer dieses Duells.';
    END IF;
  END IF;

  SELECT * INTO v_user FROM public.users WHERE id = p_user_id FOR UPDATE;
  IF COALESCE(v_user.time_jokers, 0) <= 0 THEN
    RAISE EXCEPTION 'Du hast aktuell keine Zeitjoker mehr.';
  END IF;

  IF p_duel_id IS NULL THEN
    INSERT INTO public.question_attempts (user_id, question_id, duel_id, mode, issued_at)
    VALUES (p_user_id, p_question_id, NULL, v_safe_mode, NOW())
    ON CONFLICT (user_id, question_id) WHERE (duel_id IS NULL AND answered_at IS NULL)
    DO NOTHING;
  ELSE
    INSERT INTO public.question_attempts (user_id, question_id, duel_id, mode, issued_at)
    VALUES (p_user_id, p_question_id, p_duel_id, v_safe_mode, NOW())
    ON CONFLICT (user_id, question_id, duel_id) WHERE (duel_id IS NOT NULL AND answered_at IS NULL)
    DO NOTHING;
  END IF;

  SELECT * INTO v_attempt
  FROM public.question_attempts
  WHERE user_id = p_user_id
    AND question_id = p_question_id
    AND (
      (p_duel_id IS NULL AND duel_id IS NULL)
      OR (p_duel_id IS NOT NULL AND duel_id = p_duel_id)
    )
  ORDER BY issued_at DESC
  LIMIT 1
  FOR UPDATE;

  IF v_attempt.id IS NULL THEN
    RAISE EXCEPTION 'Frageversuch nicht gefunden.';
  END IF;

  IF v_attempt.answered_at IS NOT NULL THEN
    RAISE EXCEPTION 'Diese Frage wurde bereits beantwortet.';
  END IF;

  IF COALESCE(v_attempt.time_joker_used, FALSE) THEN
    RAISE EXCEPTION 'Für diese Frage wurde bereits ein Zeitjoker eingesetzt.';
  END IF;

  UPDATE public.question_attempts
  SET time_joker_used = TRUE
  WHERE id = v_attempt.id;

  v_new_count := GREATEST(0, COALESCE(v_user.time_jokers, 0) - 1);

  UPDATE public.users
  SET time_jokers = v_new_count,
      last_active_at = NOW()
  WHERE id = p_user_id;

  RETURN jsonb_build_object(
    'success', TRUE,
    'bonus_seconds', 20,
    'time_jokers_left', v_new_count,
    'max_jokers', 10
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.use_time_joker(p_user_id uuid, p_question_id uuid, p_recovery_code text, p_duel_id uuid, p_mode text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.use_time_joker(p_user_id uuid, p_question_id uuid, p_recovery_code text, p_duel_id uuid, p_mode text) TO anon, authenticated;

-- public.verify_admin_password(p_password text)
CREATE OR REPLACE FUNCTION public.verify_admin_password(p_password text)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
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
$function$;
REVOKE ALL ON FUNCTION public.verify_admin_password(p_password text) FROM PUBLIC, anon, authenticated;

-- public.verify_group_code(p_code text)
CREATE OR REPLACE FUNCTION public.verify_group_code(p_code text)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_res JSONB;
BEGIN
  v_res := public.verify_group_code_ip(p_code, 'global');
  IF coalesce((v_res ->> 'locked')::boolean, FALSE) THEN
    RAISE EXCEPTION '%', v_res ->> 'error' USING ERRCODE = '28000';
  END IF;
  RETURN coalesce((v_res ->> 'valid')::boolean, FALSE);
END;
$function$;
REVOKE ALL ON FUNCTION public.verify_group_code(p_code text) FROM PUBLIC, anon, authenticated;

-- public.verify_group_code_ip(p_code text, p_client_ip_hash text)
CREATE OR REPLACE FUNCTION public.verify_group_code_ip(p_code text, p_client_ip_hash text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_bucket TEXT := 'group_code:' || coalesce(NULLIF(trim(p_client_ip_hash), ''), 'global');
  v_lock_msg TEXT;
  v_hash TEXT;
  v_norm TEXT;
  v_ok BOOLEAN := FALSE;
BEGIN
  v_lock_msg := public._get_rate_limit_message(v_bucket);
  IF v_lock_msg IS NOT NULL THEN
    RETURN jsonb_build_object('ok', FALSE, 'error', v_lock_msg, 'locked', TRUE);
  END IF;

  IF p_code IS NULL OR length(trim(p_code)) = 0 OR length(p_code) > 64 THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', FALSE, 'valid', FALSE);
  END IF;

  v_norm := upper(trim(p_code));

  SELECT value INTO v_hash
  FROM public.app_settings
  WHERE key = 'group_access_code_hash';

  v_ok := (v_hash IS NOT NULL AND crypt(v_norm, v_hash) = v_hash);

  IF NOT v_ok THEN
    PERFORM public._record_rate_limit_failure(v_bucket, 5, INTERVAL '15 minutes', INTERVAL '15 minutes');
    RETURN jsonb_build_object('ok', TRUE, 'valid', FALSE);
  END IF;

  RETURN jsonb_build_object('ok', TRUE, 'valid', TRUE);
END;
$function$;
REVOKE ALL ON FUNCTION public.verify_group_code_ip(p_code text, p_client_ip_hash text) FROM PUBLIC, anon, authenticated;

-- public.withdraw_duel(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
CREATE OR REPLACE FUNCTION public.withdraw_duel(p_duel_id uuid, p_user_id uuid, p_recovery_code text)
 RETURNS boolean
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_duel public.duels%ROWTYPE;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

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
$function$;
REVOKE ALL ON FUNCTION public.withdraw_duel(p_duel_id uuid, p_user_id uuid, p_recovery_code text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.withdraw_duel(p_duel_id uuid, p_user_id uuid, p_recovery_code text) TO anon, authenticated;

-- -----------------------------------------------------------------------------
-- 6. NICHT-GEHEIME STANDARD-EINSTELLUNGEN
-- -----------------------------------------------------------------------------
INSERT INTO public.app_settings (key, value, updated_at)
VALUES
  ('activity_feed_enabled_kinds', '["duel_completed","daily_completed","joker_won","duel_reaction","new_topic"]', NOW()),
  ('quci_paused', 'false', NOW())
ON CONFLICT (key) DO NOTHING;

-- -----------------------------------------------------------------------------
-- 7. PG_CRON-JOBS (IDEMPOTENT)
-- -----------------------------------------------------------------------------

SELECT cron.schedule('privacy_retention_cleanup', '0 3 * * *', 'SELECT public._cleanup_privacy_and_rate_limits();')
WHERE NOT EXISTS (SELECT 1 FROM cron.job WHERE jobname = 'privacy_retention_cleanup');
SELECT cron.schedule('quci_daily_heart', '0 15 * * *', 'SELECT public._quci_maybe_send_heart();')
WHERE NOT EXISTS (SELECT 1 FROM cron.job WHERE jobname = 'quci_daily_heart');
SELECT cron.schedule('quci_duel_invites', '0 8,10,12,14,16,18,20 * * *', 'SELECT public._quci_maybe_create_duel();')
WHERE NOT EXISTS (SELECT 1 FROM cron.job WHERE jobname = 'quci_duel_invites');
SELECT cron.schedule('quci_play_duels', '*/10 * * * *', 'SELECT public._quci_cleanup_expired_duels(); SELECT public._quci_play_duels();')
WHERE NOT EXISTS (SELECT 1 FROM cron.job WHERE jobname = 'quci_play_duels');

-- -----------------------------------------------------------------------------
-- 8. INITIALE ZUGANGSDATEN (NUR BEI FRESH DEPLOY AUSFÜHREN!)
-- -----------------------------------------------------------------------------
-- Eigene starke Werte einsetzen (NIEMALS im Repository committen):
--
-- INSERT INTO public.app_settings (key, value, updated_at) VALUES
--   ('group_access_code_hash', extensions.crypt('DEIN_GRUPPEN_CODE', extensions.gen_salt('bf', 10)), NOW()),
--   ('admin_password_hash',    extensions.crypt('DEIN_ADMIN_PASSWORT', extensions.gen_salt('bf', 10)), NOW())
-- ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value, updated_at = NOW();
--
-- Anschließend die Edge Function `supabase/functions/auth-gateway` deployen,
-- damit Login/Registrierung/Account-Löschung IP-Rate-Limited über service_role
-- laufen.
