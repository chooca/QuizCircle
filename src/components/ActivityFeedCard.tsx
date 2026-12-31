import React, { useState } from 'react';
import {
  Activity,
  Swords,
  CalendarCheck2,
  Timer,
  MessageCircle,
  Sparkles,
  ChevronDown,
  ChevronUp,
} from 'lucide-react';
import { BotBadge, isBotName } from './BotBadge';
import { getReactionMeta } from './DuelReactionChips';
import type { ActivityFeedItem } from '../types';

interface ActivityFeedCardProps {
  items: ActivityFeedItem[];
  loading?: boolean;
}

function formatRelativeTime(iso: string): string {
  const diffMs = Math.max(0, Date.now() - new Date(iso).getTime());
  const mins = Math.floor(diffMs / 60_000);
  if (mins < 1) return 'gerade eben';
  if (mins < 60) return `vor ${mins} Min.`;
  const hours = Math.floor(mins / 60);
  if (hours < 24) return `vor ${hours} Std.`;
  const days = Math.floor(hours / 24);
  if (days === 1) return 'gestern';
  return `vor ${days} Tagen`;
}

function NameWithBot({ name }: { name: string }) {
  return (
    <span className="inline-flex items-center gap-1 align-baseline font-semibold text-ink">
      <span>{name}</span>
      {isBotName(name) && <BotBadge compact />}
    </span>
  );
}

function FeedItemIcon({ kind }: { kind: ActivityFeedItem['kind'] }) {
  switch (kind) {
    case 'duel_completed':
      return (
        <div className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-brand-soft text-brand-dark">
          <Swords className="h-3.5 w-3.5" />
        </div>
      );
    case 'daily_completed':
      return (
        <div className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-amber-100 text-amber-700 dark:bg-amber-900/50 dark:text-amber-300">
          <CalendarCheck2 className="h-3.5 w-3.5" />
        </div>
      );
    case 'joker_won':
      return (
        <div className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-violet-100 text-violet-700 dark:bg-violet-900/50 dark:text-violet-300">
          <Timer className="h-3.5 w-3.5" />
        </div>
      );
    case 'duel_reaction':
      return (
        <div className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-rose-100 text-rose-600 dark:bg-rose-900/50 dark:text-rose-300">
          <MessageCircle className="h-3.5 w-3.5" />
        </div>
      );
    case 'new_topic':
      return (
        <div className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-emerald-100 text-emerald-700 dark:bg-emerald-900/50 dark:text-emerald-300">
          <Sparkles className="h-3.5 w-3.5" />
        </div>
      );
  }
}

function FeedItemText({ item }: { item: ActivityFeedItem }) {
  if (item.kind === 'duel_completed') {
    if (item.outcome === 'draw') {
      return (
        <span>
          Unentschieden zwischen <NameWithBot name={item.actor_name} /> und{' '}
          <NameWithBot name={item.target_name ?? 'Spieler ausgetreten'} /> (
          <strong className="tabular-nums text-ink">
            {item.score_a} : {item.score_b}
          </strong>
          )
        </span>
      );
    }
    return (
      <span>
        <NameWithBot name={item.winner_name ?? item.actor_name} /> gewinnt gegen{' '}
        <NameWithBot name={item.loser_name ?? item.target_name ?? 'Spieler ausgetreten'} /> (
        <strong className="tabular-nums text-ink">
          {item.score_a} : {item.score_b}
        </strong>
        )
      </span>
    );
  }

  if (item.kind === 'daily_completed') {
    return (
      <span>
        <NameWithBot name={item.actor_name} /> löst die Tageschallenge:{' '}
        <strong className="tabular-nums text-ink">
          {item.score_a}/{item.score_b ?? 5}
        </strong>
        {item.outcome === 'streak' ? ' (🔥 3-Tage-Serie!)' : ''}
      </span>
    );
  }

  if (item.kind === 'joker_won') {
    return (
      <span>
        <NameWithBot name={item.actor_name} /> ist Tagessieger
        {item.detail ? ` (${item.detail})` : ''} und erhält <strong>+1 Zeitjoker</strong>
      </span>
    );
  }

  if (item.kind === 'duel_reaction') {
    const meta = getReactionMeta(item.detail);
    return (
      <span>
        <NameWithBot name={item.actor_name} /> reagiert auf{' '}
        <NameWithBot name={item.target_name ?? 'Spieler ausgetreten'} />:{' '}
        <span className="inline-flex items-center gap-0.5 rounded-full border border-slate-200 bg-white px-1.5 py-0.5 text-[11px] font-semibold text-ink dark:border-slate-700 dark:bg-slate-800">
          {meta.emoji} {meta.label}
        </span>
      </span>
    );
  }

  return (
    <span>
      Neues Thema: <strong className="text-ink">{item.actor_name}</strong>
      {item.score_a ? ` (${item.score_a} Fragen)` : ''}
    </span>
  );
}

export const ActivityFeedCard: React.FC<ActivityFeedCardProps> = ({ items, loading = false }) => {
  const [open, setOpen] = useState(false);
  const [expanded, setExpanded] = useState(false);

  if (loading && items.length === 0) {
    return null;
  }

  if (items.length === 0) {
    return null;
  }

  const visibleItems = expanded ? items : items.slice(0, 2);
  const canToggleAll = items.length > 2;

  return (
    <section className="card px-3 py-2.5" aria-label="Gerade in der Runde">
      <button
        type="button"
        onClick={() => setOpen((prev) => !prev)}
        className="flex w-full items-center justify-between gap-2 text-left"
        aria-expanded={open}
      >
        <div className="flex items-center gap-1.5">
          <Activity className="h-3.5 w-3.5 text-brand" />
          <h2 className="text-[11px] font-bold uppercase tracking-wide text-ink">
            Gerade in der Runde
          </h2>
          <span className="rounded-full bg-surface px-1.5 py-0.5 text-[10px] font-semibold tabular-nums text-ink-subtle">
            {items.length}
          </span>
        </div>
        {open ? (
          <ChevronUp className="h-3.5 w-3.5 shrink-0 text-ink-subtle" />
        ) : (
          <ChevronDown className="h-3.5 w-3.5 shrink-0 text-ink-subtle" />
        )}
      </button>

      {open && (
        <div className="mt-2 space-y-1">
          <ul className={`space-y-1 ${expanded ? 'max-h-56 overflow-y-auto pr-0.5' : ''}`}>
            {visibleItems.map((item) => (
              <li
                key={item.id}
                className="flex items-center gap-2 rounded-lg bg-canvas/55 px-2 py-1 text-[11px] leading-snug text-ink-muted"
              >
                <span className="shrink-0 scale-90">
                  <FeedItemIcon kind={item.kind} />
                </span>
                <div className={`min-w-0 flex-1 ${expanded ? 'break-words' : 'truncate'}`}>
                  <FeedItemText item={item} />
                </div>
                <span className="shrink-0 whitespace-nowrap text-[10px] text-ink-subtle">
                  {formatRelativeTime(item.created_at)}
                </span>
              </li>
            ))}
          </ul>

          {canToggleAll && (
            <div className="flex justify-end pt-0.5">
              <button
                type="button"
                onClick={() => setExpanded((prev) => !prev)}
                className="inline-flex items-center gap-0.5 rounded-md px-1.5 py-0.5 text-[10px] font-semibold text-brand-dark transition-colors hover:bg-surface"
              >
                <span>{expanded ? 'Weniger anzeigen' : `Alle (${items.length}) anzeigen`}</span>
                {expanded ? (
                  <ChevronUp className="h-3 w-3" />
                ) : (
                  <ChevronDown className="h-3 w-3" />
                )}
              </button>
            </div>
          )}
        </div>
      )}
    </section>
  );
};
