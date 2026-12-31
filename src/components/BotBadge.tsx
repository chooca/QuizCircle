import React from 'react';
import { Bot } from 'lucide-react';

export function isBotName(name: string | null | undefined): boolean {
  return name === 'Qu·Ci';
}

interface BotBadgeProps {
  /** Nur das Icon anzeigen (z. B. in sehr kompakten Überschriften). */
  compact?: boolean;
  className?: string;
}

export const BotBadge: React.FC<BotBadgeProps> = ({ compact = false, className = '' }) => (
  <span
    className={`inline-flex shrink-0 items-center gap-0.5 rounded-full border border-indigo-200 bg-indigo-50 px-1.5 py-0.5 text-[10px] font-bold text-indigo-700 align-middle dark:border-indigo-500/40 dark:bg-indigo-950/60 dark:text-indigo-300 ${className}`}
    title="QuizCircle-Bot (locker-ausgewogen, nicht in der Rangliste)"
  >
    <Bot className="h-2.5 w-2.5" />
    {!compact && <span>Bot</span>}
  </span>
);
