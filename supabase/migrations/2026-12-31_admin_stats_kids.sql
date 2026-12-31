-- Ergänzt admin_get_stats um top_kids_players (Top 3 Spieler in den Kinderthemen, ohne Bot)

BEGIN;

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

REVOKE ALL ON FUNCTION public.admin_get_stats(text) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.admin_get_stats(text) TO anon, authenticated;

COMMIT;
