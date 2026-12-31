import React, { useState } from 'react';
import { Swords, Plus, X, ChevronDown, ChevronUp, Users } from 'lucide-react';
import { getDifficultyFilterLabel } from './DifficultyPicker';
import { PlayerAvatar } from './PlayerAvatar';
import { useAvatars } from '../lib/avatarStore';
import type { DuelModeKey, OpenChallengeItem } from '../types';

function getModeLabel(mode: DuelModeKey): string {
  switch (mode) {
    case 'blitz':
      return 'Blitz';
    case 'random':
      return 'Zufall';
    case 'custom':
      return 'Themenwahl';
    default:
      return 'Klassisch';
  }
}

function formatExpiresIn(iso: string | null): string {
  if (!iso) return '';
  const diffMs = new Date(iso).getTime() - Date.now();
  if (diffMs <= 0) return 'abgelaufen';
  const hours = Math.floor(diffMs / 3_600_000);
  if (hours >= 1) return `noch ${hours} Std.`;
  const mins = Math.max(1, Math.floor(diffMs / 60_000));
  return `noch ${mins} Min.`;
}

interface OpenChallengesCardProps {
  challenges: OpenChallengeItem[];
  busyId: string | null;
  error: string | null;
  onCreateClick: () => void;
  onAccept: (id: string) => Promise<void>;
  onCancel: (id: string) => Promise<void>;
}

export const OpenChallengesCard: React.FC<OpenChallengesCardProps> = ({
  challenges,
  busyId,
  error,
  onCreateClick,
  onAccept,
  onCancel,
}) => {
  const [expanded, setExpanded] = useState(false);
  const { getAvatarKey } = useAvatars();

  const visible = expanded ? challenges : challenges.slice(0, 2);
  const canToggle = challenges.length > 2;

  return (
    <section className="card px-3 py-2.5" aria-label="Offene Herausforderungen an alle">
      <div className="mb-1.5 flex items-center justify-between gap-2">
        <div className="flex items-center gap-1.5">
          <Users className="h-3.5 w-3.5 text-brand" />
          <h2 className="text-[11px] font-bold uppercase tracking-wide text-ink">
            Offene Herausforderungen
          </h2>
          {challenges.length > 0 && (
            <span className="rounded-full bg-brand-soft px-1.5 py-0.5 text-[10px] font-extrabold text-brand-dark">
              {challenges.length}
            </span>
          )}
        </div>
        <div className="flex items-center gap-1.5">
          {canToggle && (
            <button
              type="button"
              onClick={() => setExpanded((prev) => !prev)}
              className="inline-flex items-center gap-0.5 rounded-md px-1.5 py-0.5 text-[10px] font-semibold text-brand-dark transition-colors hover:bg-surface"
            >
              <span>{expanded ? 'Weniger' : `Alle (${challenges.length})`}</span>
              {expanded ? (
                <ChevronUp className="h-3 w-3" />
              ) : (
                <ChevronDown className="h-3 w-3" />
              )}
            </button>
          )}
          <button
            type="button"
            onClick={onCreateClick}
            className="inline-flex items-center gap-1 rounded-lg bg-brand px-2 py-1 text-[10px] font-bold text-white transition-colors hover:bg-brand-dark"
          >
            <Plus className="h-3 w-3" />
            <span>Alle herausfordern</span>
          </button>
        </div>
      </div>

      {error && (
        <div className="mb-1.5 rounded-lg border border-red-200 bg-wrong-soft px-2.5 py-1.5 text-[11px] text-wrong">
          {error}
        </div>
      )}

      {challenges.length === 0 ? (
        <p className="py-1 text-[11px] text-ink-subtle">
          Gerade keine offenen Herausforderungen. Starte eine Runde – der Erste, der annimmt, spielt gegen dich!
        </p>
      ) : (
        <ul className="space-y-1.5">
          {visible.map((c) => {
            const busy = busyId === c.id;
            const expiresLabel = formatExpiresIn(c.expires_at);
            return (
              <li
                key={c.id}
                className="flex items-center justify-between gap-2 rounded-lg border border-borderline/70 bg-canvas/55 px-2.5 py-1.5 text-[11px]"
              >
                <PlayerAvatar
                  avatarKey={getAvatarKey(c.challenger_id, c.challenger_name)}
                  seed={c.challenger_id || c.challenger_name}
                  name={c.challenger_name}
                  size={28}
                />
                <div className="min-w-0 flex-1">
                  <div className="flex flex-wrap items-center gap-x-1.5 gap-y-0.5">
                    <span className="font-bold text-ink">
                      {c.is_mine ? 'Du' : c.challenger_name}
                    </span>
                    <span className="text-ink-subtle">•</span>
                    <span className="truncate font-semibold text-brand-dark">{c.topic_name}</span>
                  </div>
                  <div className="mt-0.5 flex flex-wrap items-center gap-x-1.5 text-[10px] text-ink-subtle">
                    <span>
                      {getModeLabel(c.duel_mode)} ({c.total_rounds}×{c.questions_per_round})
                    </span>
                    <span>•</span>
                    <span>{getDifficultyFilterLabel(c.difficulty)}</span>
                    {c.challenger_rounds_done > 0 && (
                      <>
                        <span>•</span>
                        <span className="text-emerald-700 dark:text-emerald-300">
                          vorgelegt ({c.challenger_rounds_done}/{c.total_rounds})
                        </span>
                      </>
                    )}
                    {expiresLabel && (
                      <>
                        <span>•</span>
                        <span>{expiresLabel}</span>
                      </>
                    )}
                  </div>
                </div>

                {c.is_mine ? (
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => void onCancel(c.id)}
                    className="inline-flex shrink-0 items-center gap-1 rounded-lg border border-slate-200 bg-white px-2 py-1 text-[10px] font-semibold text-ink-muted transition-colors hover:border-red-200 hover:bg-red-50 hover:text-wrong disabled:opacity-50 dark:border-slate-700 dark:bg-slate-800"
                    title="Herausforderung zurückziehen"
                  >
                    <X className="h-3 w-3" />
                    <span>{busy ? '…' : 'Zurückziehen'}</span>
                  </button>
                ) : (
                  <button
                    type="button"
                    disabled={busy}
                    onClick={() => void onAccept(c.id)}
                    className="inline-flex shrink-0 items-center gap-1 rounded-lg bg-brand px-2.5 py-1 text-[10px] font-bold text-white transition-colors hover:bg-brand-dark disabled:opacity-50"
                  >
                    <Swords className="h-3 w-3" />
                    <span>{busy ? '…' : 'Annehmen'}</span>
                  </button>
                )}
              </li>
            );
          })}
        </ul>
      )}
    </section>
  );
};
