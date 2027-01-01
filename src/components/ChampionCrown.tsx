import React from 'react';
import { Crown } from 'lucide-react';
import { useAvatars } from '../lib/avatarStore';

interface ChampionCrownProps {
  userId?: string | null;
  name?: string | null;
  year?: number | null;
  compact?: boolean;
  className?: string;
}

/**
 * Shows a subtle golden crown icon next to the current yearly champion's name.
 */
export const ChampionCrown: React.FC<ChampionCrownProps> = ({
  userId,
  name,
  year,
  compact = false,
  className = '',
}) => {
  const { getChampionYear } = useAvatars();
  const resolvedYear = year ?? getChampionYear(userId, name);
  if (!resolvedYear) return null;

  return (
    <span
      className={`inline-flex shrink-0 items-center align-middle ${className}`}
      title={`Jahreschampion ${resolvedYear}`}
      aria-label={`Jahreschampion ${resolvedYear}`}
    >
      <Crown
        className={`${
          compact ? 'h-3 w-3' : 'h-3.5 w-3.5'
        } fill-amber-400 text-amber-500 drop-shadow-[0_1px_1px_rgba(217,119,6,0.35)] dark:fill-amber-300 dark:text-amber-400`}
      />
    </span>
  );
};
