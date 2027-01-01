-- =============================================================================
-- MIGRATION: Vollständiges Joker-System (Zeit-, Tausch-, Doppeln- & Jahresjoker)
-- Abgestufte Limits:
--   - Zeitjoker (Tagessieg): max. 5 (+20 Sek.)
--   - Tauschjoker (Wochensieg): max. 3 (neue Frage aus Standardthemen, gl. Schwierigkeit)
--   - Doppelnjoker (Monatssieg): max. 2 (2x Punkte bei richtiger Antwort)
--   - Jahresjoker / Ausschlussjoker (Jahressieg, Champion-Bonus): max. 1 pro Woche
--     (Reset jeden Montag 00:00 Europe/Berlin, nicht ansparbar, 1 Kalenderjahr gültig,
--     mit anderen Jokern kombinierbar; erst Tausch, dann Ausschluss)
-- =============================================================================

BEGIN;

-- 1. Spalten & abgestufte Limits auf public.users
UPDATE public.users
SET time_jokers = LEAST(5, GREATEST(0, COALESCE(time_jokers, 0)))
WHERE time_jokers IS NULL OR time_jokers < 0 OR time_jokers > 5;

ALTER TABLE public.users
  DROP CONSTRAINT IF EXISTS users_time_jokers_range;

ALTER TABLE public.users
  ADD CONSTRAINT users_time_jokers_range CHECK (time_jokers >= 0 AND time_jokers <= 5);

ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS swap_jokers INTEGER NOT NULL DEFAULT 0;

ALTER TABLE public.users
  DROP CONSTRAINT IF EXISTS users_swap_jokers_range;

ALTER TABLE public.users
  ADD CONSTRAINT users_swap_jokers_range CHECK (swap_jokers >= 0 AND swap_jokers <= 3);

ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS double_jokers INTEGER NOT NULL DEFAULT 0;

ALTER TABLE public.users
  DROP CONSTRAINT IF EXISTS users_double_jokers_range;

ALTER TABLE public.users
  ADD CONSTRAINT users_double_jokers_range CHECK (double_jokers >= 0 AND double_jokers <= 2);

-- 2. Spalten auf public.question_attempts
ALTER TABLE public.question_attempts
  ADD COLUMN IF NOT EXISTS swap_joker_used BOOLEAN NOT NULL DEFAULT FALSE,
  ADD COLUMN IF NOT EXISTS swapped_from_question_id UUID NULL,
  ADD COLUMN IF NOT EXISTS double_joker_used BOOLEAN NOT NULL DEFAULT FALSE,
  ADD COLUMN IF NOT EXISTS eliminate_joker_used BOOLEAN NOT NULL DEFAULT FALSE,
  ADD COLUMN IF NOT EXISTS eliminated_option TEXT NULL;

CREATE INDEX IF NOT EXISTS idx_question_attempts_swapped_from
  ON public.question_attempts (user_id, swapped_from_question_id)
  WHERE swapped_from_question_id IS NOT NULL;

-- 3. Abrechnungs- & Award-Tabellen für Wochen-, Monats- und Jahressiege
CREATE TABLE IF NOT EXISTS public.weekly_joker_settlements (
  settled_week DATE PRIMARY KEY,
  max_points BIGINT NOT NULL DEFAULT 0,
  winner_count INTEGER NOT NULL DEFAULT 0,
  settled_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
ALTER TABLE public.weekly_joker_settlements ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.weekly_joker_settlements FROM PUBLIC, anon, authenticated;

CREATE TABLE IF NOT EXISTS public.weekly_joker_awards (
  award_week DATE NOT NULL REFERENCES public.weekly_joker_settlements(settled_week) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  points BIGINT NOT NULL,
  awarded_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (award_week, user_id)
);
ALTER TABLE public.weekly_joker_awards ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.weekly_joker_awards FROM PUBLIC, anon, authenticated;

CREATE TABLE IF NOT EXISTS public.monthly_joker_settlements (
  settled_month DATE PRIMARY KEY,
  max_points BIGINT NOT NULL DEFAULT 0,
  winner_count INTEGER NOT NULL DEFAULT 0,
  settled_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
ALTER TABLE public.monthly_joker_settlements ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.monthly_joker_settlements FROM PUBLIC, anon, authenticated;

CREATE TABLE IF NOT EXISTS public.monthly_joker_awards (
  award_month DATE NOT NULL REFERENCES public.monthly_joker_settlements(settled_month) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  points BIGINT NOT NULL,
  awarded_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (award_month, user_id)
);
ALTER TABLE public.monthly_joker_awards ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.monthly_joker_awards FROM PUBLIC, anon, authenticated;

CREATE TABLE IF NOT EXISTS public.yearly_joker_settlements (
  settled_year DATE PRIMARY KEY,
  max_points BIGINT NOT NULL DEFAULT 0,
  winner_count INTEGER NOT NULL DEFAULT 0,
  settled_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
ALTER TABLE public.yearly_joker_settlements ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.yearly_joker_settlements FROM PUBLIC, anon, authenticated;

CREATE TABLE IF NOT EXISTS public.yearly_joker_awards (
  award_year DATE NOT NULL REFERENCES public.yearly_joker_settlements(settled_year) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  points BIGINT NOT NULL,
  awarded_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (award_year, user_id)
);
ALTER TABLE public.yearly_joker_awards ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.yearly_joker_awards FROM PUBLIC, anon, authenticated;

-- 4. Wöchentliche Nutzung des Jahresjokers (Ausschlussjoker, Reset Montag 00:00 Europe/Berlin, nicht ansparbar)
CREATE TABLE IF NOT EXISTS public.yearly_joker_weekly_uses (
  use_week_start DATE NOT NULL,
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  question_id UUID NULL,
  duel_id UUID NULL,
  used_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (use_week_start, user_id)
);
ALTER TABLE public.yearly_joker_weekly_uses ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE public.yearly_joker_weekly_uses FROM PUBLIC, anon, authenticated;

-- 5. Interne Settlement-Funktionen (ohne Bots, Gleichstand zählt für alle Erstplatzierten)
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
    JOIN public.users u ON u.id = se.user_id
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
      SET time_jokers = LEAST(5, COALESCE(u.time_jokers, 0) + 1)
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

CREATE OR REPLACE FUNCTION public._settle_weekly_jokers()
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_current_week DATE := date_trunc('week', NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_rec RECORD;
  v_max_points BIGINT;
  v_winner_count INTEGER;
  v_settled_total INTEGER := 0;
BEGIN
  PERFORM pg_advisory_xact_lock(hashtext('quizcircle_settle_weekly_jokers'));

  FOR v_rec IN
    SELECT DISTINCT date_trunc('week', se.earned_at AT TIME ZONE 'Europe/Berlin')::date AS period_start
    FROM public.score_events se
    JOIN public.users u ON u.id = se.user_id
    WHERE NOT COALESCE(u.is_bot, FALSE)
      AND date_trunc('week', se.earned_at AT TIME ZONE 'Europe/Berlin')::date < v_current_week
      AND NOT EXISTS (
        SELECT 1
        FROM public.weekly_joker_settlements s
        WHERE s.settled_week = date_trunc('week', se.earned_at AT TIME ZONE 'Europe/Berlin')::date
      )
    ORDER BY period_start ASC
  LOOP
    SELECT COALESCE(MAX(t.total_points), 0)
    INTO v_max_points
    FROM (
      SELECT se.user_id, SUM(se.points)::bigint AS total_points
      FROM public.score_events se
      INNER JOIN public.users u ON u.id = se.user_id
      WHERE NOT COALESCE(u.is_bot, FALSE)
        AND date_trunc('week', se.earned_at AT TIME ZONE 'Europe/Berlin')::date = v_rec.period_start
      GROUP BY se.user_id
      HAVING SUM(se.points) > 0
    ) t;

    IF v_max_points <= 0 THEN
      INSERT INTO public.weekly_joker_settlements (settled_week, max_points, winner_count)
      VALUES (v_rec.period_start, 0, 0)
      ON CONFLICT (settled_week) DO NOTHING;
      CONTINUE;
    END IF;

    INSERT INTO public.weekly_joker_settlements (settled_week, max_points, winner_count)
    VALUES (v_rec.period_start, v_max_points, 0)
    ON CONFLICT (settled_week) DO NOTHING;

    WITH winners AS (
      SELECT se.user_id, SUM(se.points)::bigint AS total_points
      FROM public.score_events se
      INNER JOIN public.users u ON u.id = se.user_id
      WHERE NOT COALESCE(u.is_bot, FALSE)
        AND date_trunc('week', se.earned_at AT TIME ZONE 'Europe/Berlin')::date = v_rec.period_start
      GROUP BY se.user_id
      HAVING SUM(se.points) = v_max_points
    ),
    inserted_awards AS (
      INSERT INTO public.weekly_joker_awards (award_week, user_id, points)
      SELECT v_rec.period_start, w.user_id, w.total_points
      FROM winners w
      ON CONFLICT (award_week, user_id) DO NOTHING
      RETURNING user_id
    ),
    updated_users AS (
      UPDATE public.users u
      SET swap_jokers = LEAST(3, COALESCE(u.swap_jokers, 0) + 1)
      FROM inserted_awards ia
      WHERE u.id = ia.user_id
      RETURNING u.id
    )
    SELECT COUNT(*)::int INTO v_winner_count FROM inserted_awards;

    UPDATE public.weekly_joker_settlements
    SET winner_count = COALESCE(v_winner_count, 0)
    WHERE settled_week = v_rec.period_start;

    v_settled_total := v_settled_total + 1;
  END LOOP;

  RETURN v_settled_total;
END;
$function$;
REVOKE ALL ON FUNCTION public._settle_weekly_jokers() FROM PUBLIC, anon, authenticated;

CREATE OR REPLACE FUNCTION public._settle_monthly_jokers()
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_current_month DATE := date_trunc('month', NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_rec RECORD;
  v_max_points BIGINT;
  v_winner_count INTEGER;
  v_settled_total INTEGER := 0;
BEGIN
  PERFORM pg_advisory_xact_lock(hashtext('quizcircle_settle_monthly_jokers'));

  FOR v_rec IN
    SELECT DISTINCT date_trunc('month', se.earned_at AT TIME ZONE 'Europe/Berlin')::date AS period_start
    FROM public.score_events se
    JOIN public.users u ON u.id = se.user_id
    WHERE NOT COALESCE(u.is_bot, FALSE)
      AND date_trunc('month', se.earned_at AT TIME ZONE 'Europe/Berlin')::date < v_current_month
      AND NOT EXISTS (
        SELECT 1
        FROM public.monthly_joker_settlements s
        WHERE s.settled_month = date_trunc('month', se.earned_at AT TIME ZONE 'Europe/Berlin')::date
      )
    ORDER BY period_start ASC
  LOOP
    SELECT COALESCE(MAX(t.total_points), 0)
    INTO v_max_points
    FROM (
      SELECT se.user_id, SUM(se.points)::bigint AS total_points
      FROM public.score_events se
      INNER JOIN public.users u ON u.id = se.user_id
      WHERE NOT COALESCE(u.is_bot, FALSE)
        AND date_trunc('month', se.earned_at AT TIME ZONE 'Europe/Berlin')::date = v_rec.period_start
      GROUP BY se.user_id
      HAVING SUM(se.points) > 0
    ) t;

    IF v_max_points <= 0 THEN
      INSERT INTO public.monthly_joker_settlements (settled_month, max_points, winner_count)
      VALUES (v_rec.period_start, 0, 0)
      ON CONFLICT (settled_month) DO NOTHING;
      CONTINUE;
    END IF;

    INSERT INTO public.monthly_joker_settlements (settled_month, max_points, winner_count)
    VALUES (v_rec.period_start, v_max_points, 0)
    ON CONFLICT (settled_month) DO NOTHING;

    WITH winners AS (
      SELECT se.user_id, SUM(se.points)::bigint AS total_points
      FROM public.score_events se
      INNER JOIN public.users u ON u.id = se.user_id
      WHERE NOT COALESCE(u.is_bot, FALSE)
        AND date_trunc('month', se.earned_at AT TIME ZONE 'Europe/Berlin')::date = v_rec.period_start
      GROUP BY se.user_id
      HAVING SUM(se.points) = v_max_points
    ),
    inserted_awards AS (
      INSERT INTO public.monthly_joker_awards (award_month, user_id, points)
      SELECT v_rec.period_start, w.user_id, w.total_points
      FROM winners w
      ON CONFLICT (award_month, user_id) DO NOTHING
      RETURNING user_id
    ),
    updated_users AS (
      UPDATE public.users u
      SET double_jokers = LEAST(2, COALESCE(u.double_jokers, 0) + 1)
      FROM inserted_awards ia
      WHERE u.id = ia.user_id
      RETURNING u.id
    )
    SELECT COUNT(*)::int INTO v_winner_count FROM inserted_awards;

    UPDATE public.monthly_joker_settlements
    SET winner_count = COALESCE(v_winner_count, 0)
    WHERE settled_month = v_rec.period_start;

    v_settled_total := v_settled_total + 1;
  END LOOP;

  RETURN v_settled_total;
END;
$function$;
REVOKE ALL ON FUNCTION public._settle_monthly_jokers() FROM PUBLIC, anon, authenticated;

CREATE OR REPLACE FUNCTION public._settle_yearly_jokers()
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_current_year DATE := date_trunc('year', NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_rec RECORD;
  v_max_points BIGINT;
  v_winner_count INTEGER;
  v_settled_total INTEGER := 0;
BEGIN
  PERFORM pg_advisory_xact_lock(hashtext('quizcircle_settle_yearly_jokers'));

  FOR v_rec IN
    SELECT DISTINCT date_trunc('year', se.earned_at AT TIME ZONE 'Europe/Berlin')::date AS period_start
    FROM public.score_events se
    JOIN public.users u ON u.id = se.user_id
    WHERE NOT COALESCE(u.is_bot, FALSE)
      AND date_trunc('year', se.earned_at AT TIME ZONE 'Europe/Berlin')::date < v_current_year
      AND NOT EXISTS (
        SELECT 1
        FROM public.yearly_joker_settlements s
        WHERE s.settled_year = date_trunc('year', se.earned_at AT TIME ZONE 'Europe/Berlin')::date
      )
    ORDER BY period_start ASC
  LOOP
    SELECT COALESCE(MAX(t.total_points), 0)
    INTO v_max_points
    FROM (
      SELECT se.user_id, SUM(se.points)::bigint AS total_points
      FROM public.score_events se
      INNER JOIN public.users u ON u.id = se.user_id
      WHERE NOT COALESCE(u.is_bot, FALSE)
        AND date_trunc('year', se.earned_at AT TIME ZONE 'Europe/Berlin')::date = v_rec.period_start
      GROUP BY se.user_id
      HAVING SUM(se.points) > 0
    ) t;

    IF v_max_points <= 0 THEN
      INSERT INTO public.yearly_joker_settlements (settled_year, max_points, winner_count)
      VALUES (v_rec.period_start, 0, 0)
      ON CONFLICT (settled_year) DO NOTHING;
      CONTINUE;
    END IF;

    INSERT INTO public.yearly_joker_settlements (settled_year, max_points, winner_count)
    VALUES (v_rec.period_start, v_max_points, 0)
    ON CONFLICT (settled_year) DO NOTHING;

    WITH winners AS (
      SELECT se.user_id, SUM(se.points)::bigint AS total_points
      FROM public.score_events se
      INNER JOIN public.users u ON u.id = se.user_id
      WHERE NOT COALESCE(u.is_bot, FALSE)
        AND date_trunc('year', se.earned_at AT TIME ZONE 'Europe/Berlin')::date = v_rec.period_start
      GROUP BY se.user_id
      HAVING SUM(se.points) = v_max_points
    ),
    inserted_awards AS (
      INSERT INTO public.yearly_joker_awards (award_year, user_id, points)
      SELECT v_rec.period_start, w.user_id, w.total_points
      FROM winners w
      ON CONFLICT (award_year, user_id) DO NOTHING
      RETURNING user_id
    )
    SELECT COUNT(*)::int INTO v_winner_count FROM inserted_awards;

    UPDATE public.yearly_joker_settlements
    SET winner_count = COALESCE(v_winner_count, 0)
    WHERE settled_year = v_rec.period_start;

    v_settled_total := v_settled_total + 1;
  END LOOP;

  RETURN v_settled_total;
END;
$function$;
REVOKE ALL ON FUNCTION public._settle_yearly_jokers() FROM PUBLIC, anon, authenticated;

CREATE OR REPLACE FUNCTION public._settle_all_jokers()
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  PERFORM public._settle_daily_jokers();
  PERFORM public._settle_weekly_jokers();
  PERFORM public._settle_monthly_jokers();
  PERFORM public._settle_yearly_jokers();
END;
$function$;
REVOKE ALL ON FUNCTION public._settle_all_jokers() FROM PUBLIC, anon, authenticated;

-- 6. Öffentliche Abfrage-RPCs
CREATE OR REPLACE FUNCTION public.get_my_jokers(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_now_local TIMESTAMP;
  v_current_week DATE;
  v_prev_year DATE;
  v_daily_wins INTEGER := 0;
  v_weekly_wins INTEGER := 0;
  v_monthly_wins INTEGER := 0;
  v_yearly_wins INTEGER := 0;
  v_is_champion BOOLEAN := FALSE;
  v_used_this_week BOOLEAN := FALSE;
  v_recent_dates JSONB := '[]'::jsonb;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);
  PERFORM public._settle_all_jokers();

  SELECT * INTO v_user FROM public.users WHERE id = p_user_id;

  v_now_local := NOW() AT TIME ZONE 'Europe/Berlin';
  v_current_week := date_trunc('week', v_now_local)::date;
  v_prev_year := (date_trunc('year', v_now_local) - INTERVAL '1 year')::date;

  SELECT COUNT(*)::int INTO v_daily_wins FROM public.daily_joker_awards WHERE user_id = p_user_id;
  SELECT COUNT(*)::int INTO v_weekly_wins FROM public.weekly_joker_awards WHERE user_id = p_user_id;
  SELECT COUNT(*)::int INTO v_monthly_wins FROM public.monthly_joker_awards WHERE user_id = p_user_id;
  SELECT COUNT(*)::int INTO v_yearly_wins FROM public.yearly_joker_awards WHERE user_id = p_user_id;

  SELECT EXISTS(
    SELECT 1 FROM public.yearly_joker_awards
    WHERE award_year = v_prev_year AND user_id = p_user_id
  ) INTO v_is_champion;

  IF v_is_champion THEN
    SELECT EXISTS(
      SELECT 1 FROM public.yearly_joker_weekly_uses
      WHERE use_week_start = v_current_week AND user_id = p_user_id
    ) INTO v_used_this_week;
  END IF;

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
    'time_jokers', LEAST(5, GREATEST(0, COALESCE(v_user.time_jokers, 0))),
    'max_jokers', 5,
    'max_time_jokers', 5,
    'bonus_seconds', 20,
    'swap_jokers', LEAST(3, GREATEST(0, COALESCE(v_user.swap_jokers, 0))),
    'max_swap_jokers', 3,
    'double_jokers', LEAST(2, GREATEST(0, COALESCE(v_user.double_jokers, 0))),
    'max_double_jokers', 2,
    'is_yearly_champion', v_is_champion,
    'champion_year', CASE WHEN v_is_champion THEN EXTRACT(YEAR FROM v_prev_year)::int ELSE NULL END,
    'eliminate_jokers', CASE WHEN v_is_champion AND NOT v_used_this_week THEN 1 ELSE 0 END,
    'max_eliminate_jokers', 1,
    'eliminate_used_this_week', v_used_this_week,
    'total_daily_wins', v_daily_wins,
    'total_weekly_wins', v_weekly_wins,
    'total_monthly_wins', v_monthly_wins,
    'total_yearly_wins', v_yearly_wins,
    'recent_win_dates', v_recent_dates
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_jokers(uuid, text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_jokers(uuid, text) TO anon, authenticated;

-- Rückwärtskompatible get_my_time_jokers delegiert an get_my_jokers
CREATE OR REPLACE FUNCTION public.get_my_time_jokers(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
BEGIN
  RETURN public.get_my_jokers(p_user_id, p_recovery_code);
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_time_jokers(uuid, text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_time_jokers(uuid, text) TO anon, authenticated;

-- get_my_period_wins erweitert um weekly_wins
CREATE OR REPLACE FUNCTION public.get_my_period_wins(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_daily_wins INTEGER := 0;
  v_weekly_wins INTEGER := 0;
  v_monthly_wins INTEGER := 0;
  v_yearly_wins INTEGER := 0;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  PERFORM public._settle_all_jokers();

  SELECT COUNT(*)::int INTO v_daily_wins FROM public.daily_joker_awards WHERE user_id = v_user.id;
  SELECT COUNT(*)::int INTO v_weekly_wins FROM public.weekly_joker_awards WHERE user_id = v_user.id;
  SELECT COUNT(*)::int INTO v_monthly_wins FROM public.monthly_joker_awards WHERE user_id = v_user.id;
  SELECT COUNT(*)::int INTO v_yearly_wins FROM public.yearly_joker_awards WHERE user_id = v_user.id;

  RETURN jsonb_build_object(
    'daily_wins', v_daily_wins,
    'weekly_wins', v_weekly_wins,
    'monthly_wins', v_monthly_wins,
    'yearly_wins', v_yearly_wins,
    'total_wins', v_daily_wins + v_weekly_wins + v_monthly_wins + v_yearly_wins
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.get_my_period_wins(uuid, text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_period_wins(uuid, text) TO anon, authenticated;

-- 7. Joker-Einsatz-RPCs
CREATE OR REPLACE FUNCTION public.use_time_joker(
  p_user_id UUID,
  p_question_id UUID,
  p_recovery_code TEXT,
  p_duel_id UUID DEFAULT NULL::uuid,
  p_mode TEXT DEFAULT 'single'::text
)
RETURNS JSONB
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
  PERFORM public._settle_all_jokers();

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
  IF COALESCE(v_attempt.double_joker_used, FALSE) THEN
    RAISE EXCEPTION 'Pro Quiz ist regulär nur ein Joker einsetzbar.';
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
    'max_jokers', 5
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.use_time_joker(uuid, uuid, text, uuid, text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.use_time_joker(uuid, uuid, text, uuid, text) TO anon, authenticated;

CREATE OR REPLACE FUNCTION public.use_double_joker(
  p_user_id UUID,
  p_question_id UUID,
  p_recovery_code TEXT,
  p_duel_id UUID DEFAULT NULL::uuid,
  p_mode TEXT DEFAULT 'single'::text
)
RETURNS JSONB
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
  PERFORM public._settle_all_jokers();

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
  IF COALESCE(v_user.double_jokers, 0) <= 0 THEN
    RAISE EXCEPTION 'Du hast aktuell keine Doppelnjoker mehr.';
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
  IF COALESCE(v_attempt.double_joker_used, FALSE) THEN
    RAISE EXCEPTION 'Für diese Frage wurde bereits ein Doppelnjoker eingesetzt.';
  END IF;
  IF COALESCE(v_attempt.time_joker_used, FALSE) THEN
    RAISE EXCEPTION 'Pro Quiz ist regulär nur ein Joker einsetzbar.';
  END IF;

  UPDATE public.question_attempts
  SET double_joker_used = TRUE
  WHERE id = v_attempt.id;

  v_new_count := GREATEST(0, COALESCE(v_user.double_jokers, 0) - 1);

  UPDATE public.users
  SET double_jokers = v_new_count,
      last_active_at = NOW()
  WHERE id = p_user_id;

  RETURN jsonb_build_object(
    'success', TRUE,
    'double_jokers_left', v_new_count,
    'max_double_jokers', 2
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.use_double_joker(uuid, uuid, text, uuid, text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.use_double_joker(uuid, uuid, text, uuid, text) TO anon, authenticated;

CREATE OR REPLACE FUNCTION public.use_eliminate_joker(
  p_user_id UUID,
  p_question_id UUID,
  p_recovery_code TEXT,
  p_duel_id UUID DEFAULT NULL::uuid,
  p_mode TEXT DEFAULT 'single'::text
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_duel public.duels%ROWTYPE;
  v_q public.questions%ROWTYPE;
  v_attempt public.question_attempts%ROWTYPE;
  v_now_local TIMESTAMP := NOW() AT TIME ZONE 'Europe/Berlin';
  v_current_week DATE := date_trunc('week', v_now_local)::date;
  v_prev_year DATE := (date_trunc('year', v_now_local) - INTERVAL '1 year')::date;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
  v_eliminated TEXT;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);
  PERFORM public._settle_all_jokers();

  SELECT * INTO v_q FROM public.questions WHERE id = p_question_id;
  IF v_q.id IS NULL THEN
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

  IF NOT EXISTS (
    SELECT 1 FROM public.yearly_joker_awards
    WHERE award_year = v_prev_year AND user_id = p_user_id
  ) THEN
    RAISE EXCEPTION 'Der Ausschlussjoker (Jahresjoker) steht nur dem amtierenden Jahressieger zu.';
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

  -- Idempotenz: falls für genau diese Frage bereits aktiviert, dieselbe Option zurückgeben
  IF COALESCE(v_attempt.eliminate_joker_used, FALSE) AND v_attempt.eliminated_option IS NOT NULL THEN
    RETURN jsonb_build_object(
      'success', TRUE,
      'eliminated_option', v_attempt.eliminated_option,
      'eliminate_jokers_left', 0,
      'max_eliminate_jokers', 1
    );
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.yearly_joker_weekly_uses
    WHERE use_week_start = v_current_week AND user_id = p_user_id
  ) THEN
    RAISE EXCEPTION 'Du hast deinen Jahresjoker für diese Woche bereits eingesetzt (Reset jeden Montag).';
  END IF;

  SELECT opt INTO v_eliminated
  FROM unnest(ARRAY['A', 'B', 'C', 'D']::text[]) AS opt
  WHERE opt <> upper(trim(v_q.correct_option))
  ORDER BY random()
  LIMIT 1;

  INSERT INTO public.yearly_joker_weekly_uses (use_week_start, user_id, question_id, duel_id, used_at)
  VALUES (v_current_week, p_user_id, p_question_id, p_duel_id, NOW());

  UPDATE public.question_attempts
  SET eliminate_joker_used = TRUE,
      eliminated_option = v_eliminated
  WHERE id = v_attempt.id;

  UPDATE public.users SET last_active_at = NOW() WHERE id = p_user_id;

  RETURN jsonb_build_object(
    'success', TRUE,
    'eliminated_option', v_eliminated,
    'eliminate_jokers_left', 0,
    'max_eliminate_jokers', 1
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.use_eliminate_joker(uuid, uuid, text, uuid, text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.use_eliminate_joker(uuid, uuid, text, uuid, text) TO anon, authenticated;

CREATE OR REPLACE FUNCTION public.use_swap_joker(
  p_user_id UUID,
  p_question_id UUID,
  p_recovery_code TEXT,
  p_duel_id UUID DEFAULT NULL::uuid,
  p_mode TEXT DEFAULT 'single'::text,
  p_exclude_ids UUID[] DEFAULT ARRAY[]::uuid[]
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_duel public.duels%ROWTYPE;
  v_orig_q public.questions%ROWTYPE;
  v_new_q RECORD;
  v_attempt public.question_attempts%ROWTYPE;
  v_safe_mode TEXT := CASE
    WHEN p_mode = 'mixed' THEN 'mixed'
    WHEN p_mode = 'mixed_8' THEN 'mixed_8'
    ELSE 'single'
  END;
  v_new_count INTEGER;
  v_orig_slot_id UUID;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);
  PERFORM public._settle_all_jokers();

  SELECT * INTO v_orig_q FROM public.questions WHERE id = p_question_id;
  IF v_orig_q.id IS NULL THEN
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
  IF COALESCE(v_user.swap_jokers, 0) <= 0 THEN
    RAISE EXCEPTION 'Du hast aktuell keine Tauschjoker mehr.';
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
  IF COALESCE(v_attempt.eliminate_joker_used, FALSE) THEN
    RAISE EXCEPTION 'Der Ausschlussjoker wurde für diese Frage bereits aktiviert. Bitte erst tauschen, dann ausschließen.';
  END IF;
  IF COALESCE(v_attempt.time_joker_used, FALSE) OR COALESCE(v_attempt.double_joker_used, FALSE) THEN
    RAISE EXCEPTION 'Pro Quiz ist regulär nur ein Joker einsetzbar.';
  END IF;

  -- Neue zufällige Frage aus Standardthemen bei gleichem Schwierigkeitsgrad (ungespielt bevorzugt)
  SELECT q.id, q.topic_id, t.name AS topic_name, q.question_text, q.option_a, q.option_b, q.option_c, q.option_d, q.difficulty
  INTO v_new_q
  FROM public.questions q
  JOIN public.topics t ON t.id = q.topic_id
  LEFT JOIN public.user_question_history h
    ON h.user_id = p_user_id AND h.question_id = q.id
  WHERE t.is_active = TRUE
    AND COALESCE(t.is_special, FALSE) = FALSE
    AND q.difficulty = v_orig_q.difficulty
    AND q.id <> p_question_id
    AND NOT (q.id = ANY(COALESCE(p_exclude_ids, ARRAY[]::uuid[])))
  ORDER BY (h.question_id IS NULL) DESC, random()
  LIMIT 1;

  IF v_new_q.id IS NULL THEN
    RAISE EXCEPTION 'Aktuell keine passende Ersatzfrage in den Standardthemen gefunden.';
  END IF;

  v_orig_slot_id := COALESCE(v_attempt.swapped_from_question_id, p_question_id);

  -- Alten Attempt entfernen, damit keine offenen Duplikate zurückbleiben
  DELETE FROM public.question_attempts WHERE id = v_attempt.id;

  -- Neuen Attempt für Ersatzfrage anlegen
  IF p_duel_id IS NULL THEN
    INSERT INTO public.question_attempts (
      user_id, question_id, duel_id, mode, issued_at, swap_joker_used, swapped_from_question_id
    )
    VALUES (
      p_user_id, v_new_q.id, NULL, v_attempt.mode, NOW(), TRUE, v_orig_slot_id
    )
    ON CONFLICT (user_id, question_id) WHERE (duel_id IS NULL AND answered_at IS NULL)
    DO UPDATE SET
      issued_at = NOW(),
      mode = EXCLUDED.mode,
      swap_joker_used = TRUE,
      swapped_from_question_id = EXCLUDED.swapped_from_question_id,
      time_joker_used = FALSE,
      double_joker_used = FALSE,
      eliminate_joker_used = FALSE,
      eliminated_option = NULL;
  ELSE
    INSERT INTO public.question_attempts (
      user_id, question_id, duel_id, mode, issued_at, swap_joker_used, swapped_from_question_id
    )
    VALUES (
      p_user_id, v_new_q.id, p_duel_id, v_attempt.mode, NOW(), TRUE, v_orig_slot_id
    )
    ON CONFLICT (user_id, question_id, duel_id) WHERE (duel_id IS NOT NULL AND answered_at IS NULL)
    DO UPDATE SET
      issued_at = NOW(),
      mode = EXCLUDED.mode,
      swap_joker_used = TRUE,
      swapped_from_question_id = EXCLUDED.swapped_from_question_id,
      time_joker_used = FALSE,
      double_joker_used = FALSE,
      eliminate_joker_used = FALSE,
      eliminated_option = NULL;
  END IF;

  v_new_count := GREATEST(0, COALESCE(v_user.swap_jokers, 0) - 1);

  UPDATE public.users
  SET swap_jokers = v_new_count,
      last_active_at = NOW()
  WHERE id = p_user_id;

  RETURN jsonb_build_object(
    'success', TRUE,
    'swap_jokers_left', v_new_count,
    'max_swap_jokers', 3,
    'question', jsonb_build_object(
      'id', v_new_q.id,
      'topic_id', v_new_q.topic_id,
      'topic_name', v_new_q.topic_name,
      'question_text', v_new_q.question_text,
      'option_a', v_new_q.option_a,
      'option_b', v_new_q.option_b,
      'option_c', v_new_q.option_c,
      'option_d', v_new_q.option_d,
      'difficulty', v_new_q.difficulty
    )
  );
END;
$function$;
REVOKE ALL ON FUNCTION public.use_swap_joker(uuid, uuid, text, uuid, text, uuid[]) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.use_swap_joker(uuid, uuid, text, uuid, text, uuid[]) TO anon, authenticated;

-- 8. _submit_answer_internal um Doppelnjoker (2x Punkte bei richtiger Antwort) erweitern
CREATE OR REPLACE FUNCTION public._submit_answer_internal(
  p_user_id uuid,
  p_question_id uuid,
  p_selected_option text,
  p_elapsed_ms integer,
  p_mode text,
  p_topic_id uuid DEFAULT NULL::uuid,
  p_duel_id uuid DEFAULT NULL::uuid,
  p_recovery_code text DEFAULT NULL::text,
  p_mixed_difficulty boolean DEFAULT false
)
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
  v_double_applied BOOLEAN := FALSE;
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

  IF p_duel_id IS NULL AND v_attempt.mode IN ('single', 'mixed', 'mixed_8') THEN
    v_safe_mode := v_attempt.mode;
  END IF;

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
      'double_joker_used', COALESCE(v_attempt.double_joker_used, FALSE),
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
    IF COALESCE(v_attempt.double_joker_used, FALSE) THEN
      v_points_earned := v_points_earned * 2;
      v_double_applied := TRUE;
    END IF;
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
    'double_joker_used', v_double_applied,
    'streak_current', v_streak_current,
    'streak_progress', v_streak_progress,
    'streak_bonus', v_streak_bonus,
    'streak_triggered', v_streak_triggered,
    'streak_best', v_streak_best,
    'streak_count', v_streak_count
  );
END;
$function$;
REVOKE ALL ON FUNCTION public._submit_answer_internal(uuid, uuid, text, integer, text, uuid, uuid, text, boolean) FROM PUBLIC, anon, authenticated;

-- 9. submit_daily_challenge um Tauschjoker-Slots & Doppelnjoker erweitern
CREATE OR REPLACE FUNCTION public.submit_daily_challenge(
  p_user_id uuid,
  p_recovery_code text,
  p_answers jsonb
)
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
  v_slot_qid UUID;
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
    IF v_qid IS NULL THEN
      RAISE EXCEPTION 'Eine Antwort gehört nicht zur heutigen Challenge.';
    END IF;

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

    v_slot_qid := CASE
      WHEN v_qid = ANY(v_challenge.question_ids) THEN v_qid
      WHEN COALESCE(v_attempt.swap_joker_used, FALSE)
           AND v_attempt.swapped_from_question_id IS NOT NULL
           AND v_attempt.swapped_from_question_id = ANY(v_challenge.question_ids)
        THEN v_attempt.swapped_from_question_id
      ELSE NULL
    END;

    IF v_slot_qid IS NULL THEN
      RAISE EXCEPTION 'Eine Antwort gehört nicht zur heutigen Challenge.';
    END IF;

    IF v_slot_qid = ANY(v_seen) THEN
      RAISE EXCEPTION 'Doppelte Antwort für dieselbe Frage ist nicht erlaubt.';
    END IF;
    v_seen := array_append(v_seen, v_slot_qid);

    SELECT * INTO v_q FROM public.questions WHERE id = v_qid;
    v_selected := upper(trim(coalesce(v_ans ->> 'selected_option', '')));
    IF v_selected NOT IN ('', 'A', 'B', 'C', 'D') THEN
      v_selected := '';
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
      IF COALESCE(v_attempt.double_joker_used, FALSE) THEN
        v_points_earned := v_points_earned * 2;
      END IF;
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
REVOKE ALL ON FUNCTION public.submit_daily_challenge(uuid, text, jsonb) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.submit_daily_challenge(uuid, text, jsonb) TO anon, authenticated;

-- 10. admin_get_stats um alle Jokerarten & Sieger erweitern
CREATE OR REPLACE FUNCTION public.admin_get_stats(p_admin_password text)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_result jsonb;
  v_prev_year DATE := (date_trunc('year', NOW() AT TIME ZONE 'Europe/Berlin') - INTERVAL '1 year')::date;
BEGIN
  PERFORM public._assert_admin(p_admin_password);
  PERFORM public._settle_all_jokers();

  WITH non_bot_users AS (
    SELECT
      u.id,
      u.name,
      u.last_active_at,
      COALESCE(u.time_jokers, 0) AS time_jokers,
      COALESCE(u.swap_jokers, 0) AS swap_jokers,
      COALESCE(u.double_jokers, 0) AS double_jokers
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
    SELECT d.id AS duel_id, d.status, d.challenger_id, d.opponent_id, d.challenger_score, d.opponent_score, d.forfeited_by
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
      CASE WHEN d.challenger_id IN (SELECT id FROM bot_users) THEN d.opponent_id ELSE d.challenger_id END AS human_id,
      CASE WHEN d.challenger_id IN (SELECT id FROM bot_users) THEN d.opponent_score ELSE d.challenger_score END AS human_score,
      CASE WHEN d.challenger_id IN (SELECT id FROM bot_users) THEN d.challenger_score ELSE d.opponent_score END AS bot_score
    FROM public.duels d
    WHERE (d.challenger_id IN (SELECT id FROM bot_users) OR d.opponent_id IN (SELECT id FROM bot_users))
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
      (SELECT COUNT(*)::int FROM public.daily_joker_awards dja WHERE dja.user_id = u.id) AS jokers_won,
      (SELECT COUNT(*)::int FROM public.weekly_joker_awards wja WHERE wja.user_id = u.id) AS weekly_wins,
      (SELECT COUNT(*)::int FROM public.monthly_joker_awards mja WHERE mja.user_id = u.id) AS monthly_wins,
      (SELECT COUNT(*)::int FROM public.yearly_joker_awards yja WHERE yja.user_id = u.id) AS yearly_wins,
      u.time_jokers::int AS current_jokers,
      u.swap_jokers::int AS swap_jokers,
      u.double_jokers::int AS double_jokers
    FROM non_bot_users u
    WHERE (
      (SELECT COUNT(*) FROM public.daily_joker_awards dja WHERE dja.user_id = u.id) +
      (SELECT COUNT(*) FROM public.weekly_joker_awards wja WHERE wja.user_id = u.id) +
      (SELECT COUNT(*) FROM public.monthly_joker_awards mja WHERE mja.user_id = u.id) +
      (SELECT COUNT(*) FROM public.yearly_joker_awards yja WHERE yja.user_id = u.id)
    ) > 0
    ORDER BY
      (
        (SELECT COUNT(*) FROM public.daily_joker_awards dja WHERE dja.user_id = u.id) +
        (SELECT COUNT(*) FROM public.weekly_joker_awards wja WHERE wja.user_id = u.id) +
        (SELECT COUNT(*) FROM public.monthly_joker_awards mja WHERE mja.user_id = u.id) +
        (SELECT COUNT(*) FROM public.yearly_joker_awards yja WHERE yja.user_id = u.id)
      ) DESC,
      jokers_won DESC,
      u.name ASC
    LIMIT 5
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
      'jokers_in_circulation', (SELECT COALESCE(SUM(time_jokers + swap_jokers + double_jokers), 0)::int FROM non_bot_users),
      'jokers_used', (SELECT COUNT(*)::int FROM public.question_attempts qa JOIN non_bot_users u ON u.id = qa.user_id WHERE COALESCE(qa.time_joker_used, FALSE) OR COALESCE(qa.swap_joker_used, FALSE) OR COALESCE(qa.double_joker_used, FALSE) OR COALESCE(qa.eliminate_joker_used, FALSE)),
      'time_jokers_in_circulation', (SELECT COALESCE(SUM(time_jokers), 0)::int FROM non_bot_users),
      'time_jokers_used', (SELECT COUNT(*)::int FROM public.question_attempts qa JOIN non_bot_users u ON u.id = qa.user_id WHERE COALESCE(qa.time_joker_used, FALSE)),
      'swap_jokers_in_circulation', (SELECT COALESCE(SUM(swap_jokers), 0)::int FROM non_bot_users),
      'swap_jokers_used', (SELECT COUNT(*)::int FROM public.question_attempts qa JOIN non_bot_users u ON u.id = qa.user_id WHERE COALESCE(qa.swap_joker_used, FALSE)),
      'double_jokers_in_circulation', (SELECT COALESCE(SUM(double_jokers), 0)::int FROM non_bot_users),
      'double_jokers_used', (SELECT COUNT(*)::int FROM public.question_attempts qa JOIN non_bot_users u ON u.id = qa.user_id WHERE COALESCE(qa.double_joker_used, FALSE)),
      'eliminate_jokers_used', (SELECT COUNT(*)::int FROM public.yearly_joker_weekly_uses ywu JOIN non_bot_users u ON u.id = ywu.user_id),
      'yearly_champions_count', (SELECT COUNT(*)::int FROM public.yearly_joker_awards yja JOIN non_bot_users u ON u.id = yja.user_id WHERE yja.award_year = v_prev_year)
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
REVOKE ALL ON FUNCTION public.admin_get_stats(text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.admin_get_stats(text) TO anon, authenticated;

-- 11. Einmaliges Abrechnen aller abgeschlossenen Perioden
SELECT public._settle_all_jokers();

COMMIT;

NOTIFY pgrst, 'reload schema';
