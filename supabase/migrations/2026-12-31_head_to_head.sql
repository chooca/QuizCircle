-- Kopf-an-Kopf-Direktbilanz zwischen zwei Spielern (Rangliste & Duell-Übersicht)

BEGIN;

CREATE OR REPLACE FUNCTION public.get_head_to_head(
  p_user_id uuid,
  p_opponent_id uuid,
  p_recovery_code text
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_opp_name text;
  v_opp_is_bot boolean := FALSE;
  v_my_wins integer := 0;
  v_opp_wins integer := 0;
  v_draws integer := 0;
  v_total integer := 0;
  v_my_points integer := 0;
  v_opp_points integer := 0;
  v_active_count integer := 0;
  v_closest jsonb := NULL;
  v_fav_topic jsonb := NULL;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  IF p_opponent_id IS NULL OR p_opponent_id = p_user_id THEN
    RAISE EXCEPTION 'Ungültiger Gegner.';
  END IF;

  SELECT name, COALESCE(is_bot, FALSE)
  INTO v_opp_name, v_opp_is_bot
  FROM public.users
  WHERE id = p_opponent_id;

  IF v_opp_name IS NULL THEN
    RAISE EXCEPTION 'Spieler nicht gefunden.';
  END IF;

  -- Laufende / offene Duelle zählen
  SELECT COUNT(*)::int INTO v_active_count
  FROM public.duels d
  WHERE d.status IN ('pending', 'active')
    AND (
      (d.challenger_id = p_user_id AND d.opponent_id = p_opponent_id)
      OR (d.challenger_id = p_opponent_id AND d.opponent_id = p_user_id)
    );

  -- Gesamtbilanz über alle abgeschlossenen Duelle
  WITH matches AS (
    SELECT
      d.id,
      d.duel_mode,
      d.updated_at,
      CASE WHEN d.challenger_id = p_user_id THEN d.challenger_score ELSE d.opponent_score END AS my_score,
      CASE WHEN d.challenger_id = p_user_id THEN d.opponent_score ELSE d.challenger_score END AS opp_score,
      d.rounds_json
    FROM public.duels d
    WHERE d.status = 'completed'
      AND (
        (d.challenger_id = p_user_id AND d.opponent_id = p_opponent_id)
        OR (d.challenger_id = p_opponent_id AND d.opponent_id = p_user_id)
      )
  )
  SELECT
    COUNT(*)::int,
    COUNT(*) FILTER (WHERE my_score > opp_score)::int,
    COUNT(*) FILTER (WHERE opp_score > my_score)::int,
    COUNT(*) FILTER (WHERE my_score = opp_score)::int,
    COALESCE(SUM(my_score), 0)::int,
    COALESCE(SUM(opp_score), 0)::int
  INTO v_total, v_my_wins, v_opp_wins, v_draws, v_my_points, v_opp_points
  FROM matches;

  -- Knappstes Ergebnis
  SELECT jsonb_build_object(
    'my_score', m.my_score,
    'opp_score', m.opp_score,
    'diff', ABS(m.my_score - m.opp_score),
    'played_at', m.updated_at,
    'duel_mode', m.duel_mode
  )
  INTO v_closest
  FROM (
    SELECT
      d.duel_mode,
      d.updated_at,
      CASE WHEN d.challenger_id = p_user_id THEN d.challenger_score ELSE d.opponent_score END AS my_score,
      CASE WHEN d.challenger_id = p_user_id THEN d.opponent_score ELSE d.challenger_score END AS opp_score
    FROM public.duels d
    WHERE d.status = 'completed'
      AND (
        (d.challenger_id = p_user_id AND d.opponent_id = p_opponent_id)
        OR (d.challenger_id = p_opponent_id AND d.opponent_id = p_user_id)
      )
  ) m
  ORDER BY ABS(m.my_score - m.opp_score) ASC, m.updated_at DESC
  LIMIT 1;

  -- Gemeinsames Lieblingsthema (häufigste Runde in abgeschlossenen Duellen)
  SELECT jsonb_build_object(
    'name', tc.topic_name,
    'count', tc.cnt
  )
  INTO v_fav_topic
  FROM (
    SELECT
      trim(r ->> 'topic_name') AS topic_name,
      COUNT(*)::int AS cnt
    FROM public.duels d
    CROSS JOIN LATERAL jsonb_array_elements(COALESCE(d.rounds_json, '[]'::jsonb)) AS r
    WHERE d.status = 'completed'
      AND (
        (d.challenger_id = p_user_id AND d.opponent_id = p_opponent_id)
        OR (d.challenger_id = p_opponent_id AND d.opponent_id = p_user_id)
      )
      AND trim(COALESCE(r ->> 'topic_name', '')) <> ''
      AND lower(trim(COALESCE(r ->> 'topic_name', ''))) NOT IN ('gemischte fragen (standard)', 'rundreise (standard)', 'zufall')
    GROUP BY trim(r ->> 'topic_name')
    ORDER BY COUNT(*) DESC, MAX(d.updated_at) DESC
    LIMIT 1
  ) tc;

  -- Fallback: auch gemischte/Rundreise-Runden zählen, falls sonst nichts vorhanden ist
  IF v_fav_topic IS NULL AND v_total > 0 THEN
    SELECT jsonb_build_object(
      'name', tc.topic_name,
      'count', tc.cnt
    )
    INTO v_fav_topic
    FROM (
      SELECT
        trim(r ->> 'topic_name') AS topic_name,
        COUNT(*)::int AS cnt
      FROM public.duels d
      CROSS JOIN LATERAL jsonb_array_elements(COALESCE(d.rounds_json, '[]'::jsonb)) AS r
      WHERE d.status = 'completed'
        AND (
          (d.challenger_id = p_user_id AND d.opponent_id = p_opponent_id)
          OR (d.challenger_id = p_opponent_id AND d.opponent_id = p_user_id)
        )
        AND trim(COALESCE(r ->> 'topic_name', '')) <> ''
      GROUP BY trim(r ->> 'topic_name')
      ORDER BY COUNT(*) DESC, MAX(d.updated_at) DESC
      LIMIT 1
    ) tc;
  END IF;

  RETURN jsonb_build_object(
    'opponent_id', p_opponent_id,
    'opponent_name', v_opp_name,
    'opponent_is_bot', v_opp_is_bot,
    'total_duels', v_total,
    'my_wins', v_my_wins,
    'opp_wins', v_opp_wins,
    'draws', v_draws,
    'my_total_points', v_my_points,
    'opp_total_points', v_opp_points,
    'active_duels_count', v_active_count,
    'closest_match', v_closest,
    'favorite_topic', v_fav_topic
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.get_head_to_head(uuid, uuid, text) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_head_to_head(uuid, uuid, text) TO anon, authenticated;

COMMIT;
