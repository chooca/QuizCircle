import React, { useEffect, useState } from 'react';
import { Trophy, RefreshCw } from 'lucide-react';
import { api } from '../lib/api';
import { formatGermanNumber } from '../lib/scoring';
import type { LeaderboardEntry, LeaderboardPeriod, PlayerProfile } from '../types';

interface LeaderboardViewProps {
  player: PlayerProfile;
}

const PERIOD_TABS: { id: LeaderboardPeriod; label: string; hint: string }[] = [
  { id: 'daily', label: 'Tagessieger', hint: 'Aktueller Kalendertag (Europe/Berlin)' },
  { id: 'weekly', label: 'Wochensieger', hint: 'Aktuelle Kalenderwoche (Mo 00:00 – So 23:59)' },
  { id: 'monthly', label: 'Monatssieger', hint: 'Aktueller Kalendermonat' },
  { id: 'yearly', label: 'Jahressieger', hint: 'Aktuelles Kalenderjahr' },
  { id: 'all_time', label: 'All-Time', hint: 'Gesamter Zeitraum seit Start' },
];

export const LeaderboardView: React.FC<LeaderboardViewProps> = ({ player }) => {
  const [period, setPeriod] = useState<LeaderboardPeriod>('daily');
  const [entries, setEntries] = useState<LeaderboardEntry[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const loadBoard = async (targetPeriod: LeaderboardPeriod) => {
    setLoading(true);
    setError(null);
    try {
      const data = await api.getLeaderboard(targetPeriod);
      setEntries(data);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Highscores konnten nicht geladen werden.');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    void loadBoard(period);
  }, [period]);

  const activeTab = PERIOD_TABS.find((t) => t.id === period)!;

  return (
    <div className="space-y-5 animate-fade-in">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <h1 className="text-xl font-extrabold text-ink">Highscores</h1>
          <p className="text-xs text-ink-muted">{activeTab.hint}</p>
        </div>
        <button
          type="button"
          onClick={() => void loadBoard(period)}
          className="btn-secondary px-3 py-2 text-xs"
          disabled={loading}
        >
          <RefreshCw className={`h-3.5 w-3.5 ${loading ? 'animate-spin' : ''}`} />
          <span>Aktualisieren</span>
        </button>
      </div>

      {/* Period Tabs */}
      <div className="flex gap-1.5 overflow-x-auto pb-1">
        {PERIOD_TABS.map((tab) => (
          <button
            key={tab.id}
            type="button"
            onClick={() => setPeriod(tab.id)}
            className={`shrink-0 rounded-xl px-3.5 py-2 text-xs font-semibold transition-colors ${
              period === tab.id
                ? 'bg-brand text-white'
                : 'border border-slate-200 bg-white text-ink-muted hover:bg-slate-50 hover:text-ink'
            }`}
          >
            {tab.label}
          </button>
        ))}
      </div>

      {error && (
        <div className="rounded-xl border border-red-200 bg-wrong-soft px-4 py-3 text-sm text-wrong">
          {error}
        </div>
      )}

      {/* Table Card */}
      <div className="card overflow-hidden">
        {loading ? (
          <div className="p-8 text-center text-sm text-ink-subtle">Lade Rangliste…</div>
        ) : entries.length === 0 ? (
          <div className="p-10 text-center">
            <Trophy className="mx-auto mb-2 h-8 w-8 text-slate-300" />
            <p className="text-sm font-medium text-ink-muted">
              Für diesen Zeitraum liegen noch keine Ergebnisse vor.
            </p>
          </div>
        ) : (
          <div className="overflow-x-auto">
            <table className="w-full min-w-[440px] text-left text-sm">
              <thead className="border-b border-slate-200 bg-slate-50/80 text-xs font-semibold uppercase tracking-wide text-ink-subtle">
                <tr>
                  <th className="w-16 px-4 py-3">Rang</th>
                  <th className="px-4 py-3">Spieler</th>
                  <th className="px-4 py-3 text-right">Punkte</th>
                  <th className="px-4 py-3 text-right">Fragen</th>
                  <th className="px-4 py-3 text-right">Quote</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-100">
                {entries.map((entry) => {
                  const isMe = entry.user_id === player.id;
                  return (
                    <tr
                      key={entry.user_id}
                      className={isMe ? 'bg-brand-soft/25' : 'hover:bg-slate-50/60'}
                    >
                      <td className="px-4 py-3">
                        <span
                          className={`inline-flex h-7 w-7 items-center justify-center rounded-lg text-xs font-bold tabular-nums ${
                            entry.rank === 1
                              ? 'bg-amber-100 text-amber-800'
                              : entry.rank === 2
                              ? 'bg-slate-200 text-slate-700'
                              : entry.rank === 3
                              ? 'bg-orange-100 text-orange-800'
                              : 'text-ink-muted'
                          }`}
                        >
                          {entry.rank}
                        </span>
                      </td>
                      <td className="px-4 py-3 font-semibold text-ink">
                        {entry.player_name}
                        {isMe && (
                          <span className="ml-1.5 rounded bg-brand-soft px-1.5 py-0.5 text-[10px] font-bold text-brand-dark">
                            Du
                          </span>
                        )}
                      </td>
                      <td className="px-4 py-3 text-right font-bold tabular-nums text-ink">
                        {formatGermanNumber(entry.total_points)}
                      </td>
                      <td className="px-4 py-3 text-right tabular-nums text-ink-muted">
                        {formatGermanNumber(entry.answered_count)}
                      </td>
                      <td className="px-4 py-3 text-right tabular-nums text-ink-muted">
                        {entry.accuracy.toLocaleString('de-DE', {
                          minimumFractionDigits: 1,
                          maximumFractionDigits: 1,
                        })}{' '}
                        %
                      </td>
                    </tr>
                  );
                })}
              </tbody>
            </table>
          </div>
        )}
      </div>
    </div>
  );
};
