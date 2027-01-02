import React from 'react';
import {
  BarChart3,
  RefreshCw,
  Users,
  Swords,
  Bot,
  BookOpen,
  Target,
  Heart,
  Timer,
  Flame,
  CalendarCheck2,
  CheckCircle2,
  Sparkles,
} from 'lucide-react';
import { formatGermanDate, formatGermanNumber } from '../lib/scoring';
import type { AdminStats } from '../types';

interface AdminStatsPanelProps {
  stats: AdminStats | null;
  loading: boolean;
  onRefresh: () => void;
}

const MEDALS = ['🥇', '🥈', '🥉'];

function RankBadge({ index }: { index: number }) {
  return (
    <span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-surface text-sm">
      {MEDALS[index] ?? `${index + 1}.`}
    </span>
  );
}

function EmptyRow({ text }: { text: string }) {
  return <p className="py-3 text-center text-xs text-ink-subtle">{text}</p>;
}

export const AdminStatsPanel: React.FC<AdminStatsPanelProps> = ({
  stats,
  loading,
  onRefresh,
}) => {
  if (loading && !stats) {
    return (
      <div className="card flex items-center justify-center gap-2.5 p-8 text-sm text-ink-muted">
        <RefreshCw className="h-4 w-4 animate-spin text-brand" />
        <span>Lade Statistiken…</span>
      </div>
    );
  }

  if (!stats) {
    return (
      <div className="card space-y-3 p-6 text-center">
        <BarChart3 className="mx-auto h-7 w-7 text-ink-subtle" />
        <p className="text-sm text-ink-muted">Noch keine Statistiken geladen.</p>
        <button type="button" onClick={onRefresh} className="btn-primary px-4 py-2 text-xs">
          <RefreshCw className="h-3.5 w-3.5" />
          <span>Statistiken laden</span>
        </button>
      </div>
    );
  }

  const ov = stats.overview;
  const avgAccuracy =
    ov.total_answers > 0 ? Math.round((ov.total_correct / ov.total_answers) * 1000) / 10 : 0;

  const modes = [
    { key: 'single', label: 'Einzelthema', value: stats.mode_breakdown.single, color: 'bg-brand' },
    { key: 'mixed', label: 'Gemischt', value: stats.mode_breakdown.mixed, color: 'bg-emerald-500' },
    {
      key: 'mixed_8',
      label: '8er-Mix',
      value: stats.mode_breakdown.mixed_8,
      color: 'bg-amber-500',
    },
    {
      key: 'daily',
      label: 'Tageschallenge',
      value: stats.mode_breakdown.daily,
      color: 'bg-violet-500',
    },
  ];
  const totalModeAnswers = modes.reduce((acc, m) => acc + m.value, 0);

  return (
    <div className="space-y-4">
      {/* Header */}
      <div className="card flex flex-wrap items-center justify-between gap-3 p-4">
        <div className="flex items-center gap-2.5">
          <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-brand-soft text-brand-dark">
            <BarChart3 className="h-4.5 w-4.5" />
          </div>
          <div>
            <h2 className="text-base font-bold text-ink">Statistik-Übersicht</h2>
            <p className="text-[11px] text-ink-subtle">
              Nur im Adminbereich sichtbar · Stand: {formatGermanDate(stats.generated_at)} (ohne Bot
              in den Ranglisten)
            </p>
          </div>
        </div>
        <button
          type="button"
          onClick={onRefresh}
          disabled={loading}
          className="btn-secondary px-3 py-1.5 text-xs"
        >
          <RefreshCw className={`h-3.5 w-3.5 ${loading ? 'animate-spin' : ''}`} />
          <span>{loading ? 'Aktualisiere…' : 'Aktualisieren'}</span>
        </button>
      </div>

      {/* KPI Cards */}
      <div className="grid grid-cols-2 gap-2.5 sm:grid-cols-3 lg:grid-cols-6">
        <div className="card p-3.5">
          <div className="flex items-center gap-1.5 text-[11px] font-semibold text-ink-subtle">
            <Users className="h-3.5 w-3.5 text-brand" />
            <span>Spieler</span>
          </div>
          <div className="mt-1 text-xl font-extrabold text-ink">
            {formatGermanNumber(ov.total_players)}
          </div>
          <div className="text-[10px] text-ink-muted">
            {ov.active_players_7d} aktiv (7T) · {ov.active_players_24h} (24h)
          </div>
        </div>

        <div className="card p-3.5">
          <div className="flex items-center gap-1.5 text-[11px] font-semibold text-ink-subtle">
            <CheckCircle2 className="h-3.5 w-3.5 text-correct" />
            <span>Antworten</span>
          </div>
          <div className="mt-1 text-xl font-extrabold text-ink">
            {formatGermanNumber(ov.total_answers)}
          </div>
          <div className="text-[10px] text-ink-muted">
            {String(avgAccuracy).replace('.', ',')} % richtig
          </div>
        </div>

        <div className="card p-3.5">
          <div className="flex items-center gap-1.5 text-[11px] font-semibold text-ink-subtle">
            <Swords className="h-3.5 w-3.5 text-brand" />
            <span>Duelle</span>
          </div>
          <div className="mt-1 text-xl font-extrabold text-ink">
            {formatGermanNumber(ov.total_duels)}
          </div>
          <div className="text-[10px] text-ink-muted">
            {ov.completed_duels} fertig · {ov.active_duels} offen
          </div>
        </div>

        <div className="card p-3.5">
          <div className="flex items-center gap-1.5 text-[11px] font-semibold text-ink-subtle">
            <Bot className="h-3.5 w-3.5 text-teal-600" />
            <span>Qu·Ci-Duelle</span>
          </div>
          <div className="mt-1 text-xl font-extrabold text-ink">
            {formatGermanNumber(ov.quci_duels_total)}
          </div>
          <div className="text-[10px] text-ink-muted">gegen den Bot</div>
        </div>

        <div className="card p-3.5">
          <div className="flex items-center gap-1.5 text-[11px] font-semibold text-ink-subtle">
            <CalendarCheck2 className="h-3.5 w-3.5 text-amber-600" />
            <span>Tageschallenge</span>
          </div>
          <div className="mt-1 text-xl font-extrabold text-ink">
            {formatGermanNumber(ov.daily_challenges_completed)}
          </div>
          <div className="text-[10px] text-ink-muted">abgeschlossen</div>
        </div>

        <div className="card p-3.5">
          <div className="flex items-center gap-1.5 text-[11px] font-semibold text-ink-subtle">
            <Timer className="h-3.5 w-3.5 text-violet-600" />
            <span>Joker</span>
          </div>
          <div className="mt-1 text-xl font-extrabold text-ink">
            {formatGermanNumber(ov.jokers_in_circulation)}
          </div>
          <div className="text-[10px] text-ink-muted">
            im Umlauf · {ov.jokers_used} genutzt
          </div>
          <div className="mt-1 text-[9.5px] leading-tight text-ink-subtle tabular-nums">
            Z {ov.time_jokers_in_circulation ?? 0}/{ov.time_jokers_used ?? 0} · T{' '}
            {ov.swap_jokers_in_circulation ?? 0}/{ov.swap_jokers_used ?? 0} · D{' '}
            {ov.double_jokers_in_circulation ?? 0}/{ov.double_jokers_used ?? 0} · J{' '}
            {ov.yearly_champions_count ?? 0}/{ov.eliminate_jokers_used ?? 0}
          </div>
        </div>

        <div className="card border-amber-200/80 bg-amber-50/40 p-3.5 dark:border-amber-500/35 dark:bg-amber-950/25">
          <div className="flex items-center gap-1.5 text-[11px] font-semibold text-amber-800 dark:text-amber-300">
            <Sparkles className="h-3.5 w-3.5 text-amber-500" />
            <span>Bonus-Frage</span>
          </div>
          <div className="mt-1 text-xl font-extrabold text-ink tabular-nums">
            {formatGermanNumber(ov.bonus_questions_total ?? 0)}
          </div>
          <div className="text-[10px] text-ink-muted">
            gesamt gespielt
          </div>
          <div className="mt-1 text-[10px] font-semibold tabular-nums text-ink-subtle">
            <span className="text-correct">
              {formatGermanNumber(ov.bonus_questions_correct ?? 0)} richtig
            </span>
            {' · '}
            <span className="text-wrong">
              {formatGermanNumber(ov.bonus_questions_wrong ?? 0)} falsch
            </span>
          </div>
        </div>
      </div>

      {/* Top 3 Primary Grid */}
      <div className="grid grid-cols-1 gap-3 lg:grid-cols-3">
        {/* Top 3 aktivste Spieler */}
        <section className="card space-y-2.5 p-4">
          <h3 className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink">
            <Flame className="h-4 w-4 text-amber-500" />
            <span>Top 3 aktivste Spieler</span>
          </h3>
          {stats.top_active_players.length === 0 ? (
            <EmptyRow text="Noch keine Aktivität vorhanden." />
          ) : (
            <div className="space-y-2">
              {stats.top_active_players.map((p, i) => (
                <div
                  key={p.user_id}
                  className="flex items-center gap-2.5 rounded-xl border border-borderline bg-canvas/70 px-3 py-2"
                >
                  <RankBadge index={i} />
                  <div className="min-w-0 flex-1">
                    <div className="truncate text-sm font-bold text-ink">{p.name}</div>
                    <div className="text-[11px] text-ink-muted">
                      {formatGermanNumber(p.total_points)} Pkt. · {p.duels_played} Duelle
                    </div>
                  </div>
                  <div className="shrink-0 text-right">
                    <div className="text-sm font-extrabold tabular-nums text-brand-dark">
                      {formatGermanNumber(p.total_answers)}
                    </div>
                    <div className="text-[10px] text-ink-subtle">Antworten</div>
                  </div>
                </div>
              ))}
            </div>
          )}
        </section>

        {/* Top 3 Duelle gegen Qu·Ci */}
        <section className="card space-y-2.5 p-4">
          <h3 className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink">
            <Bot className="h-4 w-4 text-teal-600" />
            <span>Top 3 gegen Qu·Ci duelliert</span>
          </h3>
          {stats.top_quci_challengers.length === 0 ? (
            <EmptyRow text="Noch keine Duelle mit Qu·Ci." />
          ) : (
            <div className="space-y-2">
              {stats.top_quci_challengers.map((p, i) => (
                <div
                  key={p.user_id}
                  className="flex items-center gap-2.5 rounded-xl border border-borderline bg-canvas/70 px-3 py-2"
                >
                  <RankBadge index={i} />
                  <div className="min-w-0 flex-1">
                    <div className="truncate text-sm font-bold text-ink">{p.name}</div>
                    <div className="text-[11px] text-ink-muted">
                      {p.wins} S · {p.draws} U · {p.losses} N ({p.completed_count} fertig)
                    </div>
                  </div>
                  <div className="shrink-0 text-right">
                    <div className="text-sm font-extrabold tabular-nums text-teal-700 dark:text-teal-300">
                      {p.duels_count}
                    </div>
                    <div className="text-[10px] text-ink-subtle">Duelle</div>
                  </div>
                </div>
              ))}
            </div>
          )}
        </section>

        {/* Top 3 gewählte Themen */}
        <section className="card space-y-2.5 p-4">
          <h3 className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink">
            <BookOpen className="h-4 w-4 text-brand" />
            <span>Top 3 gewählte Themen</span>
          </h3>
          {stats.top_topics.length === 0 ? (
            <EmptyRow text="Noch keine Einzelthemen gespielt." />
          ) : (
            <div className="space-y-2">
              {stats.top_topics.map((t, i) => (
                <div
                  key={t.topic_id}
                  className="flex items-center gap-2.5 rounded-xl border border-borderline bg-canvas/70 px-3 py-2"
                >
                  <RankBadge index={i} />
                  <div className="min-w-0 flex-1">
                    <div className="truncate text-sm font-bold text-ink">{t.topic_name}</div>
                    <div className="text-[11px] text-ink-muted">
                      {t.unique_players} Spieler
                      {t.is_special ? ' · Spezialthema' : ''}
                    </div>
                  </div>
                  <div className="shrink-0 text-right">
                    <div className="text-sm font-extrabold tabular-nums text-brand-dark">
                      {formatGermanNumber(t.plays_count)}
                    </div>
                    <div className="text-[10px] text-ink-subtle">Fragen</div>
                  </div>
                </div>
              ))}
            </div>
          )}
        </section>

        {/* Top 3 Spieler in Kinderthemen (direkt unter Top 3 gewählte Themen) */}
        <section className="card space-y-2.5 p-4 lg:col-start-3">
          <h3 className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink">
            <Sparkles className="h-4 w-4 text-amber-500" />
            <span>Top 3 Spieler in Kinderthemen</span>
          </h3>
          {!stats.top_kids_players || stats.top_kids_players.length === 0 ? (
            <EmptyRow text="Noch keine Kinderthemen gespielt." />
          ) : (
            <div className="space-y-2">
              {stats.top_kids_players.map((p, i) => (
                <div
                  key={p.user_id}
                  className="flex items-center gap-2.5 rounded-xl border border-borderline bg-canvas/70 px-3 py-2"
                >
                  <RankBadge index={i} />
                  <div className="min-w-0 flex-1">
                    <div className="truncate text-sm font-bold text-ink">{p.name}</div>
                    <div className="text-[11px] text-ink-muted">
                      {formatGermanNumber(p.total_points)} Pkt. ·{' '}
                      {String(p.accuracy_pct).replace('.', ',')} % richtig
                    </div>
                  </div>
                  <div className="shrink-0 text-right">
                    <div className="text-sm font-extrabold tabular-nums text-amber-600 dark:text-amber-300">
                      {formatGermanNumber(p.total_answers)}
                    </div>
                    <div className="text-[10px] text-ink-subtle">Fragen</div>
                  </div>
                </div>
              ))}
            </div>
          )}
        </section>
      </div>

      {/* Top 3 Secondary Grid */}
      <div className="grid grid-cols-1 gap-3 sm:grid-cols-2 lg:grid-cols-4">
        {/* Top 3 Duell-Themenwahl */}
        <section className="card space-y-2.5 p-4">
          <h3 className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink">
            <Swords className="h-4 w-4 text-brand" />
            <span>Top 3 Duell-Themen</span>
          </h3>
          {stats.top_duel_topics.length === 0 ? (
            <EmptyRow text="Noch keine Duell-Runden." />
          ) : (
            <div className="space-y-1.5">
              {stats.top_duel_topics.map((t, i) => (
                <div
                  key={t.topic_id}
                  className="flex items-center justify-between gap-2 rounded-lg border border-borderline bg-canvas/60 px-2.5 py-2 text-xs"
                >
                  <span className="truncate font-semibold text-ink">
                    {MEDALS[i]} {t.topic_name}
                  </span>
                  <span className="shrink-0 font-bold tabular-nums text-brand-dark">
                    {t.picks_count}×
                  </span>
                </div>
              ))}
            </div>
          )}
        </section>

        {/* Top 3 Trefferquote */}
        <section className="card space-y-2.5 p-4">
          <h3 className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink">
            <Target className="h-4 w-4 text-correct" />
            <span>Top 3 Trefferquote</span>
          </h3>
          {stats.top_accuracy_players.length === 0 ? (
            <EmptyRow text="Mind. 20 Antworten nötig." />
          ) : (
            <div className="space-y-1.5">
              {stats.top_accuracy_players.map((p, i) => (
                <div
                  key={p.user_id}
                  className="flex items-center justify-between gap-2 rounded-lg border border-borderline bg-canvas/60 px-2.5 py-2 text-xs"
                >
                  <div className="min-w-0">
                    <div className="truncate font-semibold text-ink">
                      {MEDALS[i]} {p.name}
                    </div>
                    <div className="text-[10px] text-ink-subtle">
                      {p.correct_answers}/{p.total_answers} richtig
                    </div>
                  </div>
                  <span className="shrink-0 font-bold tabular-nums text-correct">
                    {String(p.accuracy_pct).replace('.', ',')} %
                  </span>
                </div>
              ))}
            </div>
          )}
        </section>

        {/* Top 3 Meiste Herzen */}
        <section className="card space-y-2.5 p-4">
          <h3 className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink">
            <Heart className="h-4 w-4 text-rose-500" />
            <span>Top 3 Herzen erhalten</span>
          </h3>
          {stats.top_hearts_received.length === 0 ? (
            <EmptyRow text="Noch keine Herzen versendet." />
          ) : (
            <div className="space-y-1.5">
              {stats.top_hearts_received.map((p, i) => (
                <div
                  key={p.user_id}
                  className="flex items-center justify-between gap-2 rounded-lg border border-borderline bg-canvas/60 px-2.5 py-2 text-xs"
                >
                  <span className="truncate font-semibold text-ink">
                    {MEDALS[i]} {p.name}
                  </span>
                  <span className="shrink-0 font-bold tabular-nums text-rose-600 dark:text-rose-400">
                    {p.hearts_count} ❤️
                  </span>
                </div>
              ))}
            </div>
          )}
          <div className="pt-0.5 text-[10px] text-ink-subtle">
            Gesamt versendet: {formatGermanNumber(ov.total_hearts)}
          </div>
        </section>

        {/* Top Joker- & Periodensieger */}
        <section className="card space-y-2.5 p-4">
          <h3 className="flex items-center gap-2 text-xs font-bold uppercase tracking-wide text-ink">
            <Timer className="h-4 w-4 text-violet-600" />
            <span>Top Joker-Sieger</span>
          </h3>
          {stats.top_joker_winners.length === 0 ? (
            <EmptyRow text="Noch keine Periodensieger vergeben." />
          ) : (
            <div className="space-y-1.5">
              {stats.top_joker_winners.map((p, i) => {
                const totalWins =
                  (p.jokers_won ?? 0) +
                  (p.weekly_wins ?? 0) +
                  (p.monthly_wins ?? 0) +
                  (p.yearly_wins ?? 0);
                return (
                  <div
                    key={p.user_id}
                    className="flex items-center justify-between gap-2 rounded-lg border border-borderline bg-canvas/60 px-2.5 py-2 text-xs"
                  >
                    <div className="min-w-0">
                      <div className="truncate font-semibold text-ink">
                        {MEDALS[i] ?? `${i + 1}.`} {p.name}
                      </div>
                      <div className="text-[10px] text-ink-subtle tabular-nums">
                        T {p.jokers_won} · W {p.weekly_wins ?? 0} · M {p.monthly_wins ?? 0} · J{' '}
                        {p.yearly_wins ?? 0}
                      </div>
                      <div className="text-[9.5px] text-ink-subtle tabular-nums">
                        Vorrat: Z {p.current_jokers} · T {p.swap_jokers ?? 0} · D{' '}
                        {p.double_jokers ?? 0}
                      </div>
                    </div>
                    <span className="shrink-0 font-bold tabular-nums text-violet-700 dark:text-violet-300">
                      {totalWins}×
                    </span>
                  </div>
                );
              })}
            </div>
          )}
        </section>
      </div>

      {/* Mode Breakdown */}
      <section className="card space-y-3 p-4">
        <div className="flex flex-wrap items-baseline justify-between gap-x-3 gap-y-1">
          <h3 className="text-xs font-bold uppercase tracking-wide text-ink">
            Verteilung nach Spielmodus
          </h3>
          <span className="shrink-0 whitespace-nowrap text-[11px] tabular-nums text-ink-subtle">
            {formatGermanNumber(totalModeAnswers)} Antworten gesamt
          </span>
        </div>
        {totalModeAnswers > 0 && (
          <div className="flex h-3 w-full overflow-hidden rounded-full bg-surface">
            {modes.map((m) => {
              const pct = (m.value / totalModeAnswers) * 100;
              if (pct <= 0) return null;
              return (
                <div
                  key={m.key}
                  className={`${m.color} h-full transition-all`}
                  style={{ width: `${pct}%` }}
                  title={`${m.label}: ${formatGermanNumber(m.value)} (${pct.toFixed(1).replace('.', ',')} %)`}
                />
              );
            })}
          </div>
        )}
        <div className="grid grid-cols-2 gap-2.5 sm:grid-cols-4">
          {modes.map((m) => {
            const pct = totalModeAnswers > 0 ? ((m.value / totalModeAnswers) * 100).toFixed(1) : '0.0';
            return (
              <div
                key={m.key}
                className="flex flex-col gap-1 rounded-xl border border-borderline bg-canvas/50 px-3 py-2.5"
              >
                <span className="flex items-center gap-1.5 text-xs font-medium text-ink-muted">
                  <span className={`h-2.5 w-2.5 shrink-0 rounded-full ${m.color}`} />
                  <span className="truncate">{m.label}</span>
                </span>
                <div className="flex items-baseline gap-1.5">
                  <span className="text-base font-extrabold tabular-nums text-ink">
                    {formatGermanNumber(m.value)}
                  </span>
                  <span className="whitespace-nowrap text-[11px] tabular-nums text-ink-subtle">
                    ({pct.replace('.', ',')} %)
                  </span>
                </div>
              </div>
            );
          })}
        </div>
      </section>
    </div>
  );
};
