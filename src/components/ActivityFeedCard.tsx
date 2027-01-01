import React, { useEffect, useState } from 'react';
import {
  Sparkles,
  Swords,
  CalendarCheck2,
  Timer,
  MessageCircle,
  Flame,
  Users,
  Eye,
  EyeOff,
  ChevronDown,
  ChevronUp,
  PlusCircle,
  Trophy,
} from 'lucide-react';
import { getReactionMeta } from './DuelReactionChips';
import { ChampionCrown } from './ChampionCrown';
import type { ActivityFeedItem, ActivityFeedMeta } from '../types';

interface ActivityFeedCardProps {
  playerId?: string;
  items: ActivityFeedItem[];
  meta?: ActivityFeedMeta | null;
  loading?: boolean;
  onToggleVisibility?: (nextPublic: boolean) => Promise<void> | void;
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

/**
 * Coarse Berlin-timezone timestamps so nobody can infer exact online minutes.
 */
function formatCoarseTime(iso: string): string {
  const nowDay = getBerlinDayStamp(new Date());
  const itemDay = getBerlinDayStamp(new Date(iso));
  const diffDays = Math.max(0, Math.round((nowDay - itemDay) / 86_400_000));
  if (diffDays === 0) return 'Heute';
  if (diffDays === 1) return 'Gestern';
  if (diffDays <= 6) return 'Diese Woche';
  return 'Letzte Woche';
}

function BoldName({ name }: { name: string }) {
  return (
    <span className="inline-flex items-center gap-0.5 align-baseline font-semibold text-ink">
      <span>{name}</span>
      <ChampionCrown name={name} compact />
    </span>
  );
}

function FeedItemIcon({ kind, outcome }: { kind: ActivityFeedItem['kind']; outcome?: string | null }) {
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
    case 'period_winner':
      return (
        <div className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-amber-100 text-amber-700 dark:bg-amber-900/50 dark:text-amber-300">
          <Trophy className="h-3.5 w-3.5" />
        </div>
      );
    case 'duel_reaction':
      return (
        <div className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-rose-100 text-rose-600 dark:bg-rose-900/50 dark:text-rose-300">
          <MessageCircle className="h-3.5 w-3.5" />
        </div>
      );
    case 'milestone':
      return (
        <div className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-orange-100 text-orange-700 dark:bg-orange-900/50 dark:text-orange-300">
          {outcome === 'secret' ? (
            <Sparkles className="h-3.5 w-3.5" />
          ) : (
            <Flame className="h-3.5 w-3.5" />
          )}
        </div>
      );
    case 'new_topic':
      return (
        <div className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-emerald-100 text-emerald-700 dark:bg-emerald-900/50 dark:text-emerald-300">
          <Sparkles className="h-3.5 w-3.5" />
        </div>
      );
    case 'topic_expanded':
      return (
        <div className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-sky-100 text-sky-700 dark:bg-sky-900/50 dark:text-sky-300">
          <PlusCircle className="h-3.5 w-3.5" />
        </div>
      );
  }
}

function FeedItemText({ item }: { item: ActivityFeedItem }) {
  if (item.kind === 'duel_completed') {
    const other = item.target_name ?? 'einem Spieler';
    if (item.outcome === 'close') {
      return (
        <span>
          <BoldName name={item.actor_name} /> und <BoldName name={other} /> haben ein knappes Duell
          gespielt.
        </span>
      );
    }
    return (
      <span>
        <BoldName name={item.actor_name} /> und <BoldName name={other} /> haben ein Duell
        abgeschlossen.
      </span>
    );
  }

  if (item.kind === 'daily_completed') {
    if (item.outcome === 'streak') {
      return (
        <span>
          <BoldName name={item.actor_name} /> hält eine 3-Tage-Serie in der Tageschallenge!
        </span>
      );
    }
    return (
      <span>
        <BoldName name={item.actor_name} /> holt{' '}
        <strong className="tabular-nums text-ink">
          {item.score_a ?? 0}/{item.score_b ?? 5}
        </strong>{' '}
        in der Tageschallenge!
      </span>
    );
  }

  if (item.kind === 'joker_won') {
    return (
      <span>
        <BoldName name={item.actor_name} /> ist Tagessieger und erhält{' '}
        <strong>+1 Zeitjoker</strong>.
      </span>
    );
  }

  if (item.kind === 'period_winner') {
    const rawDetail = item.detail ?? '';
    const formatMonth = (ym: string) => {
      const [y, m] = ym.split('-').map(Number);
      if (!y || !m) return ym;
      return new Intl.DateTimeFormat('de-DE', {
        month: 'long',
        year: 'numeric',
        timeZone: 'UTC',
      }).format(new Date(Date.UTC(y, m - 1, 1)));
    };
    const label =
      item.outcome === 'weekly'
        ? `Wochensieger${rawDetail ? ` (${rawDetail})` : ''}`
        : item.outcome === 'monthly'
        ? `Monatssieger${rawDetail ? ` (${formatMonth(rawDetail)})` : ''}`
        : `Jahressieger${rawDetail ? ` ${rawDetail}` : ''}`;
    return (
      <span>
        <BoldName name={item.actor_name} /> ist <strong>{label}</strong>!
      </span>
    );
  }

  if (item.kind === 'duel_reaction') {
    const meta = getReactionMeta(item.detail);
    return (
      <span>
        <BoldName name={item.actor_name} /> schickt{' '}
        <BoldName name={item.target_name ?? 'einem Spieler'} /> ein{' '}
        <strong className="text-ink">‚{meta.label}‘</strong>
      </span>
    );
  }

  if (item.kind === 'milestone') {
    if (item.outcome === 'secret') {
      return (
        <span>
          <BoldName name={item.actor_name} /> hat einen geheimen Erfolg entdeckt.
        </span>
      );
    }
    return (
      <span>
        <BoldName name={item.actor_name} /> hat{' '}
        <strong className="tabular-nums text-ink">{item.value_int ?? 5}</strong> Fragen in Folge
        richtig beantwortet.
      </span>
    );
  }

  if (item.kind === 'topic_expanded') {
    const added = item.score_a ?? 0;
    return (
      <span>
        Aufstockung: <strong className="text-ink">{item.actor_name}</strong>
        {added > 0 ? ` (+${added} ${added === 1 ? 'Frage' : 'Fragen'})` : ''}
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

export const ActivityFeedCard: React.FC<ActivityFeedCardProps> = ({
  playerId,
  items,
  meta,
  loading = false,
  onToggleVisibility,
}) => {
  const [open, setOpen] = useState(false);
  const [toggling, setToggling] = useState(false);
  const [isPublic, setIsPublic] = useState<boolean>(meta?.my_is_public ?? false);
  const [warmupDismissed, setWarmupDismissed] = useState<boolean>(true);

  useEffect(() => {
    if (meta !== undefined && meta !== null) {
      setIsPublic(meta.my_is_public);
    }
  }, [meta?.my_is_public]);

  useEffect(() => {
    if (!playerId) {
      setWarmupDismissed(true);
      return;
    }
    try {
      setWarmupDismissed(window.localStorage.getItem(`qc_feed_warmup_seen_${playerId}`) === '1');
    } catch {
      setWarmupDismissed(true);
    }
  }, [playerId]);

  const markWarmupSeen = () => {
    if (playerId) {
      try {
        window.localStorage.setItem(`qc_feed_warmup_seen_${playerId}`, '1');
      } catch {
        // Ignore storage errors
      }
    }
    setWarmupDismissed(true);
  };

  const handleToggle = async (e?: React.MouseEvent) => {
    e?.stopPropagation();
    if (!onToggleVisibility || toggling) return;
    const next = !isPublic;
    setToggling(true);
    setIsPublic(next);
    try {
      await onToggleVisibility(next);
    } catch {
      setIsPublic(!next);
    } finally {
      setToggling(false);
    }
  };

  const handleWarmupChoice = async (share: boolean) => {
    markWarmupSeen();
    if (share && onToggleVisibility && !isPublic) {
      setToggling(true);
      setIsPublic(true);
      try {
        await onToggleVisibility(true);
      } catch {
        setIsPublic(false);
      } finally {
        setToggling(false);
      }
    }
  };

  const hasGroupStats =
    (meta?.today_games_count ?? 0) > 0 || (meta?.today_daily_solved_count ?? 0) > 0;
  const showWarmupPrompt =
    Boolean(playerId) &&
    Boolean(meta) &&
    !isPublic &&
    (meta?.my_completed_games_count ?? 0) >= 3 &&
    !warmupDismissed;

  if (loading && items.length === 0 && !hasGroupStats) {
    return null;
  }

  if (items.length === 0 && !hasGroupStats && !showWarmupPrompt) {
    return null;
  }

  return (
    <section className="card px-3 py-2.5" aria-label="Highlights in der Runde">
      <div className="flex items-center justify-between gap-2">
        <button
          type="button"
          onClick={() => setOpen((prev) => !prev)}
          className="flex min-w-0 flex-1 items-center gap-1.5 text-left"
          aria-expanded={open}
        >
          <Sparkles className="h-3.5 w-3.5 shrink-0 text-brand" />
          <h2 className="truncate text-[11px] font-bold uppercase tracking-wide text-ink">
            Highlights in der Runde
          </h2>
          {items.length > 0 && (
            <span className="shrink-0 whitespace-nowrap text-[10px] font-semibold tabular-nums text-ink-subtle">
              · {items.length} neu
            </span>
          )}
        </button>

        <div className="flex shrink-0 items-center gap-1.5">
          {onToggleVisibility && (
            <button
              type="button"
              disabled={toggling}
              onClick={handleToggle}
              title={
                isPublic
                  ? 'Deine Highlights sind sichtbar – tippen für Privat'
                  : 'Du spielst privat – tippen zum Teilen deiner Highlights'
              }
              className={`inline-flex items-center gap-1 rounded-full border px-2 py-0.5 text-[10px] font-semibold transition-colors ${
                isPublic
                  ? 'border-brand/30 bg-brand-soft/60 text-brand-dark hover:bg-brand-soft'
                  : 'border-slate-200 bg-slate-100 text-ink-muted hover:bg-slate-200/70 dark:border-slate-700 dark:bg-slate-800 dark:hover:bg-slate-700'
              }`}
            >
              {isPublic ? (
                <Eye className="h-2.5 w-2.5" />
              ) : (
                <EyeOff className="h-2.5 w-2.5" />
              )}
              <span>{isPublic ? 'Öffentlich' : 'Privat'}</span>
            </button>
          )}

          <button
            type="button"
            onClick={() => setOpen((prev) => !prev)}
            aria-label={open ? 'Highlights zuklappen' : 'Highlights aufklappen'}
            aria-expanded={open}
            className="inline-flex h-6 w-6 items-center justify-center rounded-md text-ink-subtle transition-colors hover:bg-slate-100 hover:text-ink dark:hover:bg-slate-800"
          >
            {open ? (
              <ChevronUp className="h-3.5 w-3.5" />
            ) : (
              <ChevronDown className="h-3.5 w-3.5" />
            )}
          </button>
        </div>
      </div>

      {/* Einmaliger Warm-up-Hinweis nach der 3. abgeschlossenen Partie */}
      {showWarmupPrompt && (
        <div className="mt-2.5 rounded-xl border border-brand/25 bg-brand-soft/35 p-3 text-xs dark:border-teal-500/30 dark:bg-teal-950/30">
          <p className="font-medium leading-relaxed text-ink">
            Du bist warmgespielt! Möchtest du deine Highlights (Serien &amp; Bestmarken) künftig im
            Runden-Feed teilen?
          </p>
          <div className="mt-2 flex flex-wrap gap-2">
            <button
              type="button"
              onClick={() => void handleWarmupChoice(true)}
              className="btn-primary px-3 py-1.5 text-[11px]"
            >
              Highlights teilen
            </button>
            <button
              type="button"
              onClick={() => void handleWarmupChoice(false)}
              className="btn-secondary px-3 py-1.5 text-[11px]"
            >
              Privat bleiben
            </button>
          </div>
        </div>
      )}

      {open && (
        <div className="mt-2.5 space-y-1.5">
          {/* Anonymer Gruppen-Eintrag immer ganz oben als dezente Statuszeile */}
          {hasGroupStats && (
            <div className="flex items-start gap-2 rounded-lg border border-slate-200/70 bg-slate-50/80 px-2.5 py-2 text-[11px] leading-snug text-ink-muted dark:border-slate-700/70 dark:bg-slate-800/50">
              <Users className="mt-0.5 h-3.5 w-3.5 shrink-0 text-brand" />
              <div className="space-y-0.5">
                {(meta?.today_games_count ?? 0) > 0 && (
                  <p>
                    Heute wurden in der Runde bereits{' '}
                    <strong className="tabular-nums text-ink">{meta?.today_games_count}</strong>{' '}
                    {meta?.today_games_count === 1 ? 'Partie' : 'Partien'} gespielt.
                  </p>
                )}
                {(meta?.today_daily_solved_count ?? 0) > 0 && (
                  <p>
                    Die Tageschallenge wurde heute schon{' '}
                    <strong className="tabular-nums text-ink">
                      {meta?.today_daily_solved_count}-mal
                    </strong>{' '}
                    gelöst.
                  </p>
                )}
              </div>
            </div>
          )}

          {items.length > 0 ? (
            <ul className="space-y-1">
              {items.map((item) => (
                <li
                  key={item.id}
                  className="flex items-center gap-2 rounded-lg bg-canvas/55 px-2 py-1.5 text-[11px] leading-snug text-ink-muted"
                >
                  <span className="shrink-0 scale-90">
                    <FeedItemIcon kind={item.kind} outcome={item.outcome} />
                  </span>
                  <div className="min-w-0 flex-1 break-words">
                    <FeedItemText item={item} />
                  </div>
                  <span className="shrink-0 whitespace-nowrap text-[10px] text-ink-subtle">
                    {formatCoarseTime(item.created_at)}
                  </span>
                </li>
              ))}
            </ul>
          ) : (
            <p className="px-1 py-2 text-center text-[11px] text-ink-subtle">
              Aktuell keine neuen Highlights in der Runde.
            </p>
          )}
        </div>
      )}
    </section>
  );
};
