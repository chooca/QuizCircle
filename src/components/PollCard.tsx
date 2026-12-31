import React, { useEffect, useState } from 'react';
import { Vote, Check, Lock, ChevronDown, ChevronUp } from 'lucide-react';
import { formatGermanDate } from '../lib/scoring';
import type { PollItem } from '../types';

interface PollCardProps {
  poll: PollItem;
  busy?: boolean;
  onVote: (pollId: string, optionIndices: number[]) => Promise<void>;
}

const SinglePollItem: React.FC<PollCardProps> = ({ poll, busy = false, onVote }) => {
  const [draft, setDraft] = useState<number[]>(poll.my_votes ?? []);
  const [expanded, setExpanded] = useState(poll.is_open && (poll.my_votes ?? []).length === 0);

  useEffect(() => {
    setDraft(poll.my_votes ?? []);
  }, [poll.my_votes]);

  const hasVoted = (poll.my_votes ?? []).length > 0;
  const isDraftDirty =
    draft.length !== (poll.my_votes ?? []).length ||
    draft.some((v) => !(poll.my_votes ?? []).includes(v));

  const maxCount = Math.max(1, ...(poll.counts ?? [0]));
  const totalBase = poll.allow_multiple ? Math.max(1, poll.total_voters) : Math.max(1, poll.total_votes);

  const handleToggleOption = (idx: number) => {
    if (!poll.is_open || busy) return;
    if (!poll.allow_multiple) {
      // Einfachauswahl: sofort abstimmen (oder bei erneutem Tipp zurücknehmen)
      const next = poll.my_votes.includes(idx) ? [] : [idx];
      void onVote(poll.id, next);
      return;
    }
    setDraft((prev) =>
      prev.includes(idx) ? prev.filter((i) => i !== idx) : [...prev, idx].sort((a, b) => a - b)
    );
  };

  const handleSubmitMultiple = () => {
    if (!poll.is_open || busy) return;
    void onVote(poll.id, draft);
  };

  return (
    <div className="rounded-xl border border-borderline/80 bg-canvas/55 p-3">
      <button
        type="button"
        onClick={() => setExpanded((prev) => !prev)}
        className="flex w-full items-start justify-between gap-2 text-left"
        aria-expanded={expanded}
      >
        <div className="min-w-0 flex-1">
          <div className="flex flex-wrap items-center gap-1.5">
            <span className="text-xs font-bold leading-snug text-ink">{poll.question}</span>
          </div>
          <div className="mt-1 flex flex-wrap items-center gap-1.5 text-[10px] text-ink-subtle">
            <span
              className={`rounded-full px-1.5 py-0.5 font-bold ${
                poll.is_open
                  ? 'bg-emerald-50 text-emerald-700 dark:bg-emerald-950/50 dark:text-emerald-300'
                  : 'bg-slate-200/80 text-ink-muted dark:bg-slate-700'
              }`}
            >
              {poll.is_open ? 'Offen' : 'Beendet'}
            </span>
            <span>{poll.allow_multiple ? 'Mehrfachauswahl' : 'Einfachauswahl'}</span>
            <span>·</span>
            <span>
              {poll.total_voters} {poll.total_voters === 1 ? 'Stimme' : 'Teilnahmen'}
            </span>
            {poll.ends_at && (
              <>
                <span>·</span>
                <span>bis {formatGermanDate(poll.ends_at)}</span>
              </>
            )}
          </div>
        </div>
        {expanded ? (
          <ChevronUp className="mt-0.5 h-4 w-4 shrink-0 text-ink-subtle" />
        ) : (
          <ChevronDown className="mt-0.5 h-4 w-4 shrink-0 text-ink-subtle" />
        )}
      </button>

      {expanded && (
        <div className="mt-2.5 space-y-1.5">
          {poll.options.map((opt, idx) => {
            const count = poll.counts[idx] ?? 0;
            const pct =
              poll.total_voters > 0 ? Math.round((count / totalBase) * 100) : 0;
            const barPct = poll.total_voters > 0 ? Math.round((count / maxCount) * 100) : 0;
            const selected = poll.allow_multiple
              ? draft.includes(idx)
              : poll.my_votes.includes(idx);

            return (
              <button
                key={`${poll.id}-${idx}`}
                type="button"
                disabled={!poll.is_open || busy}
                onClick={() => handleToggleOption(idx)}
                className={`relative w-full overflow-hidden rounded-lg border px-2.5 py-2 text-left text-xs transition-colors disabled:cursor-default ${
                  selected
                    ? 'border-brand bg-brand-soft/45 dark:border-brand/70 dark:bg-brand/20'
                    : 'border-borderline bg-white hover:border-brand/40 dark:bg-slate-900/60'
                }`}
              >
                {!poll.results_hidden && poll.total_voters > 0 && (
                  <div
                    className={`pointer-events-none absolute inset-y-0 left-0 transition-all duration-300 ${
                      selected
                        ? 'bg-brand/20 dark:bg-brand/30'
                        : 'bg-slate-100 dark:bg-slate-800/80'
                    }`}
                    style={{ width: `${barPct}%` }}
                  />
                )}
                <div className="relative flex items-center justify-between gap-2">
                  <span className="flex min-w-0 items-center gap-2 font-medium text-ink">
                    <span
                      className={`flex h-4 w-4 shrink-0 items-center justify-center border text-[10px] ${
                        poll.allow_multiple ? 'rounded' : 'rounded-full'
                      } ${
                        selected
                          ? 'border-brand bg-brand text-white'
                          : 'border-slate-300 bg-white dark:border-slate-600 dark:bg-slate-800'
                      }`}
                    >
                      {selected && <Check className="h-2.5 w-2.5" strokeWidth={3} />}
                    </span>
                    <span className="truncate">{opt}</span>
                  </span>
                  {!poll.results_hidden && (
                    <span className="shrink-0 whitespace-nowrap text-[11px] font-bold tabular-nums text-ink-muted">
                      {count} ({pct} %)
                    </span>
                  )}
                </div>
              </button>
            );
          })}

          {poll.results_hidden && (
            <p className="flex items-center gap-1 pt-0.5 text-[10px] text-ink-subtle">
              <Lock className="h-3 w-3 shrink-0" />
              <span>Ergebnis wird angezeigt, sobald du abgestimmt hast.</span>
            </p>
          )}

          {poll.allow_multiple && poll.is_open && (
            <div className="flex items-center justify-between gap-2 pt-1">
              <span className="text-[10px] text-ink-subtle">
                {draft.length === 0
                  ? 'Wähle eine oder mehrere Optionen.'
                  : `${draft.length} ausgewählt`}
              </span>
              <button
                type="button"
                disabled={busy || !isDraftDirty}
                onClick={handleSubmitMultiple}
                className="btn-primary px-3 py-1.5 text-[11px] disabled:opacity-45"
              >
                {busy ? 'Speichere…' : hasVoted ? 'Auswahl ändern' : 'Abstimmen'}
              </button>
            </div>
          )}

          {!poll.allow_multiple && poll.is_open && hasVoted && (
            <p className="pt-0.5 text-[10px] text-ink-subtle">
              Tippe eine andere Option an, um deine Stimme zu ändern (oder erneut auf deine Wahl zum Zurücknehmen).
            </p>
          )}
        </div>
      )}
    </div>
  );
};

interface PollListCardProps {
  polls: PollItem[];
  busyPollId: string | null;
  onVote: (pollId: string, optionIndices: number[]) => Promise<void>;
}

export const PollListCard: React.FC<PollListCardProps> = ({
  polls,
  busyPollId,
  onVote,
}) => {
  const hasUnansweredOpen = polls.some((p) => p.is_open && (p.my_votes ?? []).length === 0);
  const [open, setOpen] = useState<boolean>(hasUnansweredOpen);

  useEffect(() => {
    if (hasUnansweredOpen) setOpen(true);
  }, [hasUnansweredOpen]);

  if (polls.length === 0) return null;

  return (
    <section className="card px-3 py-2.5" aria-label="Umfragen">
      <button
        type="button"
        onClick={() => setOpen((prev) => !prev)}
        className="flex w-full items-center justify-between gap-2 text-left"
        aria-expanded={open}
      >
        <div className="flex items-center gap-1.5">
          <Vote className="h-3.5 w-3.5 text-brand" />
          <h2 className="text-[11px] font-bold uppercase tracking-wide text-ink">
            {polls.length === 1 ? 'Umfrage' : `Umfragen (${polls.length})`}
          </h2>
          {hasUnansweredOpen && !open && (
            <span className="rounded-full bg-brand-soft px-1.5 py-0.5 text-[10px] font-bold text-brand-dark">
              Neu
            </span>
          )}
        </div>
        {open ? (
          <ChevronUp className="h-3.5 w-3.5 shrink-0 text-ink-subtle" />
        ) : (
          <ChevronDown className="h-3.5 w-3.5 shrink-0 text-ink-subtle" />
        )}
      </button>
      {open && (
        <div className="mt-2 space-y-2">
          {polls.map((poll) => (
            <SinglePollItem
              key={poll.id}
              poll={poll}
              busy={busyPollId === poll.id}
              onVote={onVote}
            />
          ))}
        </div>
      )}
    </section>
  );
};
