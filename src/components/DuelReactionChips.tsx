import React from 'react';
import { ChampionCrown } from './ChampionCrown';
import type { DuelReaction, DuelReactionKey } from '../types';

export const DUEL_REACTION_PRESETS: {
  key: DuelReactionKey;
  emoji: string;
  label: string;
}[] = [
  { key: 'gg', emoji: '👏', label: 'Stark!' },
  { key: 'close', emoji: '😅', label: 'Knapp!' },
  { key: 'rematch', emoji: '🔥', label: 'Revanche?' },
  { key: 'fairplay', emoji: '🤝', label: 'Fair Play' },
  { key: 'uff', emoji: '😂', label: 'Uff…' },
  { key: 'wow', emoji: '🎯', label: 'Respekt!' },
];

export function getReactionMeta(key: string | null | undefined): {
  emoji: string;
  label: string;
} {
  const found = DUEL_REACTION_PRESETS.find((r) => r.key === key);
  return found ?? { emoji: '👏', label: 'Stark!' };
}

interface DuelReactionChipsProps {
  duelId: string;
  currentUserId: string;
  reactions: DuelReaction[];
  busy?: boolean;
  onReact: (duelId: string, key: DuelReactionKey) => void;
}

export const DuelReactionChips: React.FC<DuelReactionChipsProps> = ({
  duelId,
  currentUserId,
  reactions,
  busy = false,
  onReact,
}) => {
  const myReaction = reactions.find((r) => r.sender_id === currentUserId) ?? null;
  const otherReactions = reactions.filter((r) => r.sender_id !== currentUserId);

  return (
    <div className="w-full space-y-1.5 border-t border-borderline/70 pt-2.5">
      <div className="flex flex-wrap items-center gap-1.5">
        {DUEL_REACTION_PRESETS.map((preset) => {
          const active = myReaction?.reaction_key === preset.key;
          return (
            <button
              key={preset.key}
              type="button"
              disabled={busy}
              onClick={() => onReact(duelId, preset.key)}
              aria-pressed={active}
              title={active ? 'Reaktion entfernen' : `Mit „${preset.emoji} ${preset.label}“ reagieren`}
              className={`inline-flex items-center gap-1 rounded-full border px-2.5 py-1 text-[11px] font-semibold transition-colors disabled:opacity-50 ${
                active
                  ? 'border-brand bg-brand-soft text-brand-dark shadow-sm dark:border-brand/70 dark:bg-brand/20 dark:text-teal-200'
                  : 'border-slate-200 bg-white text-ink-muted hover:border-brand/40 hover:bg-surface hover:text-ink dark:border-slate-700 dark:bg-slate-800/70'
              }`}
            >
              <span aria-hidden="true">{preset.emoji}</span>
              <span>{preset.label}</span>
            </button>
          );
        })}
      </div>

      {otherReactions.length > 0 && (
        <div className="flex flex-wrap items-center gap-1.5 text-[11px] text-ink-muted">
          {otherReactions.map((r) => {
            const meta = getReactionMeta(r.reaction_key);
            return (
              <span
                key={`${r.duel_id}-${r.sender_id ?? r.sender_name}`}
                className="inline-flex items-center gap-1 rounded-full border border-amber-200/80 bg-amber-50 px-2 py-0.5 font-medium text-amber-900 dark:border-amber-500/35 dark:bg-amber-950/40 dark:text-amber-200"
              >
                <span aria-hidden="true">{meta.emoji}</span>
                <span className="inline-flex items-center gap-1">
                  <strong className="inline-flex items-center gap-0.5">
                    {r.sender_name}
                    <ChampionCrown userId={r.sender_id} name={r.sender_name} compact />:
                  </strong>{' '}
                  {meta.label}
                </span>
              </span>
            );
          })}
        </div>
      )}
    </div>
  );
};
