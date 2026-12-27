import React, { useCallback, useEffect, useState } from 'react';
import {
  Swords,
  Plus,
  Play,
  RefreshCw,
  CheckCircle2,
  XCircle,
  Trophy,
  Clock,
  ArrowLeft,
  Info,
  Flag,
  AlertTriangle,
  Undo2,
  Check,
  X,
} from 'lucide-react';
import { APP_CONFIG } from '../config';
import { api } from '../lib/api';
import { formatGermanNumber } from '../lib/scoring';
import { TopicPicker } from '../components/TopicPicker';
import { QuizEngine } from '../components/QuizEngine';
import type {
  Duel,
  DuelRoundAnswer,
  DuelRoundStartPayload,
  PlayerProfile,
  PublicPlayer,
  RecordedAnswer,
  Topic,
} from '../types';

interface DuelsViewProps {
  player: PlayerProfile;
  onDuelsChanged?: (turnCount: number) => void;
}

type DuelViewMode = 'list' | 'new' | 'pick_topic' | 'playing' | 'round_summary';

export const DuelsView: React.FC<DuelsViewProps> = ({ player, onDuelsChanged }) => {
  const [mode, setMode] = useState<DuelViewMode>('list');
  const [duels, setDuels] = useState<Duel[]>([]);
  const [players, setPlayers] = useState<PublicPlayer[]>([]);
  const [topics, setTopics] = useState<Topic[]>([]);
  const [loading, setLoading] = useState(true);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [notice, setNotice] = useState<string | null>(null);

  const [activeDuel, setActiveDuel] = useState<Duel | null>(null);
  const [forfeitTarget, setForfeitTarget] = useState<Duel | null>(null);
  const [roundPayload, setRoundPayload] = useState<DuelRoundStartPayload | null>(null);
  const [lastRoundResult, setLastRoundResult] = useState<{
    roundPoints: number;
    results: DuelRoundAnswer[];
    status: 'active' | 'completed';
    winnerId: string | null;
    challengerScore: number;
    opponentScore: number;
  } | null>(null);

  const loadData = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      const [duelList, playerList, topicList] = await Promise.all([
        api.listUserDuels(player.id),
        api.listPlayersPublic(),
        api.getTopics(),
      ]);
      setDuels(duelList);
      setPlayers(playerList.filter((p) => p.id !== player.id));
      setTopics(topicList);
      const badgeCount = duelList.filter(
        (d) =>
          (d.status === 'active' && d.current_turn_user_id === player.id) ||
          (d.status === 'pending' && d.opponent_id === player.id)
      ).length;
      onDuelsChanged?.(badgeCount);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Duelle konnten nicht geladen werden.');
    } finally {
      setLoading(false);
    }
  }, [player.id, onDuelsChanged]);

  useEffect(() => {
    void loadData();
  }, [loadData]);

  const handleCreateDuel = async (opponentId: string) => {
    setBusy(true);
    setError(null);
    setNotice(null);
    try {
      await api.createDuel(player.id, opponentId);
      setNotice('Duell-Aufforderung gesendet! Sobald dein Gegner annimmt, kannst du loslegen.');
      await loadData();
      setMode('list');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Duell konnte nicht erstellt werden.');
    } finally {
      setBusy(false);
    }
  };

  const handleAcceptDuel = async (duelId: string) => {
    setBusy(true);
    setError(null);
    setNotice(null);
    try {
      await api.acceptDuel(duelId, player.id);
      setNotice('Duell angenommen! Dein Gegner startet nun die erste Runde.');
      await loadData();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Duell konnte nicht angenommen werden.');
    } finally {
      setBusy(false);
    }
  };

  const handleWithdrawDuel = async (duel: Duel, isDecline: boolean) => {
    setBusy(true);
    setError(null);
    setNotice(null);
    try {
      await api.withdrawDuel(duel.id, player.id);
      setNotice(
        isDecline
          ? 'Duell-Aufforderung abgelehnt.'
          : 'Duell-Aufforderung wurde zurückgezogen.'
      );
      await loadData();
    } catch (err) {
      setError(
        err instanceof Error
          ? err.message
          : 'Aufforderung konnte nicht zurückgezogen werden.'
      );
    } finally {
      setBusy(false);
    }
  };

  const handleConfirmForfeit = async () => {
    if (!forfeitTarget) return;
    setBusy(true);
    setError(null);
    setNotice(null);
    try {
      const res = await api.forfeitDuel(forfeitTarget.id, player.id);
      setForfeitTarget(null);
      setNotice(
        res.lost_points > 0
          ? `Duell aufgegeben. Deine ${formatGermanNumber(res.lost_points)} Punkte aus diesem Duell wurden abgezogen.`
          : 'Duell aufgegeben.'
      );
      await loadData();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Duell konnte nicht aufgegeben werden.');
    } finally {
      setBusy(false);
    }
  };

  const handlePlayTurn = async (duel: Duel) => {
    setError(null);
    setNotice(null);
    setActiveDuel(duel);
    const existingRound = (duel.rounds_json ?? []).find(
      (r) => r.round_number === duel.current_round
    );

    if (existingRound) {
      setBusy(true);
      try {
        const payload = await api.startDuelRound(duel.id, player.id, existingRound.topic_id);
        setRoundPayload(payload);
        setMode('playing');
      } catch (err) {
        setError(err instanceof Error ? err.message : 'Runde konnte nicht geladen werden.');
      } finally {
        setBusy(false);
      }
    } else {
      setMode('pick_topic');
    }
  };

  const handleTopicChosen = async (topicId: string | null) => {
    if (!activeDuel) return;
    setBusy(true);
    setError(null);
    try {
      const payload = await api.startDuelRound(activeDuel.id, player.id, topicId);
      setRoundPayload(payload);
      setMode('playing');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Runde konnte nicht gestartet werden.');
    } finally {
      setBusy(false);
    }
  };

  const handleRoundComplete = async (answers: RecordedAnswer[]) => {
    if (!activeDuel || !roundPayload) return;
    setError(null);
    const res = await api.submitDuelRound(
      activeDuel.id,
      player.id,
      roundPayload.round_number,
      answers.map((a) => ({
        question_id: a.question_id,
        selected_option: a.selected_option,
        elapsed_ms: a.elapsed_ms,
      }))
    );
    setLastRoundResult({
      roundPoints: res.round_points,
      results: res.results,
      status: res.status,
      winnerId: res.winner_id,
      challengerScore: res.challenger_score,
      opponentScore: res.opponent_score,
    });
    setMode('round_summary');
    void loadData();
  };

  if (mode === 'playing' && roundPayload) {
    return (
      <QuizEngine
        userId={player.id}
        questions={roundPayload.questions}
        mode={roundPayload.mode}
        topicId={roundPayload.topic_id}
        topicLabel={`Runde ${roundPayload.round_number}/4 • ${roundPayload.topic_name}`}
        poolReset={roundPayload.pool_reset}
        submitPerQuestion={false}
        onComplete={handleRoundComplete}
        onCancel={() => {
          setRoundPayload(null);
          setMode('list');
        }}
      />
    );
  }

  if (mode === 'round_summary' && lastRoundResult && activeDuel && roundPayload) {
    const isCompleted = lastRoundResult.status === 'completed';
    const isWinner = lastRoundResult.winnerId === player.id;
    const isDraw = isCompleted && lastRoundResult.winnerId === null;

    return (
      <div className="mx-auto max-w-lg space-y-4 animate-fade-in">
        <div className="card p-6 text-center">
          <div
            className={`mx-auto mb-3 flex h-14 w-14 items-center justify-center rounded-2xl ${
              isCompleted && isWinner
                ? 'bg-amber-100 text-amber-700'
                : 'bg-brand-soft text-brand-dark'
            }`}
          >
            {isCompleted ? <Trophy className="h-7 w-7" /> : <CheckCircle2 className="h-7 w-7" />}
          </div>
          <h1 className="text-xl font-extrabold text-ink">
            {isCompleted
              ? isWinner
                ? 'Duell gewonnen! (+25 Bonus)'
                : isDraw
                ? 'Unentschieden!'
                : 'Duell beendet'
              : `Runde ${roundPayload.round_number} gespielt!`}
          </h1>
          <p className="mt-1 text-sm text-ink-muted">
            Du hast in dieser Runde{' '}
            <strong className="text-ink">+{lastRoundResult.roundPoints} Punkte</strong> geholt.
          </p>

          <div className="mt-5 rounded-xl border border-slate-200 bg-slate-50 p-4">
            <div className="text-xs font-semibold uppercase tracking-wide text-ink-subtle">
              Aktueller Gesamtstand
            </div>
            <div className="mt-2 flex items-center justify-center gap-6 text-lg font-extrabold">
              <div className="text-center">
                <div className="text-xs font-medium text-ink-muted">{activeDuel.challenger_name}</div>
                <div className="tabular-nums text-ink">
                  {formatGermanNumber(lastRoundResult.challengerScore)}
                </div>
              </div>
              <span className="text-slate-300">:</span>
              <div className="text-center">
                <div className="text-xs font-medium text-ink-muted">{activeDuel.opponent_name}</div>
                <div className="tabular-nums text-ink">
                  {formatGermanNumber(lastRoundResult.opponentScore)}
                </div>
              </div>
            </div>
          </div>

          <div className="mt-5 space-y-2 text-left">
            {lastRoundResult.results.map((r, i) => (
              <div
                key={r.question_id}
                className="rounded-xl border border-slate-200 bg-white p-3 text-xs"
              >
                <div className="flex items-center justify-between gap-2">
                  <div className="flex items-center gap-2 font-semibold">
                    {r.is_correct ? (
                      <CheckCircle2 className="h-4 w-4 text-correct" />
                    ) : (
                      <XCircle className="h-4 w-4 text-wrong" />
                    )}
                    <span>
                      Frage {i + 1}:{' '}
                      {r.is_correct
                        ? 'Richtig'
                        : `Falsch (Lösung: ${r.correct_option})`}
                    </span>
                  </div>
                  <span className="font-bold tabular-nums text-ink">+{r.points_earned} P.</span>
                </div>
                {r.explanation && (
                  <p className="mt-1.5 flex items-start gap-1.5 text-ink-muted">
                    <Info className="mt-0.5 h-3.5 w-3.5 shrink-0" />
                    <span>{r.explanation}</span>
                  </p>
                )}
              </div>
            ))}
          </div>

          <button
            type="button"
            onClick={() => {
              setRoundPayload(null);
              setLastRoundResult(null);
              setMode('list');
            }}
            className="btn-primary mt-6 w-full"
          >
            Zurück zu den Duellen
          </button>
        </div>
      </div>
    );
  }

  if (mode === 'pick_topic' && activeDuel) {
    return (
      <div className="space-y-4 animate-fade-in">
        <button
          type="button"
          onClick={() => setMode('list')}
          className="btn-ghost px-2 py-1.5 text-xs"
        >
          <ArrowLeft className="h-4 w-4" />
          <span>Zurück</span>
        </button>

        {error && (
          <div className="rounded-xl border border-red-200 bg-wrong-soft px-4 py-3 text-sm text-wrong">
            {error}
          </div>
        )}

        <TopicPicker
          topics={topics}
          minQuestions={APP_CONFIG.duelQuestionsPerRound}
          title={`Thema für Runde ${activeDuel.current_round} wählen`}
          subtitle="Dein Gegner erhält im Anschluss exakt dieselben 3 Fragen."
          disabled={busy}
          onSelect={(topicId) => void handleTopicChosen(topicId)}
        />
      </div>
    );
  }

  if (mode === 'new') {
    return (
      <div className="space-y-4 animate-fade-in">
        <div className="flex items-center gap-2">
          <button
            type="button"
            onClick={() => setMode('list')}
            className="btn-ghost px-2 py-1.5"
          >
            <ArrowLeft className="h-4 w-4" />
          </button>
          <div>
            <h1 className="text-xl font-extrabold text-ink">Neues Duell starten</h1>
            <p className="text-xs text-ink-muted">Wähle einen Mitspieler aus deiner Gruppe.</p>
          </div>
        </div>

        {error && (
          <div className="rounded-xl border border-red-200 bg-wrong-soft px-4 py-3 text-sm text-wrong">
            {error}
          </div>
        )}

        {players.length === 0 ? (
          <div className="card p-8 text-center text-sm text-ink-muted">
            Es sind bisher noch keine weiteren Spieler in der Gruppe registriert. Lade
            Familie oder Freunde mit dem Gruppen-Zugangscode ein!
          </div>
        ) : (
          <div className="grid grid-cols-1 gap-2.5 sm:grid-cols-2">
            {players.map((p) => (
              <button
                key={p.id}
                type="button"
                disabled={busy}
                onClick={() => void handleCreateDuel(p.id)}
                className="card flex items-center justify-between gap-3 p-4 text-left transition-colors hover:border-brand hover:bg-brand-soft/15 disabled:opacity-50"
              >
                <span className="font-semibold text-ink">{p.name}</span>
                <span className="inline-flex items-center gap-1 rounded-lg bg-slate-100 px-2.5 py-1 text-xs font-semibold text-ink">
                  <Swords className="h-3.5 w-3.5" />
                  Herausfordern
                </span>
              </button>
            ))}
          </div>
        )}
      </div>
    );
  }

  const pendingDuels = duels.filter((d) => d.status === 'pending');
  const activeDuels = duels.filter((d) => d.status === 'active');
  const finishedDuels = duels.filter(
    (d) => d.status === 'completed' || d.status === 'aborted'
  );

  const forfeitIsChallenger = forfeitTarget?.challenger_id === player.id;
  const forfeitOpponentName = forfeitTarget
    ? forfeitIsChallenger
      ? forfeitTarget.opponent_name
      : forfeitTarget.challenger_name
    : '';
  const forfeitMyScore = forfeitTarget
    ? forfeitIsChallenger
      ? forfeitTarget.challenger_score
      : forfeitTarget.opponent_score
    : 0;
  const forfeitOppScore = forfeitTarget
    ? forfeitIsChallenger
      ? forfeitTarget.opponent_score
      : forfeitTarget.challenger_score
    : 0;

  return (
    <div className="space-y-5 animate-fade-in">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <h1 className="text-xl font-extrabold text-ink">Quizduell (1 vs. 1)</h1>
          <p className="text-xs text-ink-muted">
            4 Runden à 3 Fragen • +25 Bonuspunkte für den Gesamtsieg
          </p>
        </div>
        <div className="flex items-center gap-2">
          <button
            type="button"
            onClick={() => void loadData()}
            className="btn-secondary px-3 py-2 text-xs"
            disabled={loading}
          >
            <RefreshCw className={`h-3.5 w-3.5 ${loading ? 'animate-spin' : ''}`} />
          </button>
          <button
            type="button"
            onClick={() => setMode('new')}
            className="btn-primary px-4 py-2 text-xs"
          >
            <Plus className="h-4 w-4" />
            <span>Neues Duell</span>
          </button>
        </div>
      </div>

      {error && (
        <div className="rounded-xl border border-red-200 bg-wrong-soft px-4 py-3 text-sm text-wrong">
          {error}
        </div>
      )}
      {notice && (
        <div className="flex items-center gap-2 rounded-xl border border-emerald-200 bg-correct-soft px-4 py-3 text-sm font-medium text-correct">
          <Check className="h-4 w-4 shrink-0" />
          <span>{notice}</span>
        </div>
      )}

      {loading ? (
        <div className="card p-8 text-center text-sm text-ink-subtle">Lade Duelle…</div>
      ) : duels.length === 0 ? (
        <div className="card p-10 text-center">
          <Swords className="mx-auto mb-2 h-8 w-8 text-slate-300" />
          <p className="text-sm font-medium text-ink-muted">
            Noch keine Duelle vorhanden. Fordere jetzt jemanden aus der Gruppe heraus!
          </p>
        </div>
      ) : (
        <div className="space-y-6">
          {/* Pending Challenges */}
          {pendingDuels.length > 0 && (
            <section className="space-y-2.5">
              <h2 className="text-xs font-bold uppercase tracking-wide text-ink-subtle">
                Offene Duell-Aufforderungen ({pendingDuels.length})
              </h2>
              {pendingDuels.map((duel) => {
                const isChallenger = duel.challenger_id === player.id;
                const opponentName = isChallenger ? duel.opponent_name : duel.challenger_name;

                return (
                  <div key={duel.id} className="card border-amber-200/80 bg-amber-50/30 p-4">
                    <div className="flex flex-wrap items-center justify-between gap-3">
                      <div>
                        <div className="flex flex-wrap items-center gap-2">
                          <span className="font-bold text-ink">
                            {isChallenger
                              ? `Herausforderung an ${opponentName}`
                              : `Herausforderung von ${opponentName}`}
                          </span>
                          <span className="rounded-full bg-amberwarm-soft px-2 py-0.5 text-[11px] font-semibold text-amberwarm">
                            {isChallenger ? 'Wartet auf Annahme' : 'Neu'}
                          </span>
                        </div>
                        <p className="mt-1 text-xs text-ink-muted">
                          {isChallenger
                            ? 'Du kannst die Aufforderung zurückziehen, solange sie noch nicht angenommen wurde.'
                            : 'Nimm das Duell an, damit die erste Runde starten kann.'}
                        </p>
                      </div>

                      <div className="flex flex-wrap items-center gap-2">
                        {isChallenger ? (
                          <button
                            type="button"
                            disabled={busy}
                            onClick={() => void handleWithdrawDuel(duel, false)}
                            className="btn-danger px-3 py-2 text-xs"
                          >
                            <Undo2 className="h-3.5 w-3.5" />
                            <span>Zurückziehen</span>
                          </button>
                        ) : (
                          <>
                            <button
                              type="button"
                              disabled={busy}
                              onClick={() => void handleWithdrawDuel(duel, true)}
                              className="btn-secondary px-3 py-2 text-xs"
                            >
                              <X className="h-3.5 w-3.5" />
                              <span>Ablehnen</span>
                            </button>
                            <button
                              type="button"
                              disabled={busy}
                              onClick={() => void handleAcceptDuel(duel.id)}
                              className="btn-primary px-3.5 py-2 text-xs"
                            >
                              <Check className="h-3.5 w-3.5" />
                              <span>Annehmen</span>
                            </button>
                          </>
                        )}
                      </div>
                    </div>
                  </div>
                );
              })}
            </section>
          )}

          {/* Active Duels */}
          {activeDuels.length > 0 && (
            <section className="space-y-2.5">
              <h2 className="text-xs font-bold uppercase tracking-wide text-ink-subtle">
                Laufende Duelle ({activeDuels.length})
              </h2>
              {activeDuels.map((duel) => {
                const isChallenger = duel.challenger_id === player.id;
                const opponentName = isChallenger ? duel.opponent_name : duel.challenger_name;
                const myScore = isChallenger ? duel.challenger_score : duel.opponent_score;
                const oppScore = isChallenger ? duel.opponent_score : duel.challenger_score;
                const isMyTurn = duel.current_turn_user_id === player.id;

                return (
                  <div key={duel.id} className="card p-4">
                    <div className="flex flex-wrap items-center justify-between gap-3">
                      <div>
                        <div className="flex items-center gap-2">
                          <span className="font-bold text-ink">vs. {opponentName}</span>
                          <span
                            className={`rounded-full px-2 py-0.5 text-[11px] font-semibold ${
                              isMyTurn
                                ? 'bg-brand-soft text-brand-dark'
                                : 'bg-slate-100 text-ink-subtle'
                            }`}
                          >
                            {isMyTurn ? 'Du bist dran' : 'Wartet auf Gegner'}
                          </span>
                        </div>
                        <div className="mt-1 flex items-center gap-3 text-xs text-ink-muted">
                          <span>Runde {duel.current_round} von 4</span>
                          <span>•</span>
                          <span className="font-bold tabular-nums text-ink">
                            {myScore} : {oppScore}
                          </span>
                        </div>
                      </div>

                      <div className="flex flex-wrap items-center gap-2">
                        <button
                          type="button"
                          disabled={busy}
                          onClick={() => setForfeitTarget(duel)}
                          className="btn-ghost px-2.5 py-2 text-xs text-wrong hover:bg-red-50 hover:text-wrong"
                          title="Duell aufgeben"
                        >
                          <Flag className="h-3.5 w-3.5" />
                          <span>Aufgeben</span>
                        </button>

                        {isMyTurn ? (
                          <button
                            type="button"
                            disabled={busy}
                            onClick={() => void handlePlayTurn(duel)}
                            className="btn-primary px-4 py-2 text-xs"
                          >
                            <Play className="h-3.5 w-3.5" />
                            <span>Runde spielen</span>
                          </button>
                        ) : (
                          <span className="inline-flex items-center gap-1.5 text-xs font-medium text-ink-subtle">
                            <Clock className="h-4 w-4" />
                            {opponentName} ist am Zug
                          </span>
                        )}
                      </div>
                    </div>

                    {/* Round Status Dots */}
                    {(duel.rounds_json ?? []).length > 0 && (
                      <div className="mt-3 flex flex-wrap gap-2 border-t border-slate-100 pt-3">
                        {duel.rounds_json.map((r) => {
                          const myAns = isChallenger ? r.challenger_answers : r.opponent_answers;
                          return (
                            <div
                              key={r.round_number}
                              className="inline-flex items-center gap-1.5 rounded-lg bg-slate-50 px-2.5 py-1 text-[11px]"
                            >
                              <span className="font-semibold text-ink-subtle">R{r.round_number}:</span>
                              <span className="max-w-[90px] truncate text-ink-muted">
                                {r.topic_name}
                              </span>
                              {myAns ? (
                                <span className="flex items-center gap-0.5 pl-1">
                                  {myAns.map((a, idx) => (
                                    <span
                                      key={idx}
                                      className={`h-2 w-2 rounded-full ${
                                        a.is_correct ? 'bg-correct' : 'bg-wrong'
                                      }`}
                                    />
                                  ))}
                                </span>
                              ) : null}
                            </div>
                          );
                        })}
                      </div>
                    )}
                  </div>
                );
              })}
            </section>
          )}

          {/* Completed & Aborted Duels */}
          {finishedDuels.length > 0 && (
            <section className="space-y-2.5">
              <h2 className="text-xs font-bold uppercase tracking-wide text-ink-subtle">
                Abgeschlossene & aufgegebene Duelle ({finishedDuels.length})
              </h2>
              {finishedDuels.map((duel) => {
                const isChallenger = duel.challenger_id === player.id;
                const opponentName = isChallenger ? duel.opponent_name : duel.challenger_name;
                const myScore = isChallenger ? duel.challenger_score : duel.opponent_score;
                const oppScore = isChallenger ? duel.opponent_score : duel.challenger_score;
                const isAborted = duel.status === 'aborted';
                const iForfeited = isAborted && duel.forfeited_by === player.id;
                const won = !isAborted && myScore > oppScore;
                const draw = !isAborted && myScore === oppScore;

                return (
                  <div
                    key={duel.id}
                    className="card flex flex-wrap items-center justify-between gap-3 p-4 opacity-90"
                  >
                    <div>
                      <div className="font-semibold text-ink">vs. {opponentName}</div>
                      <div className="mt-0.5 text-xs text-ink-muted">
                        Endstand:{' '}
                        <strong className="tabular-nums text-ink">
                          {myScore} : {oppScore}
                        </strong>
                        {isAborted && (
                          <span className="ml-2 text-ink-subtle">
                            {iForfeited
                              ? '• Deine Duell-Punkte wurden abgezogen'
                              : `• ${duel.forfeited_by_name ?? opponentName} hat aufgegeben (deine Punkte bleiben)`}
                          </span>
                        )}
                      </div>
                    </div>
                    <span
                      className={`rounded-full px-2.5 py-1 text-xs font-bold ${
                        isAborted
                          ? iForfeited
                            ? 'bg-wrong-soft text-wrong'
                            : 'bg-slate-100 text-ink-muted'
                          : won
                          ? 'bg-correct-soft text-correct'
                          : draw
                          ? 'bg-slate-100 text-ink-muted'
                          : 'bg-wrong-soft text-wrong'
                      }`}
                    >
                      {isAborted
                        ? iForfeited
                          ? 'Aufgegeben'
                          : 'Vom Gegner abgebrochen'
                        : won
                        ? 'Gewonnen'
                        : draw
                        ? 'Unentschieden'
                        : 'Verloren'}
                    </span>
                  </div>
                );
              })}
            </section>
          )}
        </div>
      )}

      {/* Forfeit Warning Modal */}
      {forfeitTarget && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/45 p-4 backdrop-blur-[2px]"
          role="dialog"
          aria-modal="true"
          aria-labelledby="forfeit-modal-title"
        >
          <div className="card w-full max-w-md p-6 shadow-xl animate-fade-in">
            <div className="mb-3 flex h-11 w-11 items-center justify-center rounded-2xl bg-wrong-soft text-wrong">
              <AlertTriangle className="h-6 w-6" />
            </div>
            <h2 id="forfeit-modal-title" className="text-lg font-bold text-ink">
              Duell wirklich aufgeben?
            </h2>
            <p className="mt-2 text-sm leading-relaxed text-ink-muted">
              Achtung: Wenn du das Duell gegen{' '}
              <strong className="text-ink">{forfeitOpponentName}</strong> abbrichst bzw.
              aufgibst, gehen alle deine in diesem Duell bisher gesammelten Punkte (
              <strong className="text-wrong">
                {formatGermanNumber(forfeitMyScore)} Punkte
              </strong>
              ) unwiderruflich verloren und werden aus allen Highscore-Listen entfernt.
            </p>
            <div className="mt-3 rounded-xl border border-slate-200 bg-slate-50 p-3 text-xs text-ink-muted">
              Dein Gegenspieler <strong className="text-ink">{forfeitOpponentName}</strong>{' '}
              behält seine bisher gesammelten Punkte (
              <strong className="text-ink">
                {formatGermanNumber(forfeitOppScore)} Punkte
              </strong>
              ).
            </div>

            <div className="mt-6 flex flex-col-reverse gap-2 sm:flex-row sm:justify-end">
              <button
                type="button"
                disabled={busy}
                onClick={() => setForfeitTarget(null)}
                className="btn-secondary"
              >
                Weiterspielen
              </button>
              <button
                type="button"
                disabled={busy}
                onClick={() => void handleConfirmForfeit()}
                className="btn-danger px-4 py-2.5"
              >
                <Flag className="h-4 w-4" />
                <span>{busy ? 'Wird aufgegeben…' : 'Ja, Duell aufgeben'}</span>
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
};
