-- Admin-Steuerung für den Mini-Aktivitätsfeed („Gerade in der Runde“):
-- Der Admin kann per app_settings festlegen, welche Aktivitätsarten im Feed erscheinen.

BEGIN;

INSERT INTO public.app_settings (key, value, updated_at)
VALUES (
  'activity_feed_enabled_kinds',
  '["duel_completed","daily_completed","joker_won","duel_reaction","new_topic"]',
  NOW()
)
ON CONFLICT (key) DO NOTHING;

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

REVOKE ALL ON FUNCTION public.admin_get_activity_feed_config(text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_get_activity_feed_config(text) TO anon, authenticated;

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
  WHERE k IN ('duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'new_topic');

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
  v_enabled_kinds text[] := ARRAY['duel_completed', 'daily_completed', 'joker_won', 'duel_reaction', 'new_topic'];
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
        -- 1. Abgeschlossene Duelle (nur wenn beide Teilnehmer sichtbar sind)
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
          AND (u1.id IS NULL OR COALESCE(u1.show_in_activity_feed, TRUE) = TRUE)
          AND (u2.id IS NULL OR COALESCE(u2.show_in_activity_feed, TRUE) = TRUE)

        UNION ALL

        -- 2. Abgeschlossene Tageschallenges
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
          AND dca.completed_at >= NOW() - INTERVAL '7 days'

        UNION ALL

        -- 3. Tagessieger / Zeitjoker-Vergabe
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
          AND dja.awarded_at >= NOW() - INTERVAL '7 days'

        UNION ALL

        -- 4. Duell-Reaktionen (Preset-Chips)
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
          AND (us.id IS NULL OR COALESCE(us.show_in_activity_feed, TRUE) = TRUE)

        UNION ALL

        -- 5. Neue Themen der letzten 7 Tage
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

REVOKE ALL ON FUNCTION public.get_activity_feed(uuid, text, integer) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_activity_feed(uuid, text, integer) TO anon, authenticated;

COMMIT;
