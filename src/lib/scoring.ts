import { APP_CONFIG } from '../config';
import type { DifficultyKey, QuizMode } from '../types';

export const DIFFICULTY_META: Record<
  DifficultyKey,
  { label: string; basePoints: number; badgeClass: string }
> = {
  easy: {
    label: 'Leicht',
    basePoints: 10,
    badgeClass: 'bg-emerald-50 text-emerald-700 border-emerald-200',
  },
  medium: {
    label: 'Mittel',
    basePoints: 20,
    badgeClass: 'bg-amber-50 text-amber-700 border-amber-200',
  },
  hard: {
    label: 'Schwer',
    basePoints: 30,
    badgeClass: 'bg-rose-50 text-rose-700 border-rose-200',
  },
};

export function getModeMultiplier(mode: QuizMode): number {
  if (mode === 'mixed') return APP_CONFIG.mixedMultiplier;
  if (mode === 'mixed_8') return APP_CONFIG.mixed8Multiplier;
  return APP_CONFIG.singleMultiplier;
}

export function formatGermanNumber(value: number): string {
  return new Intl.NumberFormat('de-DE').format(value);
}

export function formatGermanDate(isoString?: string | null): string {
  if (!isoString) return '–';
  return new Intl.DateTimeFormat('de-DE', {
    dateStyle: 'medium',
    timeStyle: 'short',
    timeZone: APP_CONFIG.timezone,
  }).format(new Date(isoString));
}
