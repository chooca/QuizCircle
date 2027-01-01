import React, { useState } from 'react';
import { Swords, Plus, X, ChevronDown, ChevronUp, Users } from 'lucide-react';
import { getDifficultyFilterLabel } from './DifficultyPicker';
import { PlayerAvatar } from './PlayerAvatar';
import { ChampionCrown } from './ChampionCrown';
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
  const [open, setOpen] = useState(false);
  const { getAvatarKey } = useAvatars();

  return (
    <section
      className="rounded-2xl border border-brand/35 bg-brand-soft/25 px-3 py-2.5 shadow-sm transition-colors dark:border-teal-500/35 dark:bg-teal-950/35"
      aria-label="Offene Herausforderungen an alle"
    >
      <div className="flex items-center justify-between gap-2">
        <button
          type="button"
          onClick={() => setOpen((prev) => !prev)}
          aria-expanded={open}
          className="flex min-w-0 flex-1 items-center gap-1.5 text-left"
        >
          <Users className="h-3.5 w-3.5 shrink-0 text-brand" />
          <h2 className="truncate text-[11px] font-bold uppercase tracking-wide text-brand-dark dark:text-teal-200">
            Offene Herausforderungen
          </h2>
          {challenges.length > 0 && (
            <span className="shrink-0 rounded-full bg-brand px-1.5 py-0.5 text-[10px] font-extrabold leading-none text-white tabular-nums">
              {challenges.length}
            </span>
          )}
        </button>

        <div className="flex shrink-0 items-center gap-1.5">
          <button
            type="button"
            onClick={onCreateClick}
            title="Neue offene Herausforderung anlegen"
            aria-label="Neue offene Herausforderung anlegen"
            className="inline-flex h-6 w-6 items-center justify-center rounded-lg border border-brand/35 bg-white/85 text-brand-dark transition-colors hover:bg-brand hover:text-white dark:border-teal-500/40 dark:bg-slate-900/70 dark:text-teal-300 dark:hover:bg-teal-500 dark:hover:text-white"
          >
            <Plus className="h-3.5 w-3.5" />
          </button>

          <button
            type="button"
            onClick={() => setOpen((prev) => !prev)}
            aria-label={
              open ? 'Offene Herausforderungen zuklappen' : 'Offene Herausforderungen aufklappen'
            }
            aria-expanded={open}
            className="inline-flex h-6 w-6 items-center justify-center rounded-md text-brand-dark/80 transition-colors hover:bg-brand-soft/60 hover:text-brand-dark dark:text-teal-300/80 dark:hover:bg-teal-900/60 dark:hover:text-teal-200"
          >
            {open ? <ChevronUp className="h-3.5 w-3.5" /> : <ChevronDown className="h-3.5 w-3.5" />}
          </button>
        </div>
      </div>

      {error && (
        <div className="mt-2 rounded-lg border border-red-200 bg-wrong-soft px-2.5 py-1.5 text-[11px] text-wrong">
          {error}
        </div>
      )}

      {open && (
        <div className="mt-2.5">
          {challenges.length === 0 ? (
            <p className="py-1 text-[11px] text-ink-muted">
              Gerade keine offenen Herausforderungen. Tippe auf <strong>+</strong>, um eine neue
              Runde für alle zu starten!
            </p>
          ) : (
            <ul className="space-y-1.5">
              {challenges.map((c) => {
                const busy = busyId === c.id;
                const expiresLabel = formatExpiresIn(c.expires_at);
                return (
                  <li
                    key={c.id}
                    className="flex items-center justify-between gap-2 rounded-xl border border-brand/20 bg-white/85 px-2.5 py-2 text-[11px] dark:border-teal-500/25 dark:bg-slate-900/65"
                  >
                    <PlayerAvatar
                      avatarKey={getAvatarKey(c.challenger_id, c.challenger_name)}
                      seed={c.challenger_id || c.challenger_name}
                      name={c.challenger_name}
                      size={28}
                    />
                    <div className="min-w-0 flex-1">
                      <div className="flex flex-wrap items-center gap-x-1.5 gap-y-0.5">
                        <span className="inline-flex items-center gap-1 font-bold text-ink">
                          <span>{c.is_mine ? 'Du' : c.challenger_name}</span>
                          {!c.is_mine && (
                            <ChampionCrown
                              userId={c.challenger_id}
                              name={c.challenger_name}
                              compact
                            />
                          )}
                        </span>
                        <span className="text-ink-subtle">•</span>
                        <span className="truncate font-semibold text-brand-dark">
                          {c.topic_name}
                        </span>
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
        </div>
      )}
    </section>
  );
};
