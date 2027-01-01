-- =============================================================================
-- MIGRATION: Admin-Konfiguration für „Highlights in der Runde“ inkl.
-- 'milestone' und 'topic_expanded' (aufgestockte Kategorien)
-- =============================================================================

BEGIN;

-- 1. Bestehende Admin-Einstellung um 'milestone' und 'topic_expanded' ergänzen (falls noch nicht enthalten)
DO $$
DECLARE
  v_raw text;
  v_arr text[];
BEGIN
  SELECT value INTO v_raw
  FROM public.app_settings
  WHERE key = 'activity_feed_enabled_kinds';

  IF v_raw IS NOT NULL AND trim(v_raw) <> '' THEN
    SELECT COALESCE(array_agg(DISTINCT elem), ARRAY[]::text[])
    INTO v_arr
    FROM jsonb_array_elements_text(v_raw::jsonb) AS elem
    WHERE elem IN ('duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'milestone', 'new_topic', 'topic_expanded');

    IF NOT ('milestone' = ANY(v_arr)) THEN
      v_arr := array_append(v_arr, 'milestone');
    END IF;
    IF NOT ('topic_expanded' = ANY(v_arr)) THEN
      v_arr := array_append(v_arr, 'topic_expanded');
    END IF;

    UPDATE public.app_settings
    SET value = to_jsonb(v_arr)::text,
        updated_at = NOW()
    WHERE key = 'activity_feed_enabled_kinds';
  ELSE
    INSERT INTO public.app_settings (key, value, updated_at)
    VALUES (
      'activity_feed_enabled_kinds',
      '["duel_completed","daily_completed","joker_won","duel_reaction","milestone","new_topic","topic_expanded"]',
      NOW()
    )
    ON CONFLICT (key) DO UPDATE
      SET value = EXCLUDED.value,
          updated_at = NOW();
  END IF;
END $$;

-- 2. admin_get_activity_feed_config aktualisieren (Parametername & JSONB-Array-Rückgabe beibehalten)
CREATE OR REPLACE FUNCTION public.admin_get_activity_feed_config(
  p_admin_password text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_raw text;
  v_arr jsonb;
  v_all jsonb := '["duel_completed","daily_completed","joker_won","duel_reaction","milestone","new_topic","topic_expanded"]'::jsonb;
BEGIN
  PERFORM public._assert_admin(p_admin_password);

  SELECT value INTO v_raw
  FROM public.app_settings
  WHERE key = 'activity_feed_enabled_kinds';

  IF v_raw IS NULL OR trim(v_raw) = '' THEN
    RETURN v_all;
  END IF;

  BEGIN
    v_arr := v_raw::jsonb;
  EXCEPTION WHEN others THEN
    RETURN v_all;
  END;

  IF jsonb_typeof(v_arr) <> 'array' THEN
    RETURN v_all;
  END IF;

  RETURN COALESCE(
    (
      SELECT jsonb_agg(DISTINCT elem)
      FROM jsonb_array_elements_text(v_arr) AS elem
      WHERE elem IN ('duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'milestone', 'new_topic', 'topic_expanded')
    ),
    '[]'::jsonb
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_get_activity_feed_config(text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_get_activity_feed_config(text) TO anon, authenticated;

-- 3. admin_set_activity_feed_config aktualisieren (Parametername & JSONB-Array-Rückgabe beibehalten)
CREATE OR REPLACE FUNCTION public.admin_set_activity_feed_config(
  p_admin_password text,
  p_enabled_kinds text[]
)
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
  WHERE k IN ('duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'milestone', 'new_topic', 'topic_expanded');

  INSERT INTO public.app_settings (key, value, updated_at)
  VALUES ('activity_feed_enabled_kinds', v_clean::text, NOW())
  ON CONFLICT (key) DO UPDATE
    SET value = EXCLUDED.value,
        updated_at = NOW();

  RETURN v_clean;
END;
$function$;

REVOKE ALL ON FUNCTION public.admin_set_activity_feed_config(text, text[]) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_set_activity_feed_config(text, text[]) TO anon, authenticated;

-- 4. get_activity_feed um 'topic_expanded' erweitern & Admin-Schalter strikt respektieren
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
  v_all text[] := ARRAY['duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'milestone', 'new_topic', 'topic_expanded'];
  v_enabled_kinds text[] := v_all;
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
      WHERE elem = ANY(v_all);
    EXCEPTION WHEN others THEN
      v_enabled_kinds := v_all;
    END;
  END IF;

  IF COALESCE(array_length(v_enabled_kinds, 1), 0) = 0 THEN
    RETURN '[]'::jsonb;
  END IF;

  RETURN COALESCE(
    (
      WITH feed AS (
        -- 1. PvP-Duelle (neutral, ohne Bot, ohne Punktestand)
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

        -- 2. Tageschallenge-Highlights (nur 4/5, 5/5 oder neue Serie)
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

        -- 3. Tagessieger & Zeitjoker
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

        -- 4. Reaktionen zwischen echten Spielern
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

        -- 5. Meilensteine & Serien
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

        UNION ALL

        -- 7. Aufgestockte Kategorien (neue Fragen > 1 Std. nach Erstellung der Kategorie)
        SELECT
          'topic_expanded:' || t.id::text || ':' || to_char((q.created_at AT TIME ZONE 'Europe/Berlin')::date, 'YYYY-MM-DD') AS id,
          'topic_expanded' AS kind,
          MAX(q.created_at) AS created_at,
          t.name AS actor_name,
          NULL::text AS target_name,
          COUNT(*)::int AS score_a,
          (SELECT COUNT(*)::int FROM public.questions q2 WHERE q2.topic_id = t.id) AS score_b,
          CASE WHEN COALESCE(t.is_special, FALSE) THEN 'special' ELSE 'standard' END AS outcome,
          NULL::text AS detail,
          NULL::int AS value_int,
          NULL::text AS winner_name,
          NULL::text AS loser_name
        FROM public.topics t
        JOIN public.questions q ON q.topic_id = t.id
        WHERE 'topic_expanded' = ANY(v_enabled_kinds)
          AND t.is_active = TRUE
          AND q.created_at >= NOW() - INTERVAL '14 days'
          AND q.created_at > t.created_at + INTERVAL '1 hour'
        GROUP BY t.id, t.name, t.is_special, (q.created_at AT TIME ZONE 'Europe/Berlin')::date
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
