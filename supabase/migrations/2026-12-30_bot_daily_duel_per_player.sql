-- Korrektur Tageslimit für Qu·Ci:
-- Das automatische Tageslimit (max. 1 Herausforderung pro Kalendertag) gilt PRO SPIELER,
-- nicht insgesamt. Daher wird bot_daily_duel_log auf den zusammengesetzten Primärschlüssel
-- (duel_date, target_user_id) umgestellt.

BEGIN;

-- 1. Spalte target_user_id hinzufügen und ggf. aus bestehenden Duellen befüllen
ALTER TABLE public.bot_daily_duel_log
  ADD COLUMN IF NOT EXISTS target_user_id UUID REFERENCES public.users(id) ON DELETE CASCADE;

UPDATE public.bot_daily_duel_log bdl
SET target_user_id = d.opponent_id
FROM public.duels d
WHERE bdl.target_user_id IS NULL
  AND bdl.duel_id = d.id;

-- Verwaiste Einträge ohne Zielspieler entfernen, bevor NOT NULL + zusammengesetzter PK gesetzt werden
DELETE FROM public.bot_daily_duel_log
WHERE target_user_id IS NULL;

ALTER TABLE public.bot_daily_duel_log
  ALTER COLUMN target_user_id SET NOT NULL;

ALTER TABLE public.bot_daily_duel_log
  DROP CONSTRAINT IF EXISTS bot_daily_duel_log_pkey;

ALTER TABLE public.bot_daily_duel_log
  ADD PRIMARY KEY (duel_date, target_user_id);

-- 2. _quci_maybe_create_duel: Tageslimit pro Spieler (duel_date, target_user_id) prüfen & atomar reservieren
CREATE OR REPLACE FUNCTION public._quci_maybe_create_duel()
RETURNS BOOLEAN
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public', 'extensions'
AS $function$
DECLARE
  v_bot_id UUID;
  v_today DATE := (NOW() AT TIME ZONE 'Europe/Berlin')::date;
  v_target_id UUID;
  v_roll FLOAT;
  v_duel_mode TEXT;
  v_rounds INTEGER;
  v_qpr INTEGER;
  v_new_duel_id UUID;
  v_claimed_user UUID;
BEGIN
  -- Pausiert? Dann keine neuen automatischen Duelle starten!
  v_bot_id := public._quci_get_bot_id(TRUE);
  IF v_bot_id IS NULL THEN
    RETURN FALSE;
  END IF;

  -- Serialisiere gleichzeitige Aufrufe
  PERFORM pg_advisory_xact_lock(hashtext('quizcircle_quci_daily_duel'));

  -- Rückwirkende Synchronisation für heute bereits vorhandene Qu·Ci-Duelle (pro Zielspieler)
  INSERT INTO public.bot_daily_duel_log (duel_date, target_user_id, duel_id, created_at)
  SELECT DISTINCT ON (d.opponent_id)
    v_today,
    d.opponent_id,
    d.id,
    d.created_at
  FROM public.duels d
  WHERE d.challenger_id = v_bot_id
    AND (d.created_at AT TIME ZONE 'Europe/Berlin')::date = v_today
  ORDER BY d.opponent_id, d.created_at ASC
  ON CONFLICT (duel_date, target_user_id) DO NOTHING;

  -- Aktiven Spieler wählen, der heute noch kein automatisches Qu·Ci-Duell erhalten hat
  -- und aktuell kein offenes Duell mit Qu·Ci hat
  SELECT u.id INTO v_target_id
  FROM public.users u
  WHERE NOT COALESCE(u.is_bot, FALSE)
    AND u.last_active_at >= (NOW() - INTERVAL '14 days')
    AND NOT EXISTS (
      SELECT 1
      FROM public.bot_daily_duel_log bdl
      WHERE bdl.duel_date = v_today
        AND bdl.target_user_id = u.id
    )
    AND NOT EXISTS (
      SELECT 1
      FROM public.duels d
      WHERE d.challenger_id = v_bot_id
        AND d.opponent_id = u.id
        AND (d.created_at AT TIME ZONE 'Europe/Berlin')::date = v_today
    )
    AND NOT EXISTS (
      SELECT 1
      FROM public.duels d
      WHERE d.status IN ('pending', 'active')
        AND (
          (d.challenger_id = v_bot_id AND d.opponent_id = u.id)
          OR (d.opponent_id = v_bot_id AND d.challenger_id = u.id)
        )
    )
  ORDER BY random()
  LIMIT 1;

  IF v_target_id IS NULL THEN
    RETURN FALSE;
  END IF;

  -- Tagesslot pro Spieler atomar reservieren (PK (duel_date, target_user_id) verhindert > 1 Duell/Tag/Spieler)
  INSERT INTO public.bot_daily_duel_log (duel_date, target_user_id, duel_id)
  VALUES (v_today, v_target_id, NULL)
  ON CONFLICT (duel_date, target_user_id) DO NOTHING
  RETURNING target_user_id INTO v_claimed_user;

  IF v_claimed_user IS NULL THEN
    RETURN FALSE;
  END IF;

  v_roll := random();
  IF v_roll < 0.40 THEN
    v_duel_mode := 'blitz';
    v_rounds := 1;
    v_qpr := 8;
  ELSIF v_roll < 0.80 THEN
    v_duel_mode := 'random';
    v_rounds := 3;
    v_qpr := 5;
  ELSE
    v_duel_mode := 'custom';
    v_rounds := 3;
    v_qpr := 5;
  END IF;

  INSERT INTO public.duels (
    challenger_id, opponent_id, status, duel_mode, difficulty,
    total_rounds, questions_per_round, current_round, current_turn_user_id,
    challenger_score, opponent_score, rounds_json, last_activity_at
  )
  VALUES (
    v_bot_id, v_target_id, 'pending', v_duel_mode, NULL,
    v_rounds, v_qpr, 1, v_bot_id,
    0, 0, '[]'::jsonb, NOW()
  )
  RETURNING id INTO v_new_duel_id;

  UPDATE public.bot_daily_duel_log
  SET duel_id = v_new_duel_id
  WHERE duel_date = v_today
    AND target_user_id = v_target_id;

  RETURN TRUE;
END;
$function$;

REVOKE ALL ON FUNCTION public._quci_maybe_create_duel() FROM PUBLIC, anon, authenticated;

COMMIT;
