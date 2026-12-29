-- Eigene Duell-Statistik (Gespielt / Gewonnen / Unentschieden / Verloren / Siegquote)
-- Direkt aus public.duels berechnet, abgesichert durch _assert_player.

BEGIN;

CREATE OR REPLACE FUNCTION public.get_my_duel_stats(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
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
$$;

REVOKE ALL ON FUNCTION public.get_my_duel_stats(UUID, TEXT) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.get_my_duel_stats(UUID, TEXT) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';

COMMIT;
