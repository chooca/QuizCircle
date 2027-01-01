import React, { useEffect, useState } from 'react';
import { X, Swords, Heart, Trophy, Sparkles, Scale, Loader2 } from 'lucide-react';
import { api } from '../lib/api';
import { formatGermanDate, formatGermanNumber } from '../lib/scoring';
import { BotBadge, isBotName } from './BotBadge';
import { PlayerAvatar } from './PlayerAvatar';
import { ChampionCrown } from './ChampionCrown';
import { useAvatars } from '../lib/avatarStore';
import type { HeadToHeadStats } from '../types';

interface HeadToHeadModalProps {
  currentUserId: string;
  opponentId: string;
  opponentName: string;
  onClose: () => void;
  onChallenge: (opponentId: string, opponentName: string) => void;
  onSendHeart: (opponentId: string, opponentName: string) => void;
}

export const HeadToHeadModal: React.FC<HeadToHeadModalProps> = ({
  currentUserId,
  opponentId,
  opponentName,
  onClose,
  onChallenge,
  onSendHeart,
}) => {
  const [stats, setStats] = useState<HeadToHeadStats | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const { getAvatarKey } = useAvatars();

  useEffect(() => {
    let active = true;
    setLoading(true);
    setError(null);
    api
      .getHeadToHead(currentUserId, opponentId)
      .then((res) => {
        if (!active) return;
        setStats(res);
      })
      .catch((err) => {
        if (!active) return;
        setError(err instanceof Error ? err.message : 'Direktbilanz konnte nicht geladen werden.');
      })
      .finally(() => {
        if (active) setLoading(false);
      });
    return () => {
      active = false;
    };
  }, [currentUserId, opponentId]);

  const displayName = stats?.opponent_name ?? opponentName;
  const showBot = Boolean(stats?.opponent_is_bot || isBotName(displayName));

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/50 p-4 backdrop-blur-sm"
      role="dialog"
      aria-modal="true"
      aria-labelledby="h2h-modal-title"
      onClick={(e) => {
        if (e.target === e.currentTarget) onClose();
      }}
    >
      <div className="w-full max-w-md overflow-hidden rounded-2xl border border-borderline bg-white shadow-xl animate-fade-in dark:bg-slate-900">
        {/* Header */}
        <div className="flex items-start justify-between gap-3 border-b border-borderline px-5 py-4">
          <div className="flex min-w-0 items-center gap-2.5">
            <PlayerAvatar
              avatarKey={getAvatarKey(opponentId, displayName)}
              seed={opponentId || displayName}
              name={displayName}
              size={42}
              className="shadow-sm"
            />
            <div className="min-w-0">
              <h2
                id="h2h-modal-title"
                className="flex flex-wrap items-center gap-1.5 text-base font-extrabold text-ink"
              >
                <Swords className="h-4 w-4 text-brand" />
                <span className="truncate">Kopf-an-Kopf</span>
              </h2>
              <div className="flex flex-wrap items-center gap-1 text-xs text-ink-muted">
                <span>Du vs.</span>
                <strong className="truncate text-ink">{displayName}</strong>
                <ChampionCrown userId={opponentId} name={displayName} compact />
                {showBot && <BotBadge compact />}
              </div>
            </div>
          </div>
          <button
            type="button"
            onClick={onClose}
            className="rounded-lg p-1.5 text-ink-subtle transition-colors hover:bg-slate-100 hover:text-ink dark:hover:bg-slate-800"
            aria-label="Schließen"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        {/* Body */}
        <div className="space-y-3.5 p-5">
          {loading ? (
            <div className="flex items-center justify-center gap-2 py-8 text-xs text-ink-muted">
              <Loader2 className="h-4 w-4 animate-spin text-brand" />
              <span>Lade Direktbilanz…</span>
            </div>
          ) : error ? (
            <div className="rounded-xl border border-red-200 bg-wrong-soft px-3.5 py-2.5 text-xs text-wrong">
              {error}
            </div>
          ) : stats ? (
            <>
              {/* Direktbilanz Hero */}
              <div className="rounded-2xl border border-brand/25 bg-gradient-to-br from-brand-soft/60 via-white to-slate-50 p-4 text-center dark:border-brand/35 dark:from-brand/15 dark:via-slate-900 dark:to-slate-800/70">
                <div className="text-[10px] font-bold uppercase tracking-wider text-ink-subtle">
                  Direktbilanz ({stats.total_duels}{' '}
                  {stats.total_duels === 1 ? 'abgeschlossenes Duell' : 'abgeschlossene Duelle'})
                </div>
                <div className="mt-2 flex items-center justify-center gap-4">
                  <div className="min-w-[64px]">
                    <div className="text-xs font-semibold text-ink-muted">Du</div>
                    <div
                      className={`text-3xl font-extrabold tabular-nums ${
                        stats.my_wins > stats.opp_wins
                          ? 'text-correct'
                          : stats.my_wins < stats.opp_wins
                          ? 'text-ink'
                          : 'text-ink'
                      }`}
                    >
                      {stats.my_wins}
                    </div>
                  </div>
                  <div className="text-2xl font-bold text-slate-300 dark:text-slate-600">:</div>
                  <div className="min-w-[64px]">
                    <div className="flex max-w-[130px] items-center justify-center gap-1 text-xs font-semibold text-ink-muted">
                      <span className="truncate">{displayName}</span>
                      <ChampionCrown userId={opponentId} name={displayName} compact />
                    </div>
                    <div
                      className={`text-3xl font-extrabold tabular-nums ${
                        stats.opp_wins > stats.my_wins ? 'text-wrong' : 'text-ink'
                      }`}
                    >
                      {stats.opp_wins}
                    </div>
                  </div>
                </div>

                <div className="mt-2.5 flex flex-wrap items-center justify-center gap-1.5 text-[11px]">
                  <span className="inline-flex items-center gap-1 rounded-full border border-borderline bg-white/85 px-2 py-0.5 font-semibold text-ink-muted dark:bg-slate-800">
                    <Scale className="h-3 w-3 text-brand" />
                    <span>
                      {stats.draws} {stats.draws === 1 ? 'Unentschieden' : 'Unentschieden'}
                    </span>
                  </span>
                  {stats.active_duels_count > 0 && (
                    <span className="rounded-full bg-amber-100 px-2 py-0.5 font-semibold text-amber-800 dark:bg-amber-900/50 dark:text-amber-200">
                      {stats.active_duels_count}{' '}
                      {stats.active_duels_count === 1 ? 'laufendes Duell' : 'laufende Duelle'}
                    </span>
                  )}
                </div>
              </div>

              {stats.total_duels === 0 ? (
                <p className="rounded-xl border border-borderline bg-canvas/55 px-3.5 py-3 text-center text-xs text-ink-muted">
                  Ihr habt noch kein abgeschlossenes Duell gegeneinander gespielt. Starte jetzt das
                  erste!
                </p>
              ) : (
                <div className="grid grid-cols-1 gap-2.5 sm:grid-cols-2">
                  {/* Knappstes Ergebnis */}
                  <div className="rounded-xl border border-borderline bg-canvas/55 p-3">
                    <div className="flex items-center gap-1.5 text-[10px] font-bold uppercase tracking-wide text-ink-subtle">
                      <Trophy className="h-3.5 w-3.5 text-amber-500" />
                      <span>Knappstes Ergebnis</span>
                    </div>
                    {stats.closest_match ? (
                      <>
                        <div className="mt-1 text-base font-extrabold tabular-nums text-ink">
                          {formatGermanNumber(stats.closest_match.my_score)} :{' '}
                          {formatGermanNumber(stats.closest_match.opp_score)}
                        </div>
                        <div className="mt-0.5 text-[11px] text-ink-muted">
                          {stats.closest_match.diff === 0
                            ? 'Exakter Gleichstand'
                            : `Differenz: ${formatGermanNumber(stats.closest_match.diff)} P.`}{' '}
                          • {formatGermanDate(stats.closest_match.played_at)}
                        </div>
                      </>
                    ) : (
                      <div className="mt-1 text-xs text-ink-subtle">–</div>
                    )}
                  </div>

                  {/* Gemeinsames Lieblingsthema */}
                  <div className="rounded-xl border border-borderline bg-canvas/55 p-3">
                    <div className="flex items-center gap-1.5 text-[10px] font-bold uppercase tracking-wide text-ink-subtle">
                      <Sparkles className="h-3.5 w-3.5 text-brand" />
                      <span>Lieblingsthema</span>
                    </div>
                    {stats.favorite_topic ? (
                      <>
                        <div className="mt-1 truncate text-sm font-extrabold text-ink">
                          {stats.favorite_topic.name}
                        </div>
                        <div className="mt-0.5 text-[11px] text-ink-muted">
                          {stats.favorite_topic.count}× gemeinsam gespielt
                        </div>
                      </>
                    ) : (
                      <div className="mt-1 text-xs text-ink-subtle">Noch kein Thema erfasst</div>
                    )}
                  </div>
                </div>
              )}
            </>
          ) : null}

          {/* Schnellbuttons */}
          <div className="grid grid-cols-1 gap-2 pt-1 sm:grid-cols-2">
            <button
              type="button"
              onClick={() => {
                onClose();
                onChallenge(opponentId, displayName);
              }}
              className="btn-primary w-full py-2.5 text-xs"
            >
              <Swords className="h-4 w-4" />
              <span>Herausfordern</span>
            </button>
            <button
              type="button"
              onClick={() => {
                onClose();
                onSendHeart(opponentId, displayName);
              }}
              className="inline-flex w-full items-center justify-center gap-2 rounded-xl border border-rose-200 bg-rose-50 px-4 py-2.5 text-xs font-semibold text-rose-600 transition-colors hover:bg-rose-100 dark:border-rose-500/40 dark:bg-rose-950/40 dark:text-rose-300 dark:hover:bg-rose-950/60"
            >
              <Heart className="h-4 w-4" />
              <span>Herz senden</span>
            </button>
          </div>
        </div>
      </div>
    </div>
  );
};
