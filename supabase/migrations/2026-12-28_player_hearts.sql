-- ❤️ Herzen / Anerkennung für Spieler (inkl. optionaler Nachricht, Verlauf & Ungelesen-Status)
-- Alle spielerbezogenen RPCs sind über public._assert_player(p_user_id, p_recovery_code) geschützt.

CREATE TABLE IF NOT EXISTS public.player_hearts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  sender_id UUID REFERENCES public.users(id) ON DELETE SET NULL,
  sender_name TEXT NOT NULL,
  recipient_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  message TEXT CHECK (message IS NULL OR char_length(message) <= 200),
  duel_id UUID REFERENCES public.duels(id) ON DELETE SET NULL,
  is_read BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_player_hearts_recipient
  ON public.player_hearts (recipient_id, created_at DESC);

CREATE INDEX IF NOT EXISTS idx_player_hearts_sender_recipient_day
  ON public.player_hearts (sender_id, recipient_id, created_at DESC);

ALTER TABLE public.player_hearts ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "hearts_no_direct_access" ON public.player_hearts;
CREATE POLICY "hearts_no_direct_access"
  ON public.player_hearts
  FOR ALL
  USING (FALSE)
  WITH CHECK (FALSE);

-- 1. Herz senden (max. 1 Herz pro Tag an dieselbe Person, Zeitzone Europe/Berlin)
CREATE OR REPLACE FUNCTION public.send_heart(
  p_sender_id UUID,
  p_recipient_id UUID,
  p_message TEXT DEFAULT NULL,
  p_duel_id UUID DEFAULT NULL,
  p_recovery_code TEXT DEFAULT NULL
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_sender public.users%ROWTYPE;
  v_recipient public.users%ROWTYPE;
  v_msg TEXT := NULLIF(trim(coalesce(p_message, '')), '');
  v_day_start_utc TIMESTAMPTZ;
  v_already_sent BOOLEAN;
  v_row public.player_hearts%ROWTYPE;
BEGIN
  v_sender := public._assert_player(p_sender_id, p_recovery_code);

  IF p_sender_id = p_recipient_id THEN
    RAISE EXCEPTION 'Du kannst dir nicht selbst ein Herz schicken.';
  END IF;

  SELECT * INTO v_recipient FROM public.users WHERE id = p_recipient_id;
  IF v_recipient.id IS NULL THEN
    RAISE EXCEPTION 'Empfänger nicht gefunden.';
  END IF;

  IF v_msg IS NOT NULL AND char_length(v_msg) > 200 THEN
    RAISE EXCEPTION 'Die Nachricht darf höchstens 200 Zeichen lang sein.';
  END IF;

  v_day_start_utc := date_trunc('day', NOW() AT TIME ZONE 'Europe/Berlin') AT TIME ZONE 'Europe/Berlin';

  SELECT EXISTS(
    SELECT 1 FROM public.player_hearts
    WHERE sender_id = p_sender_id
      AND recipient_id = p_recipient_id
      AND created_at >= v_day_start_utc
  ) INTO v_already_sent;

  IF v_already_sent THEN
    RAISE EXCEPTION 'Du hast % heute bereits ein Herz geschickt. Morgen geht es wieder!', v_recipient.name;
  END IF;

  INSERT INTO public.player_hearts (sender_id, sender_name, recipient_id, message, duel_id)
  VALUES (v_sender.id, v_sender.name, v_recipient.id, v_msg, p_duel_id)
  RETURNING * INTO v_row;

  UPDATE public.users SET last_active_at = NOW() WHERE id = v_sender.id;

  RETURN to_jsonb(v_row);
END;
$$;

-- 2. Eigene erhaltene Herzen & Verlauf abrufen
CREATE OR REPLACE FUNCTION public.get_my_hearts(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS JSONB
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_total INTEGER;
  v_unread INTEGER;
  v_items JSONB;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  SELECT
    COUNT(*)::int,
    COUNT(*) FILTER (WHERE NOT is_read)::int
  INTO v_total, v_unread
  FROM public.player_hearts
  WHERE recipient_id = p_user_id;

  SELECT coalesce(
    jsonb_agg(
      jsonb_build_object(
        'id', h.id,
        'sender_id', h.sender_id,
        'sender_name', h.sender_name,
        'recipient_id', h.recipient_id,
        'message', h.message,
        'duel_id', h.duel_id,
        'is_read', h.is_read,
        'created_at', h.created_at
      )
      ORDER BY h.created_at DESC
    ),
    '[]'::jsonb
  )
  INTO v_items
  FROM (
    SELECT * FROM public.player_hearts
    WHERE recipient_id = p_user_id
    ORDER BY created_at DESC
    LIMIT 50
  ) h;

  RETURN jsonb_build_object(
    'total_received', v_total,
    'unread_count', v_unread,
    'items', v_items
  );
END;
$$;

-- 3. Alle erhaltenen Herzen als gelesen markieren
CREATE OR REPLACE FUNCTION public.mark_hearts_read(
  p_user_id UUID,
  p_recovery_code TEXT
)
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_updated INTEGER := 0;
BEGIN
  PERFORM public._assert_player(p_user_id, p_recovery_code);

  UPDATE public.player_hearts
  SET is_read = TRUE
  WHERE recipient_id = p_user_id
    AND NOT is_read;

  GET DIAGNOSTICS v_updated = ROW_COUNT;
  RETURN v_updated;
END;
$$;

-- 4. get_leaderboard erweitern: liefert hearts_count pro Spieler dezent mit
DROP FUNCTION IF EXISTS public.get_leaderboard(TEXT, BOOLEAN);

CREATE OR REPLACE FUNCTION public.get_leaderboard(
  p_period TEXT,
  p_all_seasons BOOLEAN DEFAULT FALSE
)
RETURNS TABLE (
  rank BIGINT,
  user_id UUID,
  player_name TEXT,
  total_points BIGINT,
  answered_count BIGINT,
  correct_count BIGINT,
  accuracy NUMERIC,
  hearts_count BIGINT
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_now_local TIMESTAMP;
  v_start_utc TIMESTAMPTZ := NULL;
  v_season_raw TEXT;
  v_season_start TIMESTAMPTZ := NULL;
BEGIN
  v_now_local := NOW() AT TIME ZONE 'Europe/Berlin';

  CASE lower(coalesce(p_period, 'all_time'))
    WHEN 'daily' THEN
      v_start_utc := date_trunc('day', v_now_local) AT TIME ZONE 'Europe/Berlin';
    WHEN 'weekly' THEN
      v_start_utc := date_trunc('week', v_now_local) AT TIME ZONE 'Europe/Berlin';
    WHEN 'monthly' THEN
      v_start_utc := date_trunc('month', v_now_local) AT TIME ZONE 'Europe/Berlin';
    WHEN 'yearly' THEN
      v_start_utc := date_trunc('year', v_now_local) AT TIME ZONE 'Europe/Berlin';
    ELSE
      v_start_utc := NULL;
  END CASE;

  IF NOT coalesce(p_all_seasons, FALSE) THEN
    SELECT NULLIF(trim(value), '') INTO v_season_raw
    FROM public.app_settings
    WHERE key = 'season_started_at';

    IF v_season_raw IS NOT NULL THEN
      v_season_start := v_season_raw::timestamptz;
      IF v_start_utc IS NULL OR v_season_start > v_start_utc THEN
        v_start_utc := v_season_start;
      END IF;
    END IF;
  END IF;

  RETURN QUERY
  WITH score_agg AS (
    SELECT
      se.user_id,
      COALESCE(SUM(se.points), 0)::BIGINT AS total_points,
      COUNT(*) FILTER (WHERE se.mode IN ('single', 'mixed', 'mixed_8'))::BIGINT AS played_questions
    FROM public.score_events se
    WHERE v_start_utc IS NULL OR se.earned_at >= v_start_utc
    GROUP BY se.user_id
  ),
  history_agg AS (
    SELECT
      h.user_id,
      COUNT(*)::BIGINT AS answered_count,
      COUNT(*) FILTER (WHERE h.is_correct)::BIGINT AS correct_count
    FROM public.user_question_history h
    WHERE v_start_utc IS NULL OR h.answered_at >= v_start_utc
    GROUP BY h.user_id
  ),
  hearts_agg AS (
    SELECT
      ph.recipient_id AS user_id,
      COUNT(*)::BIGINT AS hearts_count
    FROM public.player_hearts ph
    GROUP BY ph.recipient_id
  ),
  combined AS (
    SELECT
      u.id AS user_id,
      u.name AS player_name,
      COALESCE(sa.total_points, 0)::BIGINT AS total_points,
      COALESCE(GREATEST(ha.answered_count, sa.played_questions), 0)::BIGINT AS answered_count,
      COALESCE(ha.correct_count, 0)::BIGINT AS correct_count,
      COALESCE(ht.hearts_count, 0)::BIGINT AS hearts_count
    FROM public.users u
    LEFT JOIN score_agg sa ON sa.user_id = u.id
    LEFT JOIN history_agg ha ON ha.user_id = u.id
    LEFT JOIN hearts_agg ht ON ht.user_id = u.id
    WHERE COALESCE(sa.total_points, 0) > 0 OR COALESCE(ha.answered_count, 0) > 0
  )
  SELECT
    ROW_NUMBER() OVER (ORDER BY c.total_points DESC, c.correct_count DESC, lower(c.player_name) ASC) AS rank,
    c.user_id,
    c.player_name,
    c.total_points,
    c.answered_count,
    c.correct_count,
    CASE
      WHEN c.answered_count > 0 THEN ROUND((c.correct_count::NUMERIC / c.answered_count::NUMERIC) * 100, 1)
      ELSE 0.0
    END AS accuracy,
    c.hearts_count
  FROM combined c
  ORDER BY rank ASC;
END;
$$;

GRANT EXECUTE ON FUNCTION public.send_heart(UUID, UUID, TEXT, UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_my_hearts(UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.mark_hearts_read(UUID, TEXT) TO anon, authenticated;
GRANT EXECUTE ON FUNCTION public.get_leaderboard(TEXT, BOOLEAN) TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
