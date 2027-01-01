-- =============================================================================
-- MIGRATION: Highlights-Pinnwand (Filter-Regeln, Privatsphäre-Default, Gruppen-Stats)
-- =============================================================================

BEGIN;

-- 1. Neue Accounts starten standardmäßig auf "Privat" (bestehende Accounts bleiben unverändert)
ALTER TABLE public.users
  ALTER COLUMN show_in_activity_feed SET DEFAULT FALSE;

ALTER TABLE public.users
  ALTER COLUMN activity_feed_kinds SET DEFAULT ARRAY[]::text[];

-- 2. get_my_activity_feed_kinds respektiert Privat-Standard
CREATE OR REPLACE FUNCTION public.get_my_activity_feed_kinds(
  p_user_id uuid,
  p_recovery_code text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_show boolean := FALSE;
  v_kinds text[] := ARRAY[]::text[];
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT
    COALESCE(show_in_activity_feed, FALSE),
    COALESCE(activity_feed_kinds, ARRAY[]::text[])
  INTO v_show, v_kinds
  FROM public.users
  WHERE id = p_user_id;

  IF NOT COALESCE(v_show, FALSE) THEN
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

REVOKE ALL ON FUNCTION public.get_my_activity_feed_kinds(uuid, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_my_activity_feed_kinds(uuid, text) TO anon, authenticated;

-- 3. Anonyme Gruppen-Statistik + persönlicher Status für Warm-up-Hinweis
CREATE OR REPLACE FUNCTION public.get_activity_feed_meta(
  p_user_id uuid,
  p_recovery_code text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_user public.users%ROWTYPE;
  v_today_berlin date;
  v_day_start_utc timestamptz;
  v_today_duels integer := 0;
  v_today_daily integer := 0;
  v_today_solo integer := 0;
  v_my_duels integer := 0;
  v_my_daily integer := 0;
  v_my_solo integer := 0;
BEGIN
  v_user := public._assert_player(p_user_id, p_recovery_code);
  v_today_berlin := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_day_start_utc := date_trunc('day', NOW() AT TIME ZONE 'Europe/Berlin') AT TIME ZONE 'Europe/Berlin';

  -- Anonyme Tageszählung (inkl. privater 0/5–3/5 Tageschallenges, ohne Bot-Duelle)
  SELECT COUNT(*)::int INTO v_today_duels
  FROM public.duels d
  LEFT JOIN public.users u1 ON u1.id = d.challenger_id
  LEFT JOIN public.users u2 ON u2.id = d.opponent_id
  WHERE d.status = 'completed'
    AND d.updated_at >= v_day_start_utc
    AND NOT COALESCE(u1.is_bot, FALSE)
    AND NOT COALESCE(u2.is_bot, FALSE);

  SELECT COUNT(*)::int INTO v_today_daily
  FROM public.daily_challenge_attempts dca
  JOIN public.users u ON u.id = dca.user_id
  WHERE dca.challenge_date = v_today_berlin
    AND NOT COALESCE(u.is_bot, FALSE);

  SELECT COUNT(*)::int INTO v_today_solo
  FROM (
    SELECT se.user_id, date_trunc('hour', se.earned_at)
    FROM public.score_events se
    JOIN public.users u ON u.id = se.user_id
    WHERE se.earned_at >= v_day_start_utc
      AND se.duel_id IS NULL
      AND se.mode IN ('single', 'mixed', 'mixed_8')
      AND NOT COALESCE(u.is_bot, FALSE)
    GROUP BY se.user_id, date_trunc('hour', se.earned_at)
  ) s;

  -- Eigene abgeschlossene Partien (für einmaligen Warm-up-Hinweis nach der 3. Partie)
  SELECT COUNT(*)::int INTO v_my_duels
  FROM public.duels d
  WHERE d.status = 'completed'
    AND (d.challenger_id = v_user.id OR d.opponent_id = v_user.id);

  SELECT COUNT(*)::int INTO v_my_daily
  FROM public.daily_challenge_attempts dca
  WHERE dca.user_id = v_user.id;

  SELECT FLOOR(COUNT(*) / 5.0)::int INTO v_my_solo
  FROM public.score_events se
  WHERE se.user_id = v_user.id
    AND se.duel_id IS NULL
    AND se.mode IN ('single', 'mixed', 'mixed_8');

  RETURN jsonb_build_object(
    'today_games_count', v_today_duels + v_today_daily + v_today_solo,
    'today_daily_solved_count', v_today_daily,
    'my_completed_games_count', v_my_duels + v_my_daily + v_my_solo,
    'my_is_public', COALESCE(v_user.show_in_activity_feed, FALSE)
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.get_activity_feed_meta(uuid, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_activity_feed_meta(uuid, text) TO anon, authenticated;

-- 4. Highlight-Feed mit allen neuen Filter-Regeln
CREATE OR REPLACE FUNCTION public.get_activity_feed(
  p_user_id uuid,
  p_recovery_code text,
  p_limit integer DEFAULT 10
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_limit integer := GREATEST(1, LEAST(20, COALESCE(p_limit, 10)));
  v_raw text;
  v_enabled_kinds text[] := ARRAY['duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'new_topic', 'milestone'];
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
      WHERE elem IN ('duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'new_topic', 'milestone');
      -- Stelle sicher, dass Meilensteine standardmäßig nicht versehentlich ausgeblendet sind
      IF NOT ('milestone' = ANY(v_enabled_kinds)) AND array_length(v_enabled_kinds, 1) > 0 THEN
        v_enabled_kinds := array_append(v_enabled_kinds, 'milestone');
      END IF;
    EXCEPTION WHEN others THEN
      v_enabled_kinds := ARRAY['duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'new_topic', 'milestone'];
    END;
  END IF;

  IF COALESCE(array_length(v_enabled_kinds, 1), 0) = 0 THEN
    RETURN '[]'::jsonb;
  END IF;

  RETURN COALESCE(
    (
      WITH feed AS (
        -- 1. Spieler-vs.-Spieler-Duelle (OHNE Bot, OHNE Punktestand, OHNE Gewinner/Verlierer)
        SELECT
          'duel:' || d.id::text AS id,
          'duel_completed' AS kind,
          d.updated_at AS created_at,
          COALESCE(u1.name, 'Spieler ausgetreten') AS actor_name,
          COALESCE(u2.name, 'Spieler ausgetreten') AS target_name,
          NULL::int AS score_a,
          NULL::int AS score_b,
          CASE
            WHEN ABS(d.challenger_score - d.opponent_score) <= 20 THEN 'close'
            ELSE 'neutral'
          END AS outcome,
          NULL::text AS detail,
          NULL::int AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM public.duels d
        LEFT JOIN public.users u1 ON u1.id = d.challenger_id
        LEFT JOIN public.users u2 ON u2.id = d.opponent_id
        WHERE 'duel_completed' = ANY(v_enabled_kinds)
          AND d.status = 'completed'
          AND d.updated_at >= NOW() - INTERVAL '14 days'
          AND NOT COALESCE(u1.is_bot, FALSE)
          AND NOT COALESCE(u2.is_bot, FALSE)
          AND (
            u1.id IS NULL
            OR (
              COALESCE(u1.show_in_activity_feed, FALSE) = TRUE
              AND 'duel_completed' = ANY(COALESCE(u1.activity_feed_kinds, ARRAY[]::text[]))
            )
          )
          AND (
            u2.id IS NULL
            OR (
              COALESCE(u2.show_in_activity_feed, FALSE) = TRUE
              AND 'duel_completed' = ANY(COALESCE(u2.activity_feed_kinds, ARRAY[]::text[]))
            )
          )

        UNION ALL

        -- 2. Tageschallenge-Highlights (NUR 4/5, 5/5 oder neue Serie!)
        SELECT
          'daily:' || dca.challenge_date::text || ':' || dca.user_id::text AS id,
          'daily_completed' AS kind,
          dca.completed_at AS created_at,
          COALESCE(u.name, 'Spieler ausgetreten') AS actor_name,
          NULL::text AS target_name,
          dca.correct_count::int AS score_a,
          5 AS score_b,
          CASE WHEN COALESCE(dca.bonus_awarded, 0) > 0 THEN 'streak' ELSE 'highlight' END AS outcome,
          NULL::text AS detail,
          dca.points_earned::int AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM public.daily_challenge_attempts dca
        JOIN public.users u ON u.id = dca.user_id
        WHERE 'daily_completed' = ANY(v_enabled_kinds)
          AND COALESCE(u.is_bot, FALSE) = FALSE
          AND COALESCE(u.show_in_activity_feed, FALSE) = TRUE
          AND 'daily_completed' = ANY(COALESCE(u.activity_feed_kinds, ARRAY[]::text[]))
          AND (dca.correct_count >= 4 OR COALESCE(dca.bonus_awarded, 0) > 0)
          AND dca.completed_at >= NOW() - INTERVAL '14 days'

        UNION ALL

        -- 3. Tagessieger / Zeitjoker-Vergabe
        SELECT
          'joker:' || dja.award_date::text || ':' || dja.user_id::text AS id,
          'joker_won' AS kind,
          dja.awarded_at AS created_at,
          COALESCE(u.name, 'Spieler ausgetreten') AS actor_name,
          NULL::text AS target_name,
          NULL::int AS score_a,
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
          AND COALESCE(u.show_in_activity_feed, FALSE) = TRUE
          AND 'joker_won' = ANY(COALESCE(u.activity_feed_kinds, ARRAY[]::text[]))
          AND dja.awarded_at >= NOW() - INTERVAL '14 days'

        UNION ALL

        -- 4. Reaktionen (NUR zwischen echten Spielern, NIE auf Bot-Spiele)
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
          AND dr.created_at >= NOW() - INTERVAL '14 days'
          AND NOT COALESCE(us.is_bot, FALSE)
          AND NOT COALESCE(u1.is_bot, FALSE)
          AND NOT COALESCE(u2.is_bot, FALSE)
          AND (
            us.id IS NULL
            OR (
              COALESCE(us.show_in_activity_feed, FALSE) = TRUE
              AND 'duel_reaction' = ANY(COALESCE(us.activity_feed_kinds, ARRAY[]::text[]))
            )
          )

        UNION ALL

        -- 5. Meilensteine (Mixed-Streak-Serien >= 5 bzw. 10+)
        SELECT
          'milestone:streak:' || se.id::text AS id,
          'milestone' AS kind,
          se.earned_at AS created_at,
          COALESCE(u.name, 'Spieler ausgetreten') AS actor_name,
          NULL::text AS target_name,
          NULL::int AS score_a,
          NULL::int AS score_b,
          'streak' AS outcome,
          NULL::text AS detail,
          CASE
            WHEN COALESCE(u.mixed_streak_best, 0) >= 10 THEN 10
            ELSE 5
          END AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM public.score_events se
        JOIN public.users u ON u.id = se.user_id
        WHERE 'milestone' = ANY(v_enabled_kinds)
          AND se.mode = 'streak_bonus'
          AND se.earned_at >= NOW() - INTERVAL '14 days'
          AND COALESCE(u.is_bot, FALSE) = FALSE
          AND COALESCE(u.show_in_activity_feed, FALSE) = TRUE

        UNION ALL

        -- 6. Neue Themen der letzten 14 Tage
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
          AND t.created_at >= NOW() - INTERVAL '14 days'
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

REVOKE ALL ON FUNCTION public.get_activity_feed(uuid, text, integer) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_activity_feed(uuid, text, integer) TO anon, authenticated;

COMMIT;

NOTIFY pgrst, 'reload schema';
