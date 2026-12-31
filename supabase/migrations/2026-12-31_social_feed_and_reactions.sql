-- Soziale Features:
-- 1) Preset-Reaktionen & Kurz-Sticheleien nach Duellen (public.duel_reactions)
-- 2) Mini-Aktivitätsfeed für die Startseite (public.get_activity_feed)

BEGIN;

CREATE TABLE IF NOT EXISTS public.duel_reactions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  duel_id uuid NOT NULL REFERENCES public.duels(id) ON DELETE CASCADE,
  sender_id uuid NULL REFERENCES public.users(id) ON DELETE SET NULL,
  reaction_key text NOT NULL CHECK (reaction_key IN ('gg', 'close', 'rematch', 'fairplay', 'uff', 'wow')),
  created_at timestamptz NOT NULL DEFAULT NOW()
);

CREATE UNIQUE INDEX IF NOT EXISTS duel_reactions_duel_sender_idx
  ON public.duel_reactions (duel_id, sender_id)
  WHERE sender_id IS NOT NULL;

CREATE INDEX IF NOT EXISTS duel_reactions_created_at_idx
  ON public.duel_reactions (created_at DESC);

ALTER TABLE public.duel_reactions ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE public.duel_reactions FROM PUBLIC, anon, authenticated;

-- Reaktion setzen, wechseln oder entfernen (nur für Teilnehmer eines abgeschlossenen/abgebrochenen Duells)
CREATE OR REPLACE FUNCTION public.set_duel_reaction(
  p_user_id uuid,
  p_duel_id uuid,
  p_reaction_key text,
  p_recovery_code text
)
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

REVOKE ALL ON FUNCTION public.set_duel_reaction(uuid, uuid, text, text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.set_duel_reaction(uuid, uuid, text, text) TO anon, authenticated;

-- Reaktionen für die eigenen Duelle laden
CREATE OR REPLACE FUNCTION public.get_duel_reactions_for_user(
  p_user_id uuid,
  p_recovery_code text,
  p_duel_ids uuid[]
)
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

REVOKE ALL ON FUNCTION public.get_duel_reactions_for_user(uuid, text, uuid[]) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_duel_reactions_for_user(uuid, text, uuid[]) TO anon, authenticated;

-- Mini-Aktivitätsfeed für die Startseite (nur automatische Ereignisse & Preset-Reaktionen, kein Freitext)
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
        -- 1. Abgeschlossene Duelle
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
