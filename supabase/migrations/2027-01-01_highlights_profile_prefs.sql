-- =============================================================================
-- MIGRATION: 'milestone' in Spielerprofil-Highlights-Einstellungen unterstützen
-- =============================================================================

BEGIN;

-- Bestehende öffentliche Accounts erhalten auch 'milestone' einmalig, damit ihre Serien weiterhin erscheinen
UPDATE public.users
SET activity_feed_kinds = array_append(activity_feed_kinds, 'milestone')
WHERE COALESCE(show_in_activity_feed, FALSE) = TRUE
  AND activity_feed_kinds IS NOT NULL
  AND array_length(activity_feed_kinds, 1) > 0
  AND NOT ('milestone' = ANY(activity_feed_kinds));

CREATE OR REPLACE FUNCTION public.update_activity_feed_visibility(
  p_user_id uuid,
  p_recovery_code text,
  p_show boolean
)
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_next boolean := COALESCE(p_show, FALSE);
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  UPDATE public.users
  SET show_in_activity_feed = v_next,
      activity_feed_kinds = CASE
        WHEN v_next THEN ARRAY['duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'milestone']::text[]
        ELSE ARRAY[]::text[]
      END
  WHERE id = p_user_id;

  RETURN v_next;
END;
$function$;

REVOKE ALL ON FUNCTION public.update_activity_feed_visibility(uuid, text, boolean) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.update_activity_feed_visibility(uuid, text, boolean) TO anon, authenticated;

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
      WHERE k IN ('duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'milestone')
    ),
    '[]'::jsonb
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.get_my_activity_feed_kinds(uuid, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_my_activity_feed_kinds(uuid, text) TO anon, authenticated;

CREATE OR REPLACE FUNCTION public.update_activity_feed_kinds(
  p_user_id uuid,
  p_recovery_code text,
  p_kinds text[]
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_clean_arr text[];
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT COALESCE(array_agg(DISTINCT k ORDER BY k), ARRAY[]::text[])
  INTO v_clean_arr
  FROM unnest(COALESCE(p_kinds, ARRAY[]::text[])) AS k
  WHERE k IN ('duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'milestone');

  UPDATE public.users
  SET activity_feed_kinds = v_clean_arr,
      show_in_activity_feed = (COALESCE(array_length(v_clean_arr, 1), 0) > 0)
  WHERE id = p_user_id;

  RETURN COALESCE(to_jsonb(v_clean_arr), '[]'::jsonb);
END;
$function$;

REVOKE ALL ON FUNCTION public.update_activity_feed_kinds(uuid, text, text[]) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.update_activity_feed_kinds(uuid, text, text[]) TO anon, authenticated;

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
          AND 'milestone' = ANY(COALESCE(u.activity_feed_kinds, ARRAY[]::text[]))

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
