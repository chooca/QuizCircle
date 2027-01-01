import React from 'react';
import { Crown, Sun, Zap } from 'lucide-react';
import { useAvatars } from '../lib/avatarStore';
import type { WinnerBadgeKind } from '../types';

interface ChampionCrownProps {
  userId?: string | null;
  name?: string | null;
  year?: number | null;
  badgeKind?: WinnerBadgeKind | null;
  periodLabel?: string | null;
  compact?: boolean;
  className?: string;
}

function formatMonthLabel(ym: string): string {
  const [y, m] = ym.split('-').map(Number);
  if (!y || !m) return ym;
  return new Intl.DateTimeFormat('de-DE', {
    month: 'long',
    year: 'numeric',
    timeZone: 'UTC',
  }).format(new Date(Date.UTC(y, m - 1, 1)));
}

/**
 * Custom ribbon-medal SVG matching the reference image for Monthly Winner:
 * round slate-blue medal with two notched ribbons and a crisp white 5-point star.
 */
const MonthlyMedalIcon: React.FC<{ className?: string }> = ({ className = '' }) => (
  <svg
    viewBox="0 0 24 24"
    fill="none"
    xmlns="http://www.w3.org/2000/svg"
    className={className}
    aria-hidden="true"
  >
    {/* Left ribbon tail */}
    <path
      d="M7.2 14.2 L4.2 21.8 L8.1 20.1 L9.9 22.8 L11.5 16.4 Z"
      className="fill-[#4E759E] dark:fill-[#6094CA]"
    />
    {/* Right ribbon tail */}
    <path
      d="M16.8 14.2 L19.8 21.8 L15.9 20.1 L14.1 22.8 L12.5 16.4 Z"
      className="fill-[#4E759E] dark:fill-[#6094CA]"
    />
    {/* Round medal disc */}
    <circle cx="12" cy="9.5" r="7.5" className="fill-[#4E759E] dark:fill-[#6094CA]" />
    {/* Centered white 5-point star */}
    <path
      d="M12 4.6 L13.45 7.55 L16.7 8.02 L14.35 10.3 L14.9 13.55 L12 12.02 L9.1 13.55 L9.65 10.3 L7.3 8.02 L10.55 7.55 Z"
      fill="#FFFFFF"
    />
  </svg>
);

/**
 * Displays ONLY the player's single highest current period-winner badge:
 * 1. Jahreschampion -> Goldene Krone
 * 2. Monatssieger   -> Runde Medaille mit Band & Stern
 * 3. Wochensieger   -> Grüner Blitz
 * 4. Tagessieger    -> Orange Sonne
 */
export const ChampionCrown: React.FC<ChampionCrownProps> = ({
  userId,
  name,
  year,
  badgeKind,
  periodLabel,
  compact = false,
  className = '',
}) => {
  const { getWinnerBadge } = useAvatars();
  const stored = getWinnerBadge(userId, name);

  const kind: WinnerBadgeKind | null =
    badgeKind ?? (year ? 'yearly' : stored?.badge_kind ?? null);
  const label =
    periodLabel ?? (year ? String(year) : stored?.period_label ?? '');

  if (!kind) return null;

  const sizeClass = compact ? 'h-3 w-3' : 'h-3.5 w-3.5';

  if (kind === 'yearly') {
    const title = label ? `Jahreschampion ${label}` : 'Jahreschampion';
    return (
      <span
        className={`inline-flex shrink-0 items-center align-middle ${className}`}
        title={title}
        aria-label={title}
      >
        <Crown
          className={`${sizeClass} fill-amber-400 text-amber-500 drop-shadow-[0_1px_1px_rgba(217,119,6,0.35)] dark:fill-amber-300 dark:text-amber-400`}
        />
      </span>
    );
  }

  if (kind === 'monthly') {
    const title = label ? `Monatssieger ${formatMonthLabel(label)}` : 'Monatssieger';
    return (
      <span
        className={`inline-flex shrink-0 items-center align-middle ${className}`}
        title={title}
        aria-label={title}
      >
        <MonthlyMedalIcon className={compact ? 'h-3.5 w-3.5' : 'h-4 w-4'} />
      </span>
    );
  }

  if (kind === 'weekly') {
    const title = label ? `Wochensieger ${label}` : 'Wochensieger';
    return (
      <span
        className={`inline-flex shrink-0 items-center align-middle ${className}`}
        title={title}
        aria-label={title}
      >
        <Zap
          className={`${sizeClass} fill-emerald-500 text-emerald-500 dark:fill-emerald-400 dark:text-emerald-400`}
        />
      </span>
    );
  }

  const title = label ? `Tagessieger ${label}` : 'Tagessieger';
  return (
    <span
      className={`inline-flex shrink-0 items-center align-middle ${className}`}
      title={title}
      aria-label={title}
    >
      <Sun
        className={`${sizeClass} fill-orange-400 text-orange-500 dark:fill-orange-300 dark:text-orange-400`}
      />
    </span>
  );
};
