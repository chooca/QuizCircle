import React, { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { ArrowRight, Bot, X } from 'lucide-react';
import { BotBadge } from './BotBadge';
import type { DailyChallengeStatus } from '../types';

interface QuciDailyReminderProps {
  playerId: string;
  dailyStatus: DailyChallengeStatus | null;
}

function getBerlinDateAndHour(date = new Date()): { dateKey: string; hour: number } {
  const parts = new Intl.DateTimeFormat('en-CA', {
    timeZone: 'Europe/Berlin',
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
    hour: '2-digit',
    hourCycle: 'h23',
  }).formatToParts(date);
  const year = parts.find((p) => p.type === 'year')?.value ?? '';
  const month = parts.find((p) => p.type === 'month')?.value ?? '';
  const day = parts.find((p) => p.type === 'day')?.value ?? '';
  const hour = Number(parts.find((p) => p.type === 'hour')?.value ?? '0');
  return { dateKey: `${year}-${month}-${day}`, hour };
}

export const QuciDailyReminder: React.FC<QuciDailyReminderProps> = ({
  playerId,
  dailyStatus,
}) => {
  const { dateKey, hour } = getBerlinDateAndHour();
  const storageKey = `qc_quci_daily_reminder_${playerId}_${dateKey}`;
  const [dismissed, setDismissed] = useState(true);

  useEffect(() => {
    try {
      setDismissed(window.localStorage.getItem(storageKey) === '1');
    } catch {
      setDismissed(false);
    }
  }, [storageKey]);

  const shouldShow =
    Boolean(dailyStatus) &&
    !dailyStatus?.completed_today &&
    hour >= 17 &&
    !dismissed;

  if (!shouldShow || !dailyStatus) {
    return null;
  }

  const streak = dailyStatus.current_streak ?? 0;
  const message =
    streak === 2
      ? 'Dein 3-Tage-Streak ist fast voll! Spiel heute noch die Tageschallenge für +200 Bonuspunkte.'
      : streak === 1
      ? 'Deine Serie läuft (Tag 1/3)! Vergiss die heutige Tageschallenge nicht – 5 schnelle Fragen warten.'
      : 'Die heutige Tageschallenge ist noch offen – 5 Fragen mit 1.5× Punkten warten auf dich!';

  const handleDismiss = () => {
    setDismissed(true);
    try {
      window.localStorage.setItem(storageKey, '1');
    } catch {
      // Ignore storage errors
    }
  };

  return (
    <div
      className="flex items-start gap-3 rounded-2xl border border-indigo-200/90 bg-indigo-50/70 p-3.5 text-xs shadow-sm transition-colors dark:border-indigo-500/40 dark:bg-indigo-950/35"
      role="status"
      aria-label="Erinnerung von Qu·Ci zur Tageschallenge"
    >
      <div className="mt-0.5 flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-indigo-500 text-white shadow-sm dark:bg-indigo-600">
        <Bot className="h-5 w-5" />
      </div>

      <div className="min-w-0 flex-1">
        <div className="flex flex-wrap items-center gap-1.5">
          <span className="text-xs font-bold text-indigo-950 dark:text-indigo-100">
            Qu·Ci erinnert dich
          </span>
          <BotBadge compact />
        </div>
        <p className="mt-0.5 leading-relaxed text-indigo-900/85 dark:text-indigo-200/90">
          {message}
        </p>
        <div className="mt-2">
          <Link
            to="/daily"
            className="inline-flex items-center gap-1 rounded-lg bg-indigo-600 px-2.5 py-1 text-[11px] font-bold text-white transition-colors hover:bg-indigo-700 dark:bg-indigo-500 dark:hover:bg-indigo-400"
          >
            <span>Jetzt spielen</span>
            <ArrowRight className="h-3 w-3" />
          </Link>
        </div>
      </div>

      <button
        type="button"
        onClick={handleDismiss}
        aria-label="Erinnerung für heute ausblenden"
        title="Für heute ausblenden"
        className="shrink-0 rounded-lg p-1 text-indigo-600/70 transition-colors hover:bg-indigo-100 hover:text-indigo-900 dark:text-indigo-300/70 dark:hover:bg-indigo-900/60 dark:hover:text-indigo-100"
      >
        <X className="h-4 w-4" />
      </button>
    </div>
  );
};
