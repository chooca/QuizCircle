import React, { useEffect, useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { Trophy, RefreshCw, Calendar, History, Heart, Timer } from 'lucide-react';
import { APP_CONFIG } from '../config';
import { api } from '../lib/api';
import { formatGermanNumber } from '../lib/scoring';
import { SendHeartModal } from '../components/SendHeartModal';
import { HeadToHeadModal } from '../components/HeadToHeadModal';
import { PlayerAvatar } from '../components/PlayerAvatar';
import { ChampionCrown } from '../components/ChampionCrown';
import { useAvatars } from '../lib/avatarStore';
import type {
  LeaderboardEntry,
  LeaderboardPeriod,
  LeaderboardRpcPeriod,
  PlayerProfile,
  SeasonInfo,
} from '../types';

interface LeaderboardViewProps {
  player: PlayerProfile;
}

const PERIOD_TABS: { id: LeaderboardPeriod; label: string }[] = [
  { id: 'daily', label: 'Tag' },
  { id: 'weekly', label: 'Woche' },
  { id: 'monthly', label: 'Monat' },
  { id: 'yearly', label: 'Jahr' },
  { id: 'all_time', label: 'Gesamt' },
];

const getBerlinPeriodLabels = (now = new Date()) => {
  const parts = new Intl.DateTimeFormat('en-CA', {
    timeZone: 'Europe/Berlin',
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
  }).formatToParts(now);

  const year = Number(parts.find((p) => p.type === 'year')?.value ?? now.getUTCFullYear());
  const month = Number(parts.find((p) => p.type === 'month')?.value ?? now.getUTCMonth() + 1);
  const day = Number(parts.find((p) => p.type === 'day')?.value ?? now.getUTCDate());

  const monthFmt = new Intl.DateTimeFormat('de-DE', {
    month: 'long',
    year: 'numeric',
    timeZone: 'UTC',
  });
  const dayMonthFmt = new Intl.DateTimeFormat('de-DE', {
    day: '2-digit',
    month: '2-digit',
    timeZone: 'UTC',
  });
  const fullDateFmt = new Intl.DateTimeFormat('de-DE', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric',
    timeZone: 'UTC',
  });

  const todayUtc = new Date(Date.UTC(year, month - 1, day));
  const isoDay = todayUtc.getUTCDay() === 0 ? 7 : todayUtc.getUTCDay();
  const weekStart = new Date(Date.UTC(year, month - 1, day - (isoDay - 1)));
  const weekEnd = new Date(Date.UTC(year, month - 1, day + (7 - isoDay)));

  return {
    todayLabel: fullDateFmt.format(todayUtc),
    weekRangeLabel: `${dayMonthFmt.format(weekStart)} – ${fullDateFmt.format(weekEnd)}`,
    currentMonthLabel: monthFmt.format(new Date(Date.UTC(year, month - 1, 1))),
    prevMonthLabel: monthFmt.format(new Date(Date.UTC(year, month - 2, 1))),
    currentYearLabel: String(year),
    prevYearLabel: String(year - 1),
  };
};

export const LeaderboardView: React.FC<LeaderboardViewProps> = ({ player }) => {
  const navigate = useNavigate();
  const { getAvatarKey } = useAvatars();
  const [period, setPeriod] = useState<LeaderboardPeriod>('monthly');
  const [showPreviousPeriod, setShowPreviousPeriod] = useState(false);
  const [allSeasons, setAllSeasons] = useState(false);
  const [seasonInfo, setSeasonInfo] = useState<SeasonInfo | null>(null);
  const [entries, setEntries] = useState<LeaderboardEntry[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [heartTarget, setHeartTarget] = useState<{ id: string; name: string } | null>(null);
  const [h2hTarget, setH2hTarget] = useState<{ id: string; name: string } | null>(null);

  const loadBoard = async (
    targetPeriod: LeaderboardPeriod,
    includePrevious: boolean,
    includeAllSeasons: boolean
  ) => {
    setLoading(true);
    setError(null);
    const rpcPeriod: LeaderboardRpcPeriod =
      includePrevious && targetPeriod === 'monthly'
        ? 'prev_monthly'
        : includePrevious && targetPeriod === 'yearly'
        ? 'prev_yearly'
        : targetPeriod;
    try {
      const [data, season] = await Promise.all([
        api.getLeaderboard(rpcPeriod, includeAllSeasons),
        api.getSeasonInfo().catch(() => null),
      ]);
      setEntries(data);
      if (season) setSeasonInfo(season);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Highscores konnten nicht geladen werden.');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    void loadBoard(period, showPreviousPeriod, allSeasons);
  }, [period, showPreviousPeriod, allSeasons]);

  const labels = getBerlinPeriodLabels();
  const activeHint = (() => {
    switch (period) {
      case 'daily':
        return `Heute, ${labels.todayLabel} (Europe/Berlin)`;
      case 'weekly':
        return `Kalenderwoche (${labels.weekRangeLabel})`;
      case 'monthly':
        return showPreviousPeriod ? labels.prevMonthLabel : labels.currentMonthLabel;
      case 'yearly':
        return `Jahr ${showPreviousPeriod ? labels.prevYearLabel : labels.currentYearLabel}`;
      default:
        return 'Gesamter Zeitraum';
    }
  })();

  const hasPreviousToggle = period === 'monthly' || period === 'yearly';
  const hasActiveSeason = Boolean(seasonInfo?.season_started_at);
  const seasonStartFormatted = seasonInfo?.season_started_at
    ? new Date(seasonInfo.season_started_at).toLocaleDateString('de-DE', {
        day: '2-digit',
        month: '2-digit',
        year: 'numeric',
      })
    : null;

  return (
    <div className="space-y-4 animate-fade-in">
      <div className="flex items-center justify-between gap-3">
        <div className="min-w-0">
          <h1 className="text-xl font-extrabold text-ink">Highscores</h1>
          <p className="truncate text-xs text-ink-muted">
            {allSeasons
              ? `Ewige Bestenliste • ${activeHint}`
              : hasActiveSeason
              ? `${seasonInfo?.season_name || 'Aktuelle Saison'} • ${activeHint}`
              : activeHint}
          </p>
        </div>
        <button
          type="button"
          onClick={() => void loadBoard(period, showPreviousPeriod, allSeasons)}
          className="btn-secondary shrink-0 px-3 py-2 text-xs"
          disabled={loading}
          aria-label="Aktualisieren"
        >
          <RefreshCw className={`h-3.5 w-3.5 ${loading ? 'animate-spin' : ''}`} />
          <span className="hidden sm:inline">Aktualisieren</span>
        </button>
      </div>

      {/* Period Tabs – fit cleanly on smartphone without scrolling */}
      <div className="grid grid-cols-5 gap-1 rounded-xl border border-slate-200 bg-slate-100/80 p-1">
        {PERIOD_TABS.map((tab) => (
          <button
            key={tab.id}
            type="button"
            onClick={() => {
              setPeriod(tab.id);
              setShowPreviousPeriod(false);
            }}
            className={`rounded-lg px-1 py-2 text-center text-xs font-semibold transition-colors sm:px-3 ${
              period === tab.id
                ? 'bg-brand text-white shadow-sm'
                : 'text-ink-muted hover:bg-white/60 hover:text-ink'
            }`}
          >
            {tab.label}
          </button>
        ))}
      </div>

      {/* Sub-Toggle for previous / current month or year */}
      {hasPreviousToggle && (
        <div className="grid grid-cols-2 gap-1 rounded-xl border border-slate-200 bg-slate-100/80 p-1">
          <button
            type="button"
            onClick={() => setShowPreviousPeriod(true)}
            className={`rounded-lg px-2 py-1.5 text-center text-xs font-semibold transition-colors ${
              showPreviousPeriod
                ? 'bg-brand text-white shadow-sm'
                : 'text-ink-muted hover:bg-white/60 hover:text-ink'
            }`}
          >
            {period === 'monthly' ? labels.prevMonthLabel : `Jahr ${labels.prevYearLabel}`}
          </button>
          <button
            type="button"
            onClick={() => setShowPreviousPeriod(false)}
            className={`rounded-lg px-2 py-1.5 text-center text-xs font-semibold transition-colors ${
              !showPreviousPeriod
                ? 'bg-brand text-white shadow-sm'
                : 'text-ink-muted hover:bg-white/60 hover:text-ink'
            }`}
          >
            {period === 'monthly' ? labels.currentMonthLabel : `Jahr ${labels.currentYearLabel}`}
          </button>
        </div>
      )}

      {/* Season Info Banner & Hall-of-Fame Toggle */}
      {hasActiveSeason && (
        <div className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-slate-200 bg-white px-3.5 py-2.5 text-xs">
          <div className="flex items-center gap-2 text-ink-muted">
            {allSeasons ? (
              <History className="h-4 w-4 shrink-0 text-amber-600" />
            ) : (
              <Calendar className="h-4 w-4 shrink-0 text-brand" />
            )}
            <span>
              {allSeasons ? (
                <>
                  Ansicht: <strong className="text-ink">Ewige Bestenliste</strong> (alle Punkte)
                </>
              ) : (
                <>
                  <strong className="text-ink">{seasonInfo?.season_name || 'Aktuelle Saison'}</strong>
                  {seasonStartFormatted ? ` seit ${seasonStartFormatted}` : ''}
                </>
              )}
            </span>
          </div>
          <button
            type="button"
            onClick={() => setAllSeasons((prev) => !prev)}
            className="rounded-lg border border-slate-200 bg-slate-50 px-2.5 py-1 text-[11px] font-semibold text-ink transition-colors hover:bg-slate-100"
          >
            {allSeasons ? 'Zur aktuellen Saison' : 'Ewige Bestenliste'}
          </button>
        </div>
      )}

      {error && (
        <div className="rounded-xl border border-red-200 bg-wrong-soft px-4 py-3 text-sm text-wrong">
          {error}
        </div>
      )}

      {/* Responsive Table Card – no horizontal scroll on smartphone */}
      <div className="card overflow-hidden">
        {loading ? (
          <div className="p-8 text-center text-sm text-ink-subtle">Lade Rangliste…</div>
        ) : entries.length === 0 ? (
          <div className="p-10 text-center">
            <Trophy className="mx-auto mb-2 h-8 w-8 text-slate-300" />
            <p className="text-sm font-medium text-ink-muted">
              {period === 'daily'
                ? `Für heute (${labels.todayLabel}) liegen noch keine Ergebnisse vor.`
                : period === 'monthly'
                ? `Für ${showPreviousPeriod ? labels.prevMonthLabel : labels.currentMonthLabel} liegen noch keine Ergebnisse vor.`
                : period === 'yearly'
                ? `Für ${showPreviousPeriod ? labels.prevYearLabel : labels.currentYearLabel} liegen noch keine Ergebnisse vor.`
                : 'Für diesen Zeitraum liegen noch keine Ergebnisse vor.'}
            </p>
            {hasPreviousToggle && !showPreviousPeriod && (
              <button
                type="button"
                onClick={() => setShowPreviousPeriod(true)}
                className="btn-secondary mt-4 px-3.5 py-2 text-xs"
              >
                {period === 'monthly'
                  ? `${labels.prevMonthLabel} ansehen`
                  : `${labels.prevYearLabel} ansehen`}
              </button>
            )}
          </div>
        ) : (
          <table className="w-full table-fixed text-left text-xs sm:table-auto sm:text-sm">
            <thead className="border-b border-slate-200 bg-slate-50/80 text-[10px] font-semibold uppercase tracking-wide text-ink-subtle sm:text-xs">
              <tr>
                <th className="w-9 px-1.5 py-2.5 text-center sm:w-16 sm:px-4 sm:py-3">
                  <span className="sm:hidden">#</span>
                  <span className="hidden sm:inline">Rang</span>
                </th>
                <th className="px-1.5 py-2.5 sm:px-4 sm:py-3">Spieler</th>
                <th className="w-14 px-1 py-2.5 text-right sm:w-auto sm:px-4 sm:py-3">
                  <span className="sm:hidden">Pkt.</span>
                  <span className="hidden sm:inline">Punkte</span>
                </th>
                <th className="w-10 px-1 py-2.5 text-right sm:w-auto sm:px-4 sm:py-3">
                  <span className="sm:hidden">Fr.</span>
                  <span className="hidden sm:inline">Fragen</span>
                </th>
                <th className="w-12 px-1.5 py-2.5 text-right sm:w-auto sm:px-4 sm:py-3">Quote</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100">
              {entries.map((entry) => {
                const isMe = entry.user_id === player.id;
                const isDailyLeader =
                  period === 'daily' &&
                  entry.total_points > 0 &&
                  entry.total_points === entries[0]?.total_points;
                const displayRank = isDailyLeader ? 1 : entry.rank;
                return (
                  <tr
                    key={entry.user_id}
                    className={isMe ? 'bg-brand-soft/25' : 'hover:bg-slate-50/60'}
                  >
                    <td className="px-1.5 py-2.5 text-center sm:px-4 sm:py-3">
                      <span
                        className={`inline-flex h-6 w-6 items-center justify-center rounded-lg text-[11px] font-bold tabular-nums sm:h-7 sm:w-7 sm:text-xs ${
                          displayRank === 1
                            ? 'bg-amber-100 text-amber-800'
                            : displayRank === 2
                            ? 'bg-slate-200 text-slate-700'
                            : displayRank === 3
                            ? 'bg-orange-100 text-orange-800'
                            : 'text-ink-muted'
                        }`}
                      >
                        {displayRank}
                      </span>
                    </td>
                    <td className="px-1.5 py-2 font-semibold text-ink sm:px-4 sm:py-3">
                      <div className="flex min-w-0 items-center gap-2">
                        <PlayerAvatar
                          avatarKey={
                            isMe
                              ? player.avatar_key ?? getAvatarKey(entry.user_id, entry.player_name)
                              : getAvatarKey(entry.user_id, entry.player_name)
                          }
                          seed={entry.user_id || entry.player_name}
                          name={entry.player_name}
                          size={28}
                        />
                        <div className="flex min-w-0 flex-1 flex-col gap-0.5 sm:flex-row sm:items-center sm:gap-1.5">
                          {isMe ? (
                            <span className="inline-flex min-w-0 items-center gap-1 leading-tight">
                              <span className="truncate">{entry.player_name}</span>
                              <ChampionCrown userId={entry.user_id} name={entry.player_name} compact />
                            </span>
                          ) : (
                            <button
                              type="button"
                              onClick={() =>
                                setH2hTarget({ id: entry.user_id, name: entry.player_name })
                              }
                              className="inline-flex min-w-0 items-center gap-1 text-left leading-tight underline decoration-brand/40 underline-offset-2 transition-colors hover:text-brand-dark hover:decoration-brand"
                              title={`Kopf-an-Kopf-Bilanz gegen ${entry.player_name} ansehen`}
                            >
                              <span className="truncate">{entry.player_name}</span>
                              <ChampionCrown userId={entry.user_id} name={entry.player_name} compact />
                            </button>
                          )}
                          <div className="flex flex-wrap items-center gap-1.5 sm:flex-1 sm:flex-nowrap">
                            {isMe && (
                              <span className="shrink-0 rounded bg-brand-soft px-1 py-0.5 text-[9px] font-bold leading-none text-brand-dark sm:px-1.5 sm:text-[10px]">
                                Du
                              </span>
                            )}
                            {(entry.hearts_count ?? 0) > 0 && (
                              <span
                                className="inline-flex shrink-0 items-center gap-0.5 text-[10px] font-semibold leading-none text-rose-500 tabular-nums sm:text-[11px]"
                                title={`${entry.hearts_count} erhaltene Herzen`}
                              >
                                <Heart className="h-2.5 w-2.5 fill-rose-500 text-rose-500 sm:h-3 sm:w-3" />
                                {entry.hearts_count}
                              </span>
                            )}
                            {isDailyLeader && (
                              <span
                                className="inline-flex shrink-0 items-center gap-0.5 rounded-full border border-teal-200 bg-teal-50 px-1.5 py-0.5 text-[9px] font-bold leading-none text-brand-dark dark:border-teal-500/40 dark:bg-teal-950/60 dark:text-teal-300 sm:text-[10px]"
                                title={`Tagessieger erhält 1 Zeitjoker (+${APP_CONFIG.timeJokerBonusSec} Sek.)`}
                              >
                                <Timer className="h-2.5 w-2.5" />
                                <span>+1</span>
                              </span>
                            )}
                            {!isMe && (
                              <button
                                type="button"
                                onClick={() =>
                                  setHeartTarget({ id: entry.user_id, name: entry.player_name })
                                }
                                className="inline-flex shrink-0 items-center justify-center rounded-md p-0.5 text-rose-300 transition-colors hover:bg-rose-50 hover:text-rose-500 dark:text-rose-400/75 dark:hover:text-rose-300 sm:ml-auto sm:rounded-lg sm:p-1"
                                title={`Herz an ${entry.player_name} senden`}
                                aria-label={`Herz an ${entry.player_name} senden`}
                              >
                                <Heart className="h-3 w-3 sm:h-3.5 sm:w-3.5" />
                              </button>
                            )}
                          </div>
                        </div>
                      </div>
                    </td>
                    <td className="px-1 py-2.5 text-right font-bold tabular-nums text-ink sm:px-4 sm:py-3">
                      {formatGermanNumber(entry.total_points)}
                    </td>
                    <td className="px-1 py-2.5 text-right tabular-nums text-ink-muted sm:px-4 sm:py-3">
                      {formatGermanNumber(entry.answered_count)}
                    </td>
                    <td className="px-1.5 py-2.5 text-right tabular-nums text-ink-muted sm:px-4 sm:py-3">
                      {entry.accuracy.toLocaleString('de-DE', {
                        minimumFractionDigits: 0,
                        maximumFractionDigits: 0,
                      })}
                      %
                    </td>
                  </tr>
                );
              })}
            </tbody>
          </table>
        )}
      </div>

      {h2hTarget && (
        <HeadToHeadModal
          currentUserId={player.id}
          opponentId={h2hTarget.id}
          opponentName={h2hTarget.name}
          onClose={() => setH2hTarget(null)}
          onChallenge={(id, name) =>
            navigate('/duels', { state: { challengeOpponentId: id, challengeOpponentName: name } })
          }
          onSendHeart={(id, name) => setHeartTarget({ id, name })}
        />
      )}

      {heartTarget && (
        <SendHeartModal
          sender={player}
          recipientId={heartTarget.id}
          recipientName={heartTarget.name}
          onClose={() => setHeartTarget(null)}
          onSent={() => void loadBoard(period, showPreviousPeriod, allSeasons)}
        />
      )}
    </div>
  );
};
