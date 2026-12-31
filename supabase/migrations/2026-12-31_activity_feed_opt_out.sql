-- Datenschutz-/Privatsphäre-Einstellung: Spieler können im Profil steuern,
-- ob ihre Aktivitäten im Mini-Aktivitätsfeed („Gerade in der Runde“) erscheinen.

BEGIN;

ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS show_in_activity_feed boolean NOT NULL DEFAULT TRUE;

CREATE OR REPLACE FUNCTION public.get_my_activity_feed_visibility(
  p_user_id uuid,
  p_recovery_code text
)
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

REVOKE ALL ON FUNCTION public.get_my_activity_feed_visibility(uuid, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_my_activity_feed_visibility(uuid, text) TO anon, authenticated;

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
  v_next boolean := COALESCE(p_show, TRUE);
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  UPDATE public.users
  SET show_in_activity_feed = v_next
  WHERE id = p_user_id;

  RETURN v_next;
END;
$function$;

REVOKE ALL ON FUNCTION public.update_activity_feed_visibility(uuid, text, boolean) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.update_activity_feed_visibility(uuid, text, boolean) TO anon, authenticated;

-- Aktivitätsfeed aktualisieren: Spieler mit show_in_activity_feed = FALSE ausblenden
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
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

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
        WHERE d.status = 'completed'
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
        WHERE COALESCE(u.is_bot, FALSE) = FALSE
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
        WHERE COALESCE(u.is_bot, FALSE) = FALSE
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
        WHERE dr.created_at >= NOW() - INTERVAL '7 days'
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
        WHERE t.is_active = TRUE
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
