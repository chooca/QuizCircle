-- Qu·Ci Duell-Zeitplan aktualisieren:
-- Statt nur 1x täglich genau 1 Spieler herauszufordern, läuft _quci_maybe_create_duel()
-- jetzt über den Tag verteilt (alle 2 Std. zwischen 08:00 und 20:00 UTC = 09:00–21:00 MEZ).
-- Bei jedem Lauf wird ein anderer aktiver Spieler herausgefordert (ohne offenes Qu·Ci-Duell).
-- Das Limit von max. 1 automatischen Herausforderung pro Spieler und Tag bleibt hart über
-- bot_daily_duel_log PRIMARY KEY (duel_date, target_user_id) abgesichert.

BEGIN;

-- Bestehenden kombinierten Tagesjob aufteilen in Herzen (1x täglich) + Duelle (über den Tag verteilt)
SELECT cron.unschedule(jobname)
FROM cron.job
WHERE jobname IN ('quci_daily_activity', 'quci_duel_invites', 'quci_daily_heart');

-- Herzen: weiterhin 1x täglich um 15:00 UTC (16:00 MEZ), max. 1 Herz pro Woche pro Spieler
SELECT cron.schedule(
  'quci_daily_heart',
  '0 15 * * *',
  $$SELECT public._quci_maybe_send_heart();$$
);

-- Duell-Einladungen: alle 2 Stunden zwischen 08:00 und 20:00 UTC (09:00–21:00 MEZ),
-- fordert jeweils einen anderen aktiven Spieler heraus (max. 1x pro Tag pro Spieler via PK)
SELECT cron.schedule(
  'quci_duel_invites',
  '0 8,10,12,14,16,18,20 * * *',
  $$SELECT public._quci_maybe_create_duel();$$
);

COMMIT;
