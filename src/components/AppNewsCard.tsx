import React, { useEffect, useMemo, useState } from 'react';
import {
  Newspaper,
  Sparkles,
  PlusCircle,
  Megaphone,
  ChevronDown,
  ChevronUp,
  FolderPlus,
} from 'lucide-react';
import { renderNewsText } from '../lib/newsFormat';
import type { AppNewsItem, AppNewsSource } from '../types';

interface AppNewsCardProps {
  playerId?: string;
  items: AppNewsItem[];
  loading?: boolean;
}

function getBerlinDayStamp(date: Date): number {
  const parts = new Intl.DateTimeFormat('en-CA', {
    timeZone: 'Europe/Berlin',
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
  }).formatToParts(date);
  const year = Number(parts.find((p) => p.type === 'year')?.value ?? date.getUTCFullYear());
  const month = Number(parts.find((p) => p.type === 'month')?.value ?? date.getUTCMonth() + 1);
  const day = Number(parts.find((p) => p.type === 'day')?.value ?? date.getUTCDate());
  return Date.UTC(year, month - 1, day);
}

function formatNewsDate(iso: string): string {
  const nowDay = getBerlinDayStamp(new Date());
  const itemDay = getBerlinDayStamp(new Date(iso));
  const diffDays = Math.max(0, Math.round((nowDay - itemDay) / 86_400_000));
  if (diffDays === 0) return 'Heute';
  if (diffDays === 1) return 'Gestern';
  if (diffDays <= 6) return 'Diese Woche';
  if (diffDays <= 13) return 'Letzte Woche';
  return new Intl.DateTimeFormat('de-DE', {
    day: '2-digit',
    month: '2-digit',
    timeZone: 'Europe/Berlin',
  }).format(new Date(iso));
}

function getSourceMeta(source: AppNewsSource): {
  label: string;
  icon: React.FC<{ className?: string }>;
  iconWrapClass: string;
  badgeClass: string;
} {
  switch (source) {
    case 'quizcircle':
      return {
        label: 'QuizCircle',
        icon: Megaphone,
        iconWrapClass:
          'bg-amber-100 text-amber-700 dark:bg-amber-900/50 dark:text-amber-300',
        badgeClass:
          'bg-amber-50 text-amber-800 border-amber-300/80 dark:bg-amber-950/50 dark:text-amber-300 dark:border-amber-500/40',
      };
    case 'feature':
      return {
        label: 'Neues Feature',
        icon: Sparkles,
        iconWrapClass:
          'bg-indigo-100 text-indigo-700 dark:bg-indigo-900/50 dark:text-indigo-300',
        badgeClass:
          'bg-indigo-50 text-indigo-700 border-indigo-200/80 dark:bg-indigo-950/50 dark:text-indigo-300 dark:border-indigo-500/35',
      };
    case 'new_topic':
      return {
        label: 'Neues Thema',
        icon: FolderPlus,
        iconWrapClass:
          'bg-emerald-100 text-emerald-700 dark:bg-emerald-900/50 dark:text-emerald-300',
        badgeClass:
          'bg-emerald-50 text-emerald-700 border-emerald-200/80 dark:bg-emerald-950/50 dark:text-emerald-300 dark:border-emerald-500/35',
      };
    case 'topic_expanded':
      return {
        label: 'Aufstockung',
        icon: PlusCircle,
        iconWrapClass: 'bg-sky-100 text-sky-700 dark:bg-sky-900/50 dark:text-sky-300',
        badgeClass:
          'bg-sky-50 text-sky-700 border-sky-200/80 dark:bg-sky-950/50 dark:text-sky-300 dark:border-sky-500/35',
      };
    default:
      return {
        label: 'App-News',
        icon: Megaphone,
        iconWrapClass: 'bg-brand-soft text-brand-dark dark:bg-teal-900/50 dark:text-teal-300',
        badgeClass:
          'bg-brand-soft/60 text-brand-dark border-brand/25 dark:bg-teal-950/50 dark:text-teal-300 dark:border-teal-500/35',
      };
  }
}

export const AppNewsCard: React.FC<AppNewsCardProps> = ({
  playerId,
  items,
  loading = false,
}) => {
  const [open, setOpen] = useState(false);
  const [lastSeenAt, setLastSeenAt] = useState<string | null>(null);
  const storageKey = playerId ? `qc_news_last_seen_at_${playerId}` : 'qc_news_last_seen_at';

  useEffect(() => {
    try {
      setLastSeenAt(window.localStorage.getItem(storageKey));
    } catch {
      setLastSeenAt(null);
    }
  }, [storageKey]);

  const unreadCount = useMemo(() => {
    if (items.length === 0) return 0;
    if (!lastSeenAt) return items.length;
    const seenMs = new Date(lastSeenAt).getTime();
    if (Number.isNaN(seenMs)) return items.length;
    return items.filter((item) => new Date(item.created_at).getTime() > seenMs).length;
  }, [items, lastSeenAt]);

  const handleToggle = () => {
    const nextOpen = !open;
    setOpen(nextOpen);
    if (nextOpen && items.length > 0) {
      const newest = items.reduce(
        (max, item) =>
          new Date(item.created_at).getTime() > new Date(max).getTime() ? item.created_at : max,
        items[0].created_at
      );
      setLastSeenAt(newest);
      try {
        window.localStorage.setItem(storageKey, newest);
      } catch {
        // Ignore storage errors
      }
    }
  };

  if (loading && items.length === 0) {
    return null;
  }

  if (items.length === 0) {
    return null;
  }

  return (
    <section
      className="rounded-2xl border border-indigo-200/80 bg-indigo-50/40 px-3 py-2.5 shadow-sm transition-colors dark:border-indigo-500/35 dark:bg-indigo-950/25"
      aria-label="QuizCircle News"
    >
      <div className="flex items-center justify-between gap-2">
        <button
          type="button"
          onClick={handleToggle}
          className="flex min-w-0 flex-1 items-center gap-1.5 text-left"
          aria-expanded={open}
        >
          <Newspaper className="h-3.5 w-3.5 shrink-0 text-indigo-600 dark:text-indigo-400" />
          <h2 className="truncate text-[11px] font-bold uppercase tracking-wide text-indigo-900 dark:text-indigo-200">
            QuizCircle News
          </h2>
          {unreadCount > 0 ? (
            <span className="shrink-0 rounded-full bg-indigo-600 px-1.5 py-0.5 text-[10px] font-extrabold leading-none text-white tabular-nums dark:bg-indigo-500">
              {unreadCount} neu
            </span>
          ) : (
            <span className="shrink-0 whitespace-nowrap text-[10px] font-semibold tabular-nums text-indigo-700/70 dark:text-indigo-300/70">
              · {items.length}
            </span>
          )}
        </button>

        <button
          type="button"
          onClick={handleToggle}
          aria-label={open ? 'QuizCircle News zuklappen' : 'QuizCircle News aufklappen'}
          aria-expanded={open}
          className="inline-flex h-6 w-6 shrink-0 items-center justify-center rounded-md text-indigo-700/80 transition-colors hover:bg-indigo-100/80 hover:text-indigo-900 dark:text-indigo-300/80 dark:hover:bg-indigo-900/50 dark:hover:text-indigo-100"
        >
          {open ? (
            <ChevronUp className="h-3.5 w-3.5" />
          ) : (
            <ChevronDown className="h-3.5 w-3.5" />
          )}
        </button>
      </div>

      {open && (
        <ul className="mt-2.5 max-h-80 space-y-1.5 overflow-y-auto pr-0.5">
          {items.map((item) => {
            const meta = getSourceMeta(item.source);
            const Icon = meta.icon;
            return (
              <li
                key={item.item_key || item.id}
                className="flex items-start gap-2.5 rounded-xl border border-indigo-100/90 bg-white/90 px-2.5 py-2 text-[11px] leading-snug dark:border-indigo-500/20 dark:bg-slate-900/65"
              >
                <span
                  className={`mt-0.5 flex h-6 w-6 shrink-0 items-center justify-center rounded-lg ${meta.iconWrapClass}`}
                >
                  <Icon className="h-3.5 w-3.5" />
                </span>
                <div className="min-w-0 flex-1">
                  <div className="flex flex-wrap items-center gap-x-1.5 gap-y-0.5">
                    <span
                      className={`inline-flex items-center rounded-full border px-1.5 py-0.5 text-[9px] font-bold uppercase tracking-wide ${meta.badgeClass}`}
                    >
                      {meta.label}
                    </span>
                    <span className="font-bold text-ink">{renderNewsText(item.title)}</span>
                  </div>
                  {item.body && (
                    <p className="mt-0.5 whitespace-pre-line break-words text-[11px] text-ink-muted">
                      {renderNewsText(item.body)}
                    </p>
                  )}
                </div>
                <span className="mt-0.5 shrink-0 whitespace-nowrap text-[10px] text-ink-subtle">
                  {formatNewsDate(item.created_at)}
                </span>
              </li>
            );
          })}
        </ul>
      )}
    </section>
  );
};
