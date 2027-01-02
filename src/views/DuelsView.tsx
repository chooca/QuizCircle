import React, { useCallback, useEffect, useRef, useState } from 'react';
import { useLocation, useNavigate } from 'react-router-dom';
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
  BellRing,
  ArrowRight,
  MessageCircle,
  SlidersHorizontal,
  Shuffle,
  Zap,
  Heart,
  ChevronDown,
  ChevronUp,
  RotateCcw,
  FileDown,
  Users,
  Flame,
  Sparkles,
} from 'lucide-react';
import { APP_CONFIG } from '../config';
import { api } from '../lib/api';
import { downloadReviewPdf } from '../lib/reviewPdf';
import { DIFFICULTY_META, formatGermanDate, formatGermanNumber } from '../lib/scoring';
import {
  evaluatePersonalBest,
  getRoundFeedback,
  type PersonalBestResult,
} from '../lib/microFeedback';
import { TopicPicker } from '../components/TopicPicker';
import {
  DifficultyPicker,
  getDifficultyFilterLabel,
  type DifficultyChoice,
} from '../components/DifficultyPicker';
import { QuizEngine } from '../components/QuizEngine';
import { SendHeartModal } from '../components/SendHeartModal';
import { HeadToHeadModal } from '../components/HeadToHeadModal';
import { BotBadge, isBotName } from '../components/BotBadge';
import { PlayerAvatar } from '../components/PlayerAvatar';
import { ChampionCrown } from '../components/ChampionCrown';
import { useAvatars } from '../lib/avatarStore';
import { DuelReactionChips } from '../components/DuelReactionChips';
import type {
  AnswerOption,
  Duel,
  DuelFullReview,
  DuelModeKey,
  DuelReaction,
  DuelReactionKey,
  DuelRoundAnswer,
  DuelRoundStartPayload,
  PlayerProfile,
  PublicPlayer,
  QuizQuestion,
  RecordedAnswer,
  StreakInfo,
  Topic,
} from '../types';

function getDuelOptionLabel(q: QuizQuestion, opt: AnswerOption | null | undefined): string {
  if (!opt) return 'Keine Antwort (Zeit abgelaufen)';
  switch (opt) {
    case 'A':
      return `${opt}: ${q.option_a}`;
    case 'B':
      return `${opt}: ${q.option_b}`;
    case 'C':
      return `${opt}: ${q.option_c}`;
    case 'D':
      return `${opt}: ${q.option_d}`;
  }
}

interface DuelsViewProps {
  player: PlayerProfile;
  onDuelsChanged?: (turnCount: number) => void;
}

type DuelViewMode = 'list' | 'new' | 'pick_topic' | 'playing' | 'round_summary';

const DUEL_MODES: {
  key: Exclude<DuelModeKey, 'classic'>;
  label: string;
  shortDesc: string;
  detail: string;
  rounds: number;
  questionsPerRound: number;
  badge?: string;
}[] = [
  {
    key: 'custom',
    label: 'Individuell',
    shortDesc: '3 Runden à 5 Fragen',
    detail: 'Mehrere Themen frei wählbar',
    rounds: 3,
    questionsPerRound: 5,
  },
  {
    key: 'random',
    label: 'Rundreise',
    shortDesc: '3 Runden à 5 Fragen',
    detail: 'Alle Standardthemen gemischt · Streak bei gem. Schwierigkeit',
    rounds: 3,
    questionsPerRound: 5,
    badge: '1.5× Punkte',
  },
  {
    key: 'blitz',
    label: 'Blitz-Duell',
    shortDesc: '1 Runde à 8 Fragen',
    detail: '1 Thema auswählen & sofort entscheiden',
    rounds: 1,
    questionsPerRound: 8,
  },
];

function getDuelModeLabel(mode?: DuelModeKey): string {
  switch (mode) {
    case 'custom':
      return 'Individuell';
    case 'random':
      return 'Rundreise';
    case 'blitz':
      return 'Blitz-Duell';
    default:
      return 'Klassik';
  }
}

function getDuelTotalRounds(duel: Duel): number {
  return duel.total_rounds ?? 4;
}

function getDuelQuestionsPerRound(duel: Duel): number {
  return duel.questions_per_round ?? 3;
}

function getPlayerNextRound(duel: Duel, userId: string | null): number | null {
  if (!userId) return null;
  const total = getDuelTotalRounds(duel);
  const isChallenger = userId === duel.challenger_id;
  const rounds = duel.rounds_json ?? [];
  for (let r = 1; r <= total; r++) {
    const found = rounds.find((x) => x.round_number === r);
    if (!found) return r;
    const ans = isChallenger ? found.challenger_answers : found.opponent_answers;
    if (!Array.isArray(ans)) return r;
  }
  return null;
}

function getPlayerCompletedRounds(duel: Duel, userId: string | null): number {
  if (!userId) return 0;
  const total = getDuelTotalRounds(duel);
  const isChallenger = userId === duel.challenger_id;
  const rounds = duel.rounds_json ?? [];
  let done = 0;
  for (let r = 1; r <= total; r++) {
    const found = rounds.find((x) => x.round_number === r);
    if (!found) continue;
    const ans = isChallenger ? found.challenger_answers : found.opponent_answers;
    if (Array.isArray(ans)) done++;
  }
  return done;
}

function getHoursElapsed(iso?: string | null): number {
  if (!iso) return 0;
  return (Date.now() - new Date(iso).getTime()) / (1000 * 60 * 60);
}

function formatRemainingDuration(isoDeadline?: string | null): string {
  if (!isoDeadline) return '';
  const diffMs = new Date(isoDeadline).getTime() - Date.now();
  if (diffMs <= 0) return 'abgelaufen';
  const totalMinutes = Math.ceil(diffMs / 60000);
  const hours = Math.floor(totalMinutes / 60);
  const mins = totalMinutes % 60;
  if (hours > 0) return `${hours} Std. ${mins} Min.`;
  return `${mins} Min.`;
}

export const DuelsView: React.FC<DuelsViewProps> = ({ player, onDuelsChanged }) => {
  const { getAvatarKey } = useAvatars();
  const location = useLocation();
  const navigate = useNavigate();
  const autoStartRef = useRef<string | null>(null);
  const [mode, setMode] = useState<DuelViewMode>('list');
  const [selectedDuelMode, setSelectedDuelMode] = useState<Exclude<DuelModeKey, 'classic'>>('custom');
  const [selectedDifficulty, setSelectedDifficulty] = useState<DifficultyChoice>(null);
  const [duels, setDuels] = useState<Duel[]>([]);
  const [players, setPlayers] = useState<PublicPlayer[]>([]);
  const [topics, setTopics] = useState<Topic[]>([]);
  const [loading, setLoading] = useState(true);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [notice, setNotice] = useState<string | null>(null);

  const [activeDuel, setActiveDuel] = useState<Duel | null>(null);
  const [forfeitTarget, setForfeitTarget] = useState<Duel | null>(null);
  const [announceTarget, setAnnounceTarget] = useState<Duel | null>(null);
  const [heartTarget, setHeartTarget] = useState<{
    recipientId: string;
    recipientName: string;
    duelId?: string;
  } | null>(null);
  const [h2hTarget, setH2hTarget] = useState<{
    id: string;
    name: string;
    duelId?: string;
  } | null>(null);
  const [preselectedOpponent, setPreselectedOpponent] = useState<{
    id: string;
    name: string;
  } | null>(null);
  const [roundPayload, setRoundPayload] = useState<DuelRoundStartPayload | null>(null);
  const [lastRoundResult, setLastRoundResult] = useState<{
    roundPoints: number;
    results: DuelRoundAnswer[];
    status: 'active' | 'completed';
    winnerId: string | null;
    challengerScore: number;
    opponentScore: number;
    nextRound: number | null;
    opponentDone: boolean;
    streakBonusTotal?: number;
    personalBest?: PersonalBestResult;
  } | null>(null);
  const [streakInfo, setStreakInfo] = useState<StreakInfo | null>(null);
  const [lastRoundAnswers, setLastRoundAnswers] = useState<RecordedAnswer[]>([]);
  const [reviewOpen, setReviewOpen] = useState(false);
  const [fullReview, setFullReview] = useState<DuelFullReview | null>(null);
  const [fullReviewLoading, setFullReviewLoading] = useState(false);
  const [fullReviewError, setFullReviewError] = useState<string | null>(null);
  const [reactionsByDuel, setReactionsByDuel] = useState<Record<string, DuelReaction[]>>({});
  const [reactingDuelId, setReactingDuelId] = useState<string | null>(null);

  const loadData = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      const [duelList, playerList, topicList, myStreak] = await Promise.all([
        api.listUserDuels(player.id),
        api.listPlayersPublic(),
        api.getTopics(),
        api.getMyStreak(player.id).catch(() => null),
      ]);
      setDuels(duelList);
      setPlayers(playerList.filter((p) => p.id !== player.id));
      setTopics(topicList);
      if (myStreak) setStreakInfo(myStreak);
      const finishedIds = duelList
        .filter((d) => d.status === 'completed' || d.status === 'aborted')
        .map((d) => d.id);
      if (finishedIds.length > 0) {
        void api
          .getDuelReactionsForUser(player.id, finishedIds)
          .then((list) => {
            const grouped: Record<string, DuelReaction[]> = {};
            for (const item of list) {
              if (!grouped[item.duel_id]) grouped[item.duel_id] = [];
              grouped[item.duel_id].push(item);
            }
            setReactionsByDuel(grouped);
          })
          .catch(() => {});
      } else {
        setReactionsByDuel({});
      }
      const badgeCount = duelList.filter((d) => {
        if (d.status === 'pending' && d.opponent_id === player.id) return true;
        if (d.status === 'active') {
          const myNext = d.my_next_round ?? getPlayerNextRound(d, player.id);
          if (myNext !== null) return true;
          if (d.close_deadline_at && d.close_announced_by !== player.id) return true;
        }
        return false;
      }).length;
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

  const handleDuelReaction = useCallback(
    async (duelId: string, key: DuelReactionKey) => {
      setReactingDuelId(duelId);
      setError(null);
      try {
        const updated = await api.setDuelReaction(player.id, duelId, key);
        setReactionsByDuel((prev) => ({ ...prev, [duelId]: updated }));
      } catch (err) {
        setError(err instanceof Error ? err.message : 'Reaktion konnte nicht gespeichert werden.');
      } finally {
        setReactingDuelId(null);
      }
    },
    [player.id]
  );

  useEffect(() => {
    const navState = (location.state ?? null) as {
      autoStartDuelId?: string;
      autoTopicId?: string | null;
      challengeOpponentId?: string;
      challengeOpponentName?: string;
    } | null;

    if (navState?.challengeOpponentId) {
      const targetId = navState.challengeOpponentId;
      const targetName =
        navState.challengeOpponentName ??
        players.find((p) => p.id === targetId)?.name ??
        'Spieler';
      navigate(location.pathname, { replace: true, state: null });
      setPreselectedOpponent({ id: targetId, name: targetName });
      setMode('new');
      return;
    }

    const targetId = navState?.autoStartDuelId;
    if (!targetId || loading || autoStartRef.current === targetId) return;

    const targetDuel = duels.find((d) => d.id === targetId);
    if (!targetDuel) return;

    autoStartRef.current = targetId;
    navigate(location.pathname, { replace: true, state: null });

    if (navState && 'autoTopicId' in navState) {
      // Herausforderer hat gerade eine offene Herausforderung erstellt -> Runde 1 sofort starten!
      void (async () => {
        setActiveDuel(targetDuel);
        setBusy(true);
        setError(null);
        try {
          const payload = await api.startDuelRound(
            targetDuel.id,
            player.id,
            navState.autoTopicId ?? null,
            null
          );
          setRoundPayload(payload);
          setMode('playing');
        } catch (err) {
          setError(err instanceof Error ? err.message : 'Runde konnte nicht gestartet werden.');
        } finally {
          setBusy(false);
        }
      })();
    } else {
      // Gegner hat eine offene Herausforderung angenommen -> sofort losspielen!
      void handlePlayNextRound(targetDuel);
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [duels, loading, location.state]);

  const refreshDuelsSilent = useCallback(
    async (targetDuelId?: string) => {
      try {
        const refreshed = await api.listUserDuels(player.id);
        setDuels(refreshed);
        const badgeCount = refreshed.filter((d) => {
          if (d.status === 'pending' && d.opponent_id === player.id) return true;
          if (d.status === 'active') {
            const myNext = d.my_next_round ?? getPlayerNextRound(d, player.id);
            if (myNext !== null) return true;
            if (d.close_deadline_at && d.close_announced_by !== player.id) return true;
          }
          return false;
        }).length;
        onDuelsChanged?.(badgeCount);

        const matchId = targetDuelId ?? activeDuel?.id;
        if (matchId) {
          const updated = refreshed.find((d) => d.id === matchId);
          if (updated) {
            setActiveDuel(updated);
            setLastRoundResult((prev) => {
              if (!prev) return prev;
              const isCompleted = updated.status === 'completed';
              let winnerId = prev.winnerId;
              if (isCompleted) {
                if (updated.challenger_score > updated.opponent_score) {
                  winnerId = updated.challenger_id;
                } else if (updated.opponent_score > updated.challenger_score) {
                  winnerId = updated.opponent_id;
                } else {
                  winnerId = null;
                }
              }
              const isChallenger = updated.challenger_id === player.id;
              const oppId = isChallenger ? updated.opponent_id : updated.challenger_id;
              const oppNext = getPlayerNextRound(updated, oppId);
              return {
                ...prev,
                status: isCompleted ? 'completed' : 'active',
                winnerId,
                challengerScore: updated.challenger_score,
                opponentScore: updated.opponent_score,
                opponentDone: oppNext === null,
              };
            });
          }
        }
      } catch {
        // Non-fatal silent refresh
      }
    },
    [player.id, activeDuel?.id, onDuelsChanged]
  );

  // Refresh scores automatically when user returns to the tab/app
  useEffect(() => {
    if (mode !== 'list' && mode !== 'round_summary') return;
    const onVisible = () => {
      if (document.visibilityState === 'visible') {
        void refreshDuelsSilent();
      }
    };
    const onFocus = () => {
      void refreshDuelsSilent();
    };
    document.addEventListener('visibilitychange', onVisible);
    window.addEventListener('focus', onFocus);
    return () => {
      document.removeEventListener('visibilitychange', onVisible);
      window.removeEventListener('focus', onFocus);
    };
  }, [mode, refreshDuelsSilent]);

  // Poll gently while visible: every 15s when waiting in round_summary, every 25s in list view
  useEffect(() => {
    const waitingInSummary =
      mode === 'round_summary' &&
      lastRoundResult &&
      lastRoundResult.status !== 'completed' &&
      lastRoundResult.nextRound === null;
    if (!waitingInSummary && mode !== 'list') return;
    const ms = waitingInSummary ? 15_000 : 25_000;
    const id = window.setInterval(() => {
      if (document.visibilityState === 'visible') {
        void refreshDuelsSilent();
      }
    }, ms);
    return () => window.clearInterval(id);
  }, [mode, lastRoundResult, refreshDuelsSilent]);

  const handleCreateDuel = async (opponentId: string) => {
    setBusy(true);
    setError(null);
    setNotice(null);
    const cfg = DUEL_MODES.find((m) => m.key === selectedDuelMode) ?? DUEL_MODES[0];
    try {
      await api.createDuel(
        player.id,
        opponentId,
        cfg.key,
        cfg.rounds,
        cfg.questionsPerRound,
        selectedDifficulty
      );
      setNotice(
        `Duell-Aufforderung (${cfg.label} • ${cfg.shortDesc} • ${getDifficultyFilterLabel(selectedDifficulty)}) gesendet! Sobald dein Gegner annimmt, könnt ihr beide sofort loslegen.`
      );
      await loadData();
      setPreselectedOpponent(null);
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
      setNotice('Duell angenommen! Beide Spieler können nun unabhängig voneinander alle Runden durchspielen.');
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

  const handleConfirmAnnounceClose = async () => {
    if (!announceTarget) return;
    setBusy(true);
    setError(null);
    setNotice(null);
    try {
      const res = await api.announceDuelClose(announceTarget.id, player.id);
      setAnnounceTarget(null);
      setNotice(
        `Abschluss angekündigt! Dein Gegner hat nun bis ${formatGermanDate(
          res.close_deadline_at
        )} (24 Std.) Zeit, das Duell abzuschließen.`
      );
      await loadData();
    } catch (err) {
      setError(
        err instanceof Error ? err.message : 'Abschluss konnte nicht angekündigt werden.'
      );
    } finally {
      setBusy(false);
    }
  };

  const handlePlayNextRound = async (duel: Duel, overrideNextRound?: number | null) => {
    setError(null);
    setNotice(null);
    setBusy(true);
    try {
      // Fetch fresh duel state first so we never ask the opponent to pick a topic
      // when the first player has already created this round.
      let freshDuel = duel;
      try {
        const refreshed = await api.listUserDuels(player.id);
        setDuels(refreshed);
        const found = refreshed.find((d) => d.id === duel.id);
        if (found) freshDuel = found;
      } catch {
        // Fall back to the passed duel if silent refresh fails
      }

      setActiveDuel(freshDuel);

      if (freshDuel.status !== 'active') {
        setMode('list');
        return;
      }

      const nextRoundNum =
        freshDuel.my_next_round ?? getPlayerNextRound(freshDuel, player.id) ?? overrideNextRound ?? null;
      if (nextRoundNum === null) {
        setMode('list');
        return;
      }

      const existingRound = (freshDuel.rounds_json ?? []).find(
        (r) => r.round_number === nextRoundNum
      );

      if (existingRound || freshDuel.duel_mode === 'random') {
        // Opponent already created this round OR Rundreise (random): start immediately!
        const payload = await api.startDuelRound(
          freshDuel.id,
          player.id,
          existingRound ? existingRound.topic_id : null
        );
        setRoundPayload(payload);
        setMode('playing');
      } else {
        // No round created yet: let this player pick the topic
        setMode('pick_topic');
      }
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Runde konnte nicht geladen werden.');
    } finally {
      setBusy(false);
    }
  };

  const handleTopicChosen = async (topicId: string | null) => {
    if (!activeDuel) return;
    setBusy(true);
    setError(null);
    try {
      const payload = await api.startDuelRound(activeDuel.id, player.id, topicId, null);
      setRoundPayload(payload);
      setMode('playing');
      void refreshDuelsSilent(activeDuel.id);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Runde konnte nicht gestartet werden.');
    } finally {
      setBusy(false);
    }
  };

  const handleMultiTopicsChosen = async (topicIds: string[]) => {
    if (!activeDuel) return;
    setBusy(true);
    setError(null);
    try {
      const payload = await api.startDuelRound(activeDuel.id, player.id, null, topicIds);
      setRoundPayload(payload);
      setMode('playing');
      void refreshDuelsSilent(activeDuel.id);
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
    setLastRoundAnswers(answers);
    setReviewOpen(false);
    setFullReview(null);
    setFullReviewError(null);
    const pb = evaluatePersonalBest(
      player.id,
      `duel_${activeDuel.duel_mode ?? 'classic'}`,
      res.round_points
    );
    setLastRoundResult({
      roundPoints: res.round_points,
      results: res.results,
      status: res.status,
      winnerId: res.winner_id,
      challengerScore: res.challenger_score,
      opponentScore: res.opponent_score,
      nextRound: res.next_round,
      opponentDone: res.opponent_done,
      streakBonusTotal: res.streak_bonus_total ?? 0,
      personalBest: pb,
    });
    if (res.streak_eligible) {
      void api.getMyStreak(player.id).then(setStreakInfo).catch(() => undefined);
    }
    setMode('round_summary');

    // Refresh duels list silently and sync activeDuel + lastRoundResult with the latest server state
    void refreshDuelsSilent(activeDuel.id);
  };

  const handleRematch = async (duel: Duel) => {
    const isChallenger = duel.challenger_id === player.id;
    const opponentId = isChallenger ? duel.opponent_id : duel.challenger_id;
    const opponentName = isChallenger ? duel.opponent_name : duel.challenger_name;
    if (!opponentId) return;

    setBusy(true);
    setError(null);
    setNotice(null);
    try {
      const modeKey: DuelModeKey = duel.duel_mode ?? 'custom';
      const rounds = duel.total_rounds ?? 3;
      const qpr = duel.questions_per_round ?? 5;
      const diff = duel.difficulty ?? null;
      await api.createDuel(player.id, opponentId, modeKey, rounds, qpr, diff);
      await loadData();
      setRoundPayload(null);
      setLastRoundResult(null);
      setMode('list');
      setNotice(
        `Revanche gegen ${opponentName} gestartet (${getDuelModeLabel(modeKey)} • ${getDifficultyFilterLabel(diff)})! Sobald angenommen wurde, geht es los.`
      );
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Revanche konnte nicht gestartet werden.');
    } finally {
      setBusy(false);
    }
  };

  const handleDownloadFullDuelPdf = async (duel: Duel) => {
    setBusy(true);
    setError(null);
    try {
      const review =
        fullReview && fullReview.duel_id === duel.id
          ? fullReview
          : await api.getDuelFullReview(duel.id, player.id);
      const getTextForOption = (
        item: { option_a: string; option_b: string; option_c: string; option_d: string },
        opt: AnswerOption | null
      ): string => {
        if (!opt) return 'Keine Antwort (Zeit abgelaufen)';
        switch (opt) {
          case 'A':
            return `A: ${item.option_a}`;
          case 'B':
            return `B: ${item.option_b}`;
          case 'C':
            return `C: ${item.option_c}`;
          case 'D':
            return `D: ${item.option_d}`;
        }
      };

      const flatItems = review.rounds.flatMap((round) =>
        round.items.map((item) => ({
          index: item.index,
          questionText: `[R${round.round_number} - ${round.topic_name}] ${item.question_text}`,
          isCorrect: item.is_correct,
          userAnswerLabel: getTextForOption(item, item.selected_option),
          correctAnswerLabel: getTextForOption(item, item.correct_option),
          explanation: item.explanation,
          pointsEarned: item.points_earned,
        }))
      );

      if (flatItems.length === 0) {
        setError('Für dieses Duell sind keine gespeicherten Fragen vorhanden.');
        return;
      }

      const modeLabel = getDuelModeLabel(review.duel_mode);
      const diffLabel = getDifficultyFilterLabel(review.difficulty);
      const totalCorrect = flatItems.filter((x) => x.isCorrect).length;

      await downloadReviewPdf({
        title: `Duell (alle Runden): ${review.challenger_name} vs. ${review.opponent_name}`,
        subtitle: `${modeLabel} - ${diffLabel} - Endstand ${review.challenger_score} : ${review.opponent_score}`,
        summaryText: `${totalCorrect}/${flatItems.length} richtig`,
        fileNamePrefix: 'quizcircle-duell-gesamt',
        items: flatItems,
      });
    } catch (err) {
      setError(
        err instanceof Error
          ? err.message
          : 'Gesamt-Review konnte nicht als PDF erstellt werden.'
      );
    } finally {
      setBusy(false);
    }
  };

  useEffect(() => {
    const completed =
      mode === 'round_summary' &&
      activeDuel &&
      (lastRoundResult?.status === 'completed' || activeDuel.status === 'completed');
    if (!completed || !activeDuel) return;
    if (fullReview && fullReview.duel_id === activeDuel.id) return;

    let cancelled = false;
    setFullReviewLoading(true);
    setFullReviewError(null);
    api
      .getDuelFullReview(activeDuel.id, player.id)
      .then((data) => {
        if (!cancelled) setFullReview(data);
      })
      .catch((err) => {
        if (!cancelled) {
          setFullReviewError(
            err instanceof Error
              ? err.message
              : 'Gesamt-Review konnte nicht geladen werden.'
          );
        }
      })
      .finally(() => {
        if (!cancelled) setFullReviewLoading(false);
      });

    return () => {
      cancelled = true;
    };
  }, [mode, activeDuel, lastRoundResult?.status, fullReview, player.id]);

  const buildDeadlineWhatsAppUrl = (duel: Duel, opponentName: string) => {
    const appUrl = `${window.location.origin}${window.location.pathname}#/duels`;
    const deadlineText = duel.close_deadline_at
      ? formatGermanDate(duel.close_deadline_at)
      : 'in 24 Stunden';
    const msg =
      `Hallo ${opponentName}, ich habe bei unserem ${APP_CONFIG.appName}-Duell den Abschluss angekündigt. ` +
      `Du hast noch bis ${deadlineText} Zeit, deine Runden abzuschließen – sonst wird das Duell abgeschlossen und deine Duell-Punkte gehen verloren.\n\n` +
      `Hier geht's direkt zum Duell:\n${appUrl}`;
    return `https://wa.me/?text=${encodeURIComponent(msg)}`;
  };

  if (mode === 'playing' && roundPayload) {
    const totalR = activeDuel ? getDuelTotalRounds(activeDuel) : 4;
    const isDuelStreakEligible =
      activeDuel !== null &&
      (activeDuel.difficulty ?? null) === null &&
      roundPayload.mode === 'mixed' &&
      roundPayload.topic_id === null;
    return (
      <QuizEngine
        userId={player.id}
        questions={roundPayload.questions}
        mode={roundPayload.mode}
        topicId={roundPayload.topic_id}
        topicLabel={`Runde ${roundPayload.round_number}/${totalR} • ${roundPayload.topic_name}`}
        poolReset={roundPayload.pool_reset}
        submitPerQuestion={false}
        duelId={activeDuel?.id ?? null}
        isStreakEligible={isDuelStreakEligible}
        initialStreak={streakInfo}
        onComplete={handleRoundComplete}
        onCancel={() => {
          setRoundPayload(null);
          setMode('list');
        }}
      />
    );
  }

  if (mode === 'round_summary' && lastRoundResult && activeDuel && roundPayload) {
    const totalR = getDuelTotalRounds(activeDuel);
    const isCompleted = lastRoundResult.status === 'completed';
    const isWinner = lastRoundResult.winnerId === player.id;
    const isDraw = isCompleted && lastRoundResult.winnerId === null;
    const canContinue = !isCompleted && lastRoundResult.nextRound !== null;
    const isOpenWaiting =
      !isCompleted &&
      activeDuel.challenger_id === player.id &&
      activeDuel.opponent_id === null;
    const streakBonusTotal = lastRoundResult.streakBonusTotal ?? 0;
    const isNewBest = Boolean(lastRoundResult.personalBest?.isNewBest);
    const roundCorrect = lastRoundResult.results.filter((r) => r.is_correct).length;
    const roundFeedback = getRoundFeedback({
      correct: roundCorrect,
      total: lastRoundResult.results.length,
      seed: lastRoundResult.roundPoints + roundPayload.round_number,
    });

    return (
      <div className="mx-auto max-w-lg space-y-4 animate-fade-in">
        <div className="card p-6 text-center">
          <div
            className={`mx-auto mb-3 flex h-14 w-14 items-center justify-center rounded-2xl ${
              (isCompleted && isWinner) || isNewBest
                ? 'bg-amber-100 text-amber-700 ring-2 ring-amber-300/70 animate-pb-pop dark:bg-amber-900/50 dark:text-amber-300 dark:ring-amber-500/40'
                : 'bg-brand-soft text-brand-dark'
            }`}
          >
            {isCompleted || isNewBest ? (
              <Trophy className="h-7 w-7" />
            ) : (
              <CheckCircle2 className="h-7 w-7" />
            )}
          </div>
          {isNewBest && (
            <div className="mb-2 inline-flex items-center gap-1.5 rounded-full border border-amber-300/80 bg-gradient-to-r from-amber-50 via-yellow-50 to-amber-50 px-3 py-1 text-[11px] font-extrabold text-amber-800 shadow-sm animate-pb-pop animate-pb-shimmer dark:border-amber-500/50 dark:from-amber-950/70 dark:via-amber-900/60 dark:to-amber-950/70 dark:text-amber-200">
              <Sparkles className="h-3.5 w-3.5 text-amber-500" />
              <span>
                Neue Runden-Bestleistung!
                {lastRoundResult.personalBest?.previousBest !== null &&
                lastRoundResult.personalBest?.previousBest !== undefined
                  ? ` (bisher ${formatGermanNumber(lastRoundResult.personalBest.previousBest)} P.)`
                  : ''}
              </span>
            </div>
          )}
          <h1 className="text-xl font-extrabold text-ink">
            {isCompleted
              ? isWinner
                ? 'Duell gewonnen! (+25 Bonus)'
                : isDraw
                ? 'Unentschieden!'
                : 'Duell beendet'
              : canContinue
              ? `Runde ${roundPayload.round_number} von ${totalR} gespielt!`
              : totalR === 1
              ? 'Deine Blitz-Runde ist abgeschlossen!'
              : `Du hast alle ${totalR} Runden abgeschlossen!`}
          </h1>
          <p className="mt-1 text-sm font-medium text-ink-muted">{roundFeedback.message}</p>
          <p className="mt-1 text-xs text-ink-subtle">
            Du hast in dieser Runde{' '}
            <strong className="text-ink">+{lastRoundResult.roundPoints} Punkte</strong> ({roundCorrect}/
            {lastRoundResult.results.length} richtig) geholt.
            {!isCompleted && !canContinue && (
              <span className="mt-1 block text-xs">
                {isOpenWaiting
                  ? 'Deine Herausforderung ist offen für alle – sobald jemand annimmt, geht es weiter.'
                  : 'Dein Gegner hat 48 Stunden Zeit, seine Runden abzuschließen.'}
              </span>
            )}
          </p>

          {streakBonusTotal > 0 && (
            <div className="mt-3 flex items-center justify-center gap-2 rounded-xl border border-amber-300/70 bg-amber-50 px-3.5 py-2.5 text-xs font-bold text-amber-800 dark:border-amber-500/40 dark:bg-amber-950/50 dark:text-amber-200">
              <Flame className="h-4 w-4 shrink-0 text-amber-500" />
              <span>
                Streak-Bonus: +{formatGermanNumber(streakBonusTotal)} P. (+25 % für die Highscore-Wertung)
              </span>
            </div>
          )}

          <div className="mt-5 rounded-xl border border-slate-200 bg-slate-50 p-4">
            <div className="text-xs font-semibold uppercase tracking-wide text-ink-subtle">
              {isCompleted ? 'Endstand' : 'Zwischenstand'}
            </div>
            <div className="mt-2 flex items-center justify-center gap-6 text-lg font-extrabold">
              <div className="flex flex-col items-center text-center">
                <PlayerAvatar
                  avatarKey={
                    activeDuel.challenger_id === player.id
                      ? player.avatar_key ?? getAvatarKey(activeDuel.challenger_id, activeDuel.challenger_name)
                      : getAvatarKey(activeDuel.challenger_id, activeDuel.challenger_name)
                  }
                  seed={activeDuel.challenger_id || activeDuel.challenger_name}
                  name={activeDuel.challenger_name}
                  size={40}
                  className="mb-1 shadow-sm"
                />
                <div className="flex items-center justify-center gap-1 text-xs font-medium text-ink-muted">
                  <span>{activeDuel.challenger_name}</span>
                  <ChampionCrown userId={activeDuel.challenger_id} name={activeDuel.challenger_name} compact />
                  {isBotName(activeDuel.challenger_name) && <BotBadge compact />}
                </div>
                <div className="tabular-nums text-ink">
                  {formatGermanNumber(lastRoundResult.challengerScore)}
                </div>
                <div className="mt-0.5 text-[11px] font-medium text-ink-subtle">
                  {getPlayerCompletedRounds(activeDuel, activeDuel.challenger_id)}/{totalR}{' '}
                  {totalR === 1 ? 'Runde' : 'Runden'}
                </div>
              </div>
              <span className="text-slate-300">:</span>
              <div className="flex flex-col items-center text-center">
                {isOpenWaiting ? (
                  <div
                    className="mb-1 flex h-10 w-10 items-center justify-center rounded-full border border-dashed border-slate-300 bg-slate-100 text-ink-subtle dark:border-slate-600 dark:bg-slate-800"
                    aria-hidden="true"
                  >
                    <Users className="h-5 w-5" />
                  </div>
                ) : (
                  <PlayerAvatar
                    avatarKey={
                      activeDuel.opponent_id === player.id
                        ? player.avatar_key ?? getAvatarKey(activeDuel.opponent_id, activeDuel.opponent_name)
                        : getAvatarKey(activeDuel.opponent_id, activeDuel.opponent_name)
                    }
                    seed={activeDuel.opponent_id || activeDuel.opponent_name}
                    name={activeDuel.opponent_name}
                    size={40}
                    className="mb-1 shadow-sm"
                  />
                )}
                <div className="flex items-center justify-center gap-1 text-xs font-medium text-ink-muted">
                  <span>{isOpenWaiting ? 'Offen für alle' : activeDuel.opponent_name}</span>
                  {!isOpenWaiting && (
                    <ChampionCrown userId={activeDuel.opponent_id} name={activeDuel.opponent_name} compact />
                  )}
                  {!isOpenWaiting && isBotName(activeDuel.opponent_name) && <BotBadge compact />}
                </div>
                <div className="tabular-nums text-ink">
                  {isOpenWaiting ? '–' : formatGermanNumber(lastRoundResult.opponentScore)}
                </div>
                <div className="mt-0.5 text-[11px] font-medium text-ink-subtle">
                  {isOpenWaiting
                    ? 'Wartet auf Gegner'
                    : `${getPlayerCompletedRounds(activeDuel, activeDuel.opponent_id)}/${totalR} ${
                        totalR === 1 ? 'Runde' : 'Runden'
                      }`}
                </div>
              </div>
            </div>
            {isCompleted && !isDraw && (
              <p className="mt-2.5 text-[11px] text-ink-subtle">
                +25 Sieger-Bonus wurden zusätzlich für die Highscore-Wertung gutgeschrieben.
              </p>
            )}
            {!isCompleted && !canContinue && !lastRoundResult.opponentDone && (
              <p className="mt-2.5 text-[11px] text-ink-subtle">
                {isOpenWaiting
                  ? 'Aktualisiert sich automatisch, sobald jemand annimmt und abgeschlossen hat.'
                  : 'Aktualisiert sich automatisch, sobald dein Gegner abgeschlossen hat.'}
              </p>
            )}
          </div>

          {isCompleted && (
            <div className="mt-4 text-left">
              <div className="mb-1.5 text-[11px] font-semibold uppercase tracking-wide text-ink-subtle">
                Kurz-Reaktion senden
              </div>
              <DuelReactionChips
                duelId={activeDuel.id}
                currentUserId={player.id}
                reactions={reactionsByDuel[activeDuel.id] ?? []}
                busy={reactingDuelId === activeDuel.id}
                onReact={(id, key) => void handleDuelReaction(id, key)}
              />
            </div>
          )}

          {isCompleted ? (
            <div className="mt-5 text-left">
              {(() => {
                const activeFullReview =
                  fullReview && fullReview.duel_id === activeDuel.id ? fullReview : null;
                const totalReviewQuestions = activeFullReview
                  ? activeFullReview.rounds.reduce((sum, round) => sum + round.items.length, 0)
                  : lastRoundResult.results.length;
                const totalReviewRounds = activeFullReview ? activeFullReview.rounds.length : 1;
                const formatOptText = (
                  item: { option_a: string; option_b: string; option_c: string; option_d: string },
                  opt: AnswerOption | null
                ) => {
                  if (!opt) return 'Keine Antwort (Zeit abgelaufen)';
                  switch (opt) {
                    case 'A':
                      return `A: ${item.option_a}`;
                    case 'B':
                      return `B: ${item.option_b}`;
                    case 'C':
                      return `C: ${item.option_c}`;
                    case 'D':
                      return `D: ${item.option_d}`;
                  }
                };

                return (
                  <>
                    <button
                      type="button"
                      onClick={() => setReviewOpen((prev) => !prev)}
                      aria-expanded={reviewOpen}
                      className="flex w-full items-center justify-between gap-2 rounded-xl border border-slate-200 bg-slate-50 px-3.5 py-2.5 text-xs font-semibold text-ink transition-colors hover:bg-slate-100 dark:border-slate-700 dark:bg-slate-800/60 dark:hover:bg-slate-800"
                    >
                      <span>
                        {activeFullReview && totalReviewRounds > 1
                          ? `Fragen-Review (${totalReviewRounds} Runden • ${totalReviewQuestions} ${totalReviewQuestions === 1 ? 'Frage' : 'Fragen'})`
                          : `Fragen-Review (${totalReviewQuestions} ${totalReviewQuestions === 1 ? 'Frage' : 'Fragen'})`}
                      </span>
                      {reviewOpen ? (
                        <ChevronUp className="h-4 w-4 text-ink-subtle" />
                      ) : (
                        <ChevronDown className="h-4 w-4 text-ink-subtle" />
                      )}
                    </button>

                    {reviewOpen && (
                      <div className="mt-2.5 space-y-3">
                        <button
                          type="button"
                          disabled={busy}
                          onClick={() => void handleDownloadFullDuelPdf(activeDuel)}
                          className="btn-secondary w-full py-2 text-xs"
                        >
                          <FileDown className="h-3.5 w-3.5 text-brand" />
                          <span>Gesamt-Review (alle Runden) als PDF</span>
                        </button>

                        {fullReviewLoading && !activeFullReview ? (
                          <p className="rounded-xl border border-slate-200 bg-slate-50 px-3.5 py-4 text-center text-xs text-ink-subtle dark:border-slate-700 dark:bg-slate-800/60">
                            Lade Fragen-Review für alle Runden…
                          </p>
                        ) : fullReviewError && !activeFullReview ? (
                          <p className="rounded-xl border border-red-200 bg-wrong-soft px-3.5 py-3 text-xs text-wrong">
                            {fullReviewError}
                          </p>
                        ) : activeFullReview && activeFullReview.rounds.length > 0 ? (
                          activeFullReview.rounds.map((round) => {
                            const roundCorrect = round.items.filter((x) => x.is_correct).length;
                            const roundPts = round.items.reduce(
                              (sum, x) => sum + x.points_earned,
                              0
                            );
                            return (
                              <div key={round.round_number} className="space-y-2">
                                <div className="flex items-center justify-between gap-2 px-0.5 text-[11px] font-bold uppercase tracking-wide text-ink-subtle">
                                  <span className="truncate">
                                    Runde {round.round_number} • {round.topic_name}
                                  </span>
                                  <span className="shrink-0 tabular-nums text-brand-dark">
                                    {roundCorrect}/{round.items.length} • +{roundPts} P.
                                  </span>
                                </div>
                                {round.items.map((item) => {
                                  const diffMeta = item.difficulty
                                    ? DIFFICULTY_META[item.difficulty]
                                    : null;
                                  return (
                                  <div
                                    key={`${round.round_number}-${item.question_id}-${item.index}`}
                                    className={`rounded-xl border p-3 text-xs ${
                                      item.is_correct
                                        ? 'border-emerald-200/80 bg-emerald-50/40 dark:border-emerald-500/30 dark:bg-emerald-950/20'
                                        : 'border-rose-200/80 bg-rose-50/40 dark:border-rose-500/30 dark:bg-rose-950/20'
                                    }`}
                                  >
                                    <div className="flex items-start justify-between gap-2">
                                      <div className="flex items-start gap-2 font-semibold text-ink">
                                        {item.is_correct ? (
                                          <CheckCircle2 className="mt-0.5 h-4 w-4 shrink-0 text-correct" />
                                        ) : (
                                          <XCircle className="mt-0.5 h-4 w-4 shrink-0 text-wrong" />
                                        )}
                                        <span>
                                          {item.index}. {item.question_text}
                                        </span>
                                      </div>
                                      <div className="shrink-0 text-right">
                                        <div className="font-bold tabular-nums text-ink">
                                          +{item.points_earned} P.
                                        </div>
                                        {diffMeta && (
                                          <div className="text-[10px] font-medium tabular-nums text-ink-subtle">
                                            Basis: {diffMeta.basePoints} P.
                                          </div>
                                        )}
                                      </div>
                                    </div>
                                    <div className="mt-2 space-y-1 pl-6">
                                      {!item.is_correct && (
                                        <div className="text-wrong">
                                          Deine Antwort:{' '}
                                          {formatOptText(item, item.selected_option)}
                                        </div>
                                      )}
                                      <div className="font-semibold text-correct">
                                        Richtig: {formatOptText(item, item.correct_option)}
                                      </div>
                                    </div>
                                    {item.explanation && (
                                      <p className="mt-1.5 flex items-start gap-1.5 pl-6 text-ink-muted">
                                        <Info className="mt-0.5 h-3.5 w-3.5 shrink-0" />
                                        <span>{item.explanation}</span>
                                      </p>
                                    )}
                                  </div>
                                  );
                                })}
                              </div>
                            );
                          })
                        ) : (
                          lastRoundResult.results.map((r, i) => {
                            const q = roundPayload.questions.find(
                              (item) => item.id === r.question_id
                            );
                            const ans = lastRoundAnswers.find(
                              (a) => a.question_id === r.question_id
                            );
                            const selectedOpt =
                              ans?.selected_option ?? r.selected_option ?? null;
                            const diffMeta = q?.difficulty ? DIFFICULTY_META[q.difficulty] : null;
                            return (
                              <div
                                key={r.question_id}
                                className={`rounded-xl border p-3 text-xs ${
                                  r.is_correct
                                    ? 'border-emerald-200/80 bg-emerald-50/40 dark:border-emerald-500/30 dark:bg-emerald-950/20'
                                    : 'border-rose-200/80 bg-rose-50/40 dark:border-rose-500/30 dark:bg-rose-950/20'
                                }`}
                              >
                                <div className="flex items-start justify-between gap-2">
                                  <div className="flex items-start gap-2 font-semibold text-ink">
                                    {r.is_correct ? (
                                      <CheckCircle2 className="mt-0.5 h-4 w-4 shrink-0 text-correct" />
                                    ) : (
                                      <XCircle className="mt-0.5 h-4 w-4 shrink-0 text-wrong" />
                                    )}
                                    <span>
                                      {i + 1}. {q?.question_text ?? `Frage ${i + 1}`}
                                    </span>
                                  </div>
                                  <div className="shrink-0 text-right">
                                    <div className="font-bold tabular-nums text-ink">
                                      +{r.points_earned} P.
                                    </div>
                                    {diffMeta && (
                                      <div className="text-[10px] font-medium tabular-nums text-ink-subtle">
                                        Basis: {diffMeta.basePoints} P.
                                      </div>
                                    )}
                                  </div>
                                </div>
                                {q && (
                                  <div className="mt-2 space-y-1 pl-6">
                                    {!r.is_correct && (
                                      <div className="text-wrong">
                                        Deine Antwort: {getDuelOptionLabel(q, selectedOpt)}
                                      </div>
                                    )}
                                    <div className="font-semibold text-correct">
                                      Richtig: {getDuelOptionLabel(q, r.correct_option)}
                                    </div>
                                  </div>
                                )}
                                {r.explanation && (
                                  <p className="mt-1.5 flex items-start gap-1.5 pl-6 text-ink-muted">
                                    <Info className="mt-0.5 h-3.5 w-3.5 shrink-0" />
                                    <span>{r.explanation}</span>
                                  </p>
                                )}
                              </div>
                            );
                          })
                        )}
                      </div>
                    )}
                  </>
                );
              })()}
            </div>
          ) : (
            <p className="mt-4 flex items-center justify-center gap-1.5 rounded-xl border border-slate-200 bg-slate-50 px-3.5 py-2.5 text-xs text-ink-muted dark:border-slate-700 dark:bg-slate-800/60">
              <Info className="h-3.5 w-3.5 shrink-0 text-brand" />
              <span>
                Das Fragen-Review und der PDF-Download sind erst nach Abschluss des Duells verfügbar.
              </span>
            </p>
          )}

          <div className="mt-6 flex flex-col gap-2">
            {canContinue && (
              <button
                type="button"
                disabled={busy}
                onClick={() =>
                  void handlePlayNextRound(activeDuel, lastRoundResult.nextRound)
                }
                className="btn-primary w-full"
              >
                <span>
                  Nächste Runde ({lastRoundResult.nextRound}/{totalR}) sofort spielen
                </span>
                <ArrowRight className="h-4 w-4" />
              </button>
            )}
            {isCompleted && (
              <button
                type="button"
                disabled={busy}
                onClick={() => void handleDownloadFullDuelPdf(activeDuel)}
                className="btn-secondary w-full"
              >
                <FileDown className="h-4 w-4 text-brand" />
                <span>Gesamt-Review (alle Runden) als PDF</span>
              </button>
            )}
            {isCompleted &&
              (activeDuel.challenger_id === player.id
                ? activeDuel.opponent_id
                : activeDuel.challenger_id) && (
                <button
                  type="button"
                  disabled={busy}
                  onClick={() => void handleRematch(activeDuel)}
                  className="btn-primary w-full"
                >
                  <RotateCcw className="h-4 w-4" />
                  <span>Revanche (gleicher Modus &amp; Schwierigkeit)</span>
                </button>
              )}
            {(activeDuel.challenger_id === player.id
              ? activeDuel.opponent_id
              : activeDuel.challenger_id) && (
              <button
                type="button"
                onClick={() => {
                  const isChallenger = activeDuel.challenger_id === player.id;
                  const recipientId = isChallenger
                    ? activeDuel.opponent_id
                    : activeDuel.challenger_id;
                  if (!recipientId) return;
                  setHeartTarget({
                    recipientId,
                    recipientName: isChallenger
                      ? activeDuel.opponent_name
                      : activeDuel.challenger_name,
                    duelId: activeDuel.id,
                  });
                }}
                className="inline-flex w-full items-center justify-center gap-2 rounded-xl border border-rose-200 bg-rose-50 px-4 py-2.5 text-sm font-semibold text-rose-600 transition-colors hover:bg-rose-100"
              >
                <Heart className="h-4 w-4 fill-rose-500 text-rose-500" />
                <span>
                  Herz an{' '}
                  {activeDuel.challenger_id === player.id
                    ? activeDuel.opponent_name
                    : activeDuel.challenger_name}{' '}
                  senden
                </span>
              </button>
            )}
            <button
              type="button"
              onClick={() => {
                setRoundPayload(null);
                setLastRoundResult(null);
                setMode('list');
              }}
              className={canContinue ? 'btn-secondary w-full' : 'btn-primary w-full'}
            >
              Zurück zu den Duellen
            </button>
          </div>
        </div>

        {heartTarget && (
          <SendHeartModal
            sender={player}
            recipientId={heartTarget.recipientId}
            recipientName={heartTarget.recipientName}
            duelId={heartTarget.duelId}
            onClose={() => setHeartTarget(null)}
          />
        )}
      </div>
    );
  }

  if (mode === 'pick_topic' && activeDuel) {
    const totalR = getDuelTotalRounds(activeDuel);
    const qPerRound = getDuelQuestionsPerRound(activeDuel);
    const nextRoundNum =
      activeDuel.my_next_round ?? getPlayerNextRound(activeDuel, player.id) ?? 1;
    const isBlitz = activeDuel.duel_mode === 'blitz';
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
          minQuestions={qPerRound}
          title={
            isBlitz
              ? `Thema für dein Blitz-Duell (${qPerRound} Fragen) wählen`
              : `Thema für Runde ${nextRoundNum} von ${totalR} wählen`
          }
          subtitle={
            isBlitz
              ? `Dein Gegner erhält exakt dieselben ${qPerRound} Fragen.`
              : `Du kannst alle ${totalR} Runden sofort am Stück spielen. Dein Gegner erhält exakt dieselben ${qPerRound} Fragen pro Runde.`
          }
          disabled={busy}
          onSelect={(topicId) => void handleTopicChosen(topicId)}
          onSelectMulti={(topicIds) => void handleMultiTopicsChosen(topicIds)}
        />
      </div>
    );
  }

  if (mode === 'new') {
    const getModeIcon = (key: Exclude<DuelModeKey, 'classic'>) => {
      switch (key) {
        case 'custom':
          return SlidersHorizontal;
        case 'random':
          return Shuffle;
        case 'blitz':
          return Zap;
      }
    };

    return (
      <div className="space-y-5 animate-fade-in">
        <div className="flex items-center gap-2">
          <button
            type="button"
            onClick={() => {
              setPreselectedOpponent(null);
              setMode('list');
            }}
            className="btn-ghost px-2 py-1.5"
          >
            <ArrowLeft className="h-4 w-4" />
          </button>
          <div>
            <h1 className="text-xl font-extrabold text-ink">Neues Duell starten</h1>
            <p className="text-xs text-ink-muted">
              {preselectedOpponent
                ? `Modus & Schwierigkeit wählen und ${preselectedOpponent.name} herausfordern`
                : '1. Modus → 2. Schwierigkeit → 3. Gegner herausfordern'}
            </p>
          </div>
        </div>

        {preselectedOpponent && (
          <div className="flex flex-wrap items-center justify-between gap-3 rounded-2xl border border-brand/35 bg-brand-soft/45 px-4 py-3">
            <div className="flex min-w-0 items-center gap-2 text-xs text-ink">
              <Swords className="h-4 w-4 shrink-0 text-brand-dark" />
              <span className="truncate">
                Gegner vorausgewählt: <strong>{preselectedOpponent.name}</strong>
              </span>
              {isBotName(preselectedOpponent.name) && <BotBadge compact />}
            </div>
            <div className="flex items-center gap-2">
              <button
                type="button"
                disabled={busy}
                onClick={() => void handleCreateDuel(preselectedOpponent.id)}
                className="btn-primary px-3 py-1.5 text-xs"
              >
                <Swords className="h-3.5 w-3.5" />
                <span>Jetzt herausfordern</span>
              </button>
              <button
                type="button"
                disabled={busy}
                onClick={() => setPreselectedOpponent(null)}
                className="rounded-lg p-1 text-ink-subtle hover:bg-white/60 hover:text-ink"
                aria-label="Vorauswahl entfernen"
              >
                <X className="h-4 w-4" />
              </button>
            </div>
          </div>
        )}

        {error && (
          <div className="rounded-xl border border-red-200 bg-wrong-soft px-4 py-3 text-sm text-wrong">
            {error}
          </div>
        )}

        {/* Mode Selector */}
        <section className="space-y-2">
          <div className="text-xs font-bold uppercase tracking-wide text-ink-subtle">
            1. Modus auswählen
          </div>
          <div className="grid grid-cols-1 gap-2.5 sm:grid-cols-3">
            {DUEL_MODES.map((m) => {
              const Icon = getModeIcon(m.key);
              const active = selectedDuelMode === m.key;
              return (
                <button
                  key={m.key}
                  type="button"
                  onClick={() => setSelectedDuelMode(m.key)}
                  className={`card flex flex-col items-start gap-2 p-4 text-left transition-colors ${
                    active
                      ? 'border-brand bg-brand-soft/35 ring-1 ring-brand/30'
                      : 'hover:border-slate-300 hover:bg-slate-50/70'
                  }`}
                >
                  <div className="flex w-full items-center justify-between gap-2">
                    <div
                      className={`flex h-9 w-9 items-center justify-center rounded-xl ${
                        active ? 'bg-brand text-white' : 'bg-slate-100 text-ink-muted'
                      }`}
                    >
                      <Icon className="h-4 w-4" />
                    </div>
                    {m.badge && (
                      <span className="rounded-full bg-brand px-2 py-0.5 text-[10px] font-bold text-white">
                        {m.badge}
                      </span>
                    )}
                  </div>
                  <div>
                    <div className="text-sm font-bold text-ink">{m.label}</div>
                    <div className="mt-0.5 text-xs font-semibold text-ink-muted">
                      {m.shortDesc}
                    </div>
                    <div className="mt-0.5 text-[11px] text-ink-subtle">{m.detail}</div>
                  </div>
                </button>
              );
            })}
          </div>
        </section>

        {/* Difficulty Selector */}
        <section className="space-y-2">
          <div className="text-xs font-bold uppercase tracking-wide text-ink-subtle">
            2. Schwierigkeitsgrad festlegen (gilt für beide Spieler)
          </div>
          <DifficultyPicker
            value={selectedDifficulty}
            onChange={setSelectedDifficulty}
            disabled={busy}
          />
        </section>

        {/* Opponent Picker */}
        <section className="space-y-2">
          <div className="text-xs font-bold uppercase tracking-wide text-ink-subtle">
            3. Gegner auswählen
          </div>
          <div className="flex items-start gap-2 rounded-xl border border-amber-200 bg-amberwarm-soft px-3.5 py-2.5 text-xs text-amber-900 dark:border-amber-500/40 dark:bg-amber-950/50 dark:text-amber-200">
            <Info className="mt-0.5 h-4 w-4 shrink-0 text-amber-700" />
            <span>
              Das Duell startet erst, sobald dein Gegenspieler die Herausforderung{' '}
              <strong>angenommen</strong> hat. Solange noch nicht angenommen wurde, kannst du
              sie jederzeit <strong>zurückziehen</strong>.
            </span>
          </div>
          {players.length === 0 ? (
            <div className="card p-8 text-center text-sm text-ink-muted">
              Es sind bisher noch keine weiteren Spieler in der Gruppe registriert. Lade
              Familie oder Freunde ein!
            </div>
          ) : (
            <div className="grid grid-cols-1 gap-2.5 sm:grid-cols-2">
              {players.map((p) => {
                const isOnline = Boolean(p.is_online);

                return (
                  <button
                    key={p.id}
                    type="button"
                    disabled={busy}
                    onClick={() => void handleCreateDuel(p.id)}
                    className={`card flex items-center justify-between gap-3 p-4 text-left transition-colors hover:border-brand hover:bg-brand-soft/15 disabled:opacity-50 ${
                      isOnline ? 'border-emerald-300/80 dark:border-emerald-500/40' : ''
                    }`}
                  >
                    <div className="flex min-w-0 items-center gap-2">
                      <span
                        className={`h-2.5 w-2.5 shrink-0 rounded-full ${
                          isOnline
                            ? 'bg-emerald-500 ring-2 ring-emerald-500/25'
                            : 'bg-slate-300 dark:bg-slate-600'
                        }`}
                        title={isOnline ? 'Gerade online' : 'Offline / inaktiv'}
                        aria-label={isOnline ? 'Gerade online' : 'Offline / inaktiv'}
                      />
                      <span className="truncate font-semibold text-ink">{p.name}</span>
                      <ChampionCrown userId={p.id} name={p.name} compact />
                      {isBotName(p.name) && <BotBadge />}
                    </div>
                    <span className="inline-flex shrink-0 items-center gap-1 rounded-lg bg-slate-100 px-2.5 py-1 text-xs font-semibold text-ink">
                      <Swords className="h-3.5 w-3.5" />
                      Herausfordern
                    </span>
                  </button>
                );
              })}
            </div>
          )}
        </section>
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
    ? forfeitIsChallenger && !forfeitTarget.opponent_id
      ? 'Offene Herausforderung'
      : forfeitIsChallenger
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

  const announceOpponentName = announceTarget
    ? announceTarget.challenger_id === player.id
      ? announceTarget.opponent_name
      : announceTarget.challenger_name
    : '';

  return (
    <div className="space-y-5 animate-fade-in">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <h1 className="text-xl font-extrabold text-ink">Duell (1:1)</h1>
          <p className="text-xs text-ink-muted">
            Individuell, Rundreise oder Blitz-Duell • Beide spielen unabhängig • 48h Frist (+24h Nachfrist) • +25 Bonus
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
                const totalR = getDuelTotalRounds(duel);
                const qPerR = getDuelQuestionsPerRound(duel);
                const modeLabel = getDuelModeLabel(duel.duel_mode);
                const diffLabel = getDifficultyFilterLabel(duel.difficulty);

                return (
                  <div
                    key={duel.id}
                    className="card border-amber-200/80 bg-amber-50/30 p-4 dark:border-amber-500/40 dark:bg-surface"
                  >
                    <div className="flex flex-wrap items-center justify-between gap-3">
                      <div>
                        <div className="flex flex-wrap items-center gap-2">
                          <PlayerAvatar
                            avatarKey={getAvatarKey(
                              isChallenger ? duel.opponent_id : duel.challenger_id,
                              opponentName
                            )}
                            seed={(isChallenger ? duel.opponent_id : duel.challenger_id) || opponentName}
                            name={opponentName}
                            size={28}
                          />
                          <span className="inline-flex flex-wrap items-center gap-1.5 font-bold text-ink">
                            <span>{isChallenger ? 'Herausforderung an' : 'Herausforderung von'}</span>
                            {(isChallenger ? duel.opponent_id : duel.challenger_id) ? (
                              <button
                                type="button"
                                onClick={() => {
                                  const oid = isChallenger ? duel.opponent_id : duel.challenger_id;
                                  if (!oid) return;
                                  setH2hTarget({ id: oid, name: opponentName, duelId: duel.id });
                                }}
                                className="underline decoration-brand/40 underline-offset-2 transition-colors hover:text-brand-dark hover:decoration-brand"
                                title={`Kopf-an-Kopf-Bilanz gegen ${opponentName} ansehen`}
                              >
                                {opponentName}
                              </button>
                            ) : (
                              <span>{opponentName}</span>
                            )}
                            {isBotName(opponentName) && <BotBadge />}
                            <ChampionCrown
                              userId={isChallenger ? duel.opponent_id : duel.challenger_id}
                              name={opponentName}
                              compact
                            />
                          </span>
                          <span className="rounded-full bg-amberwarm-soft px-2 py-0.5 text-[11px] font-semibold text-amberwarm dark:bg-amber-500/20 dark:text-amber-300">
                            {isChallenger ? 'Wartet auf Annahme' : 'Neu'}
                          </span>
                        </div>
                        <div className="mt-1.5 flex flex-wrap items-center gap-1.5 text-[11px] font-semibold">
                          <span className="rounded-md border border-borderline bg-white px-2 py-0.5 text-ink">
                            {modeLabel} ({totalR}×{qPerR})
                          </span>
                          <span className="rounded-md border border-brand/30 bg-brand-soft/60 px-2 py-0.5 text-brand-dark">
                            Stufe: {diffLabel}
                          </span>
                        </div>
                        <p className="mt-1.5 text-xs text-ink-muted">
                          {isChallenger
                            ? 'Du kannst die Aufforderung zurückziehen, solange sie noch nicht angenommen wurde.'
                            : `${opponentName} hat Modus & Schwierigkeitsgrad gewählt – ihr bekommt exakt dieselben Fragen. Möchtest du annehmen?`}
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
                const isOpenWaiting = isChallenger && !duel.opponent_id;
                const opponentName = isOpenWaiting
                  ? 'Offen für alle'
                  : isChallenger
                  ? duel.opponent_name
                  : duel.challenger_name;
                const myScore = isChallenger ? duel.challenger_score : duel.opponent_score;
                const oppScore = isChallenger ? duel.opponent_score : duel.challenger_score;

                const totalR = getDuelTotalRounds(duel);
                const qPerR = getDuelQuestionsPerRound(duel);
                const modeLabel = getDuelModeLabel(duel.duel_mode);
                const myNext = duel.my_next_round ?? getPlayerNextRound(duel, player.id);
                const oppNext = isOpenWaiting
                  ? 1
                  : duel.opponent_next_round ??
                    getPlayerNextRound(duel, isChallenger ? duel.opponent_id : duel.challenger_id);

                const myPlayedCount = myNext === null ? totalR : myNext - 1;
                const oppPlayedCount = oppNext === null ? totalR : oppNext - 1;
                const iAmAhead = oppNext !== null && (myNext === null || myNext > oppNext);

                const hoursInactive = getHoursElapsed(duel.last_activity_at ?? duel.updated_at);
                const canAnnounceClose =
                  !duel.close_announced_at && iAmAhead && hoursInactive >= 48;
                const hoursUntilAnnounce = Math.max(1, Math.ceil(48 - hoursInactive));

                const closeWarningForMe =
                  Boolean(duel.close_deadline_at) && duel.close_announced_by !== player.id;
                const closeAnnouncedByMe =
                  Boolean(duel.close_deadline_at) && duel.close_announced_by === player.id;

                return (
                  <div
                    key={duel.id}
                    className={`card p-4 ${
                      closeWarningForMe ? 'border-red-300 bg-red-50/30' : ''
                    }`}
                  >
                    {/* Urgent 24h Warning for the inactive player */}
                    {closeWarningForMe && (
                      <div className="mb-3 flex items-start gap-2.5 rounded-xl border border-red-200 bg-wrong-soft px-3.5 py-2.5 text-xs text-wrong">
                        <BellRing className="mt-0.5 h-4 w-4 shrink-0" />
                        <div>
                          <div className="font-bold">
                            {duel.close_announced_by_name ?? opponentName} hat den Abschluss
                            dieses Duells angekündigt!
                          </div>
                          <p className="mt-0.5">
                            Du hast noch{' '}
                            <strong>{formatRemainingDuration(duel.close_deadline_at)}</strong>{' '}
                            (bis {formatGermanDate(duel.close_deadline_at)}), um deine Runden
                            abzuschließen – sonst wird das Duell abgeschlossen und du verlierst
                            deine in diesem Duell erspielten Punkte (
                            {formatGermanNumber(myScore)} P.).
                          </p>
                        </div>
                      </div>
                    )}

                    {/* Info banner for the announcer */}
                    {closeAnnouncedByMe && (
                      <div className="mb-3 flex flex-wrap items-center justify-between gap-2 rounded-xl border border-amber-200 bg-amberwarm-soft px-3.5 py-2.5 text-xs text-amberwarm">
                        <div className="flex items-start gap-2">
                          <Clock className="mt-0.5 h-4 w-4 shrink-0" />
                          <span>
                            Abschluss angekündigt: <strong>{opponentName}</strong> hat noch{' '}
                            <strong>{formatRemainingDuration(duel.close_deadline_at)}</strong>{' '}
                            (bis {formatGermanDate(duel.close_deadline_at)}). Danach verliert{' '}
                            {opponentName} seine Duell-Punkte automatisch.
                          </span>
                        </div>
                        <a
                          href={buildDeadlineWhatsAppUrl(duel, opponentName)}
                          target="_blank"
                          rel="noopener noreferrer"
                          className="inline-flex shrink-0 items-center gap-1 rounded-lg bg-emerald-600 px-2.5 py-1 text-[11px] font-semibold text-white hover:bg-emerald-700"
                        >
                          <MessageCircle className="h-3.5 w-3.5" />
                          <span>WhatsApp</span>
                        </a>
                      </div>
                    )}

                    <div className="flex flex-wrap items-center justify-between gap-3">
                      <div>
                        <div className="flex flex-wrap items-center gap-2">
                          {!isOpenWaiting && (isChallenger ? duel.opponent_id : duel.challenger_id) ? (
                            <span className="font-bold text-ink">
                              vs.{' '}
                              <button
                                type="button"
                                onClick={() => {
                                  const oid = isChallenger ? duel.opponent_id : duel.challenger_id;
                                  if (!oid) return;
                                  setH2hTarget({ id: oid, name: opponentName, duelId: duel.id });
                                }}
                                className="underline decoration-brand/40 underline-offset-2 transition-colors hover:text-brand-dark hover:decoration-brand"
                                title={`Kopf-an-Kopf-Bilanz gegen ${opponentName} ansehen`}
                              >
                                {opponentName}
                              </button>
                            </span>
                          ) : (
                            <span className="font-bold text-ink">vs. {opponentName}</span>
                          )}
                          {isBotName(opponentName) && <BotBadge />}
                          <ChampionCrown
                            userId={isChallenger ? duel.opponent_id : duel.challenger_id}
                            name={opponentName}
                            compact
                          />
                          <span className="rounded-full bg-slate-100 px-2 py-0.5 text-[11px] font-semibold text-ink-muted">
                            {modeLabel} ({totalR}×{qPerR})
                          </span>
                          {duel.difficulty && (
                            <span className="rounded-full border border-brand/30 bg-brand-soft/60 px-2 py-0.5 text-[11px] font-semibold text-brand-dark">
                              {getDifficultyFilterLabel(duel.difficulty)}
                            </span>
                          )}
                          <span
                            className={`rounded-full px-2 py-0.5 text-[11px] font-semibold ${
                              myNext !== null
                                ? 'bg-brand-soft text-brand-dark'
                                : 'bg-slate-100 text-ink-subtle'
                            }`}
                          >
                            {myNext !== null
                              ? `Du: ${myPlayedCount}/${totalR} ${totalR === 1 ? 'Runde' : 'Runden'}`
                              : `Du bist fertig (${totalR}/${totalR})`}
                          </span>
                        </div>
                        <div className="mt-1 flex flex-wrap items-center gap-x-2.5 gap-y-0.5 text-xs text-ink-muted">
                          <span>
                            Gegner: {oppPlayedCount}/{totalR} {totalR === 1 ? 'Runde' : 'Runden'}
                          </span>
                          <span>•</span>
                          <span className="font-bold tabular-nums text-ink">
                            Stand {myScore} : {oppScore}
                          </span>
                          {!duel.close_announced_at && iAmAhead && hoursInactive < 48 && (
                            <>
                              <span>•</span>
                              <span className="text-[11px] text-ink-subtle">
                                Abschluss ankündbar in {hoursUntilAnnounce} Std.
                              </span>
                            </>
                          )}
                        </div>
                        <div className="mt-0.5 text-[11px] text-ink-subtle">
                          Gestartet: {formatGermanDate(duel.created_at)}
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

                        {canAnnounceClose && (
                          <button
                            type="button"
                            disabled={busy}
                            onClick={() => setAnnounceTarget(duel)}
                            className="btn-secondary border-amber-300 bg-amber-50 px-3 py-2 text-xs text-amberwarm hover:bg-amber-100"
                          >
                            <BellRing className="h-3.5 w-3.5" />
                            <span>Abschluss ankündigen</span>
                          </button>
                        )}

                        {myNext !== null ? (
                          <button
                            type="button"
                            disabled={busy}
                            onClick={() => void handlePlayNextRound(duel, myNext)}
                            className="btn-primary px-4 py-2 text-xs"
                          >
                            <Play className="h-3.5 w-3.5" />
                            <span>Runde {myNext} spielen</span>
                          </button>
                        ) : (
                          !closeAnnouncedByMe && (
                            <span className="inline-flex items-center gap-1.5 text-xs font-medium text-ink-subtle">
                              <Clock className="h-4 w-4" />
                              Wartet auf {opponentName}
                            </span>
                          )
                        )}
                      </div>
                    </div>

                    {/* Round Status Dots */}
                    {(duel.rounds_json ?? []).length > 0 && (
                      <div className="mt-3 flex flex-wrap gap-2 border-t border-slate-100 pt-3">
                        {duel.rounds_json
                          .slice()
                          .sort((a, b) => a.round_number - b.round_number)
                          .map((r) => {
                            const myAns = isChallenger ? r.challenger_answers : r.opponent_answers;
                            return (
                              <div
                                key={r.round_number}
                                className="inline-flex items-center gap-1.5 rounded-lg bg-slate-50 px-2.5 py-1 text-[11px]"
                              >
                                <span className="font-semibold text-ink-subtle">
                                  R{r.round_number}:
                                </span>
                                <span className="max-w-[95px] truncate text-ink-muted">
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
                const opponentId = isChallenger ? duel.opponent_id : duel.challenger_id;
                const opponentDeleted = opponentId === null;
                const iForfeited = isAborted && duel.forfeited_by === player.id;
                const won = !isAborted && myScore > oppScore;
                const draw = !isAborted && myScore === oppScore;
                const modeLabel = getDuelModeLabel(duel.duel_mode);
                const diffLabel = getDifficultyFilterLabel(duel.difficulty);

                return (
                  <div
                    key={duel.id}
                    className="card flex flex-wrap items-center justify-between gap-3 p-4 opacity-90"
                  >
                    <div>
                      <div className="flex flex-wrap items-center gap-1.5 font-semibold text-ink">
                        {!opponentDeleted && opponentId ? (
                          <span>
                            vs.{' '}
                            <button
                              type="button"
                              onClick={() =>
                                setH2hTarget({ id: opponentId, name: opponentName, duelId: duel.id })
                              }
                              className="underline decoration-brand/40 underline-offset-2 transition-colors hover:text-brand-dark hover:decoration-brand"
                              title={`Kopf-an-Kopf-Bilanz gegen ${opponentName} ansehen`}
                            >
                              {opponentName}
                            </button>
                          </span>
                        ) : (
                          <span>vs. Spieler ausgetreten</span>
                        )}
                        {!opponentDeleted && isBotName(opponentName) && <BotBadge />}
                        {!opponentDeleted && (
                          <ChampionCrown
                            userId={opponentId}
                            name={opponentName}
                            compact
                          />
                        )}
                      </div>
                      <div className="mt-1 flex flex-wrap items-center gap-1.5">
                        <span className="rounded-full border border-slate-200 bg-slate-50 px-2 py-0.5 text-[10px] font-semibold text-ink-muted dark:border-slate-700 dark:bg-slate-800">
                          {modeLabel}
                        </span>
                        <span className="rounded-full border border-slate-200 bg-slate-50 px-2 py-0.5 text-[10px] font-semibold text-ink-muted dark:border-slate-700 dark:bg-slate-800">
                          {diffLabel}
                        </span>
                      </div>
                      <div className="mt-1 text-xs text-ink-muted">
                        Endstand:{' '}
                        <strong className="tabular-nums text-ink">
                          {myScore} : {oppScore}
                        </strong>
                        {isAborted && (
                          <span className="ml-2 text-ink-subtle">
                            {iForfeited
                              ? '• Deine Duell-Punkte wurden abgezogen'
                              : opponentDeleted
                              ? '• Spieler ausgetreten (deine Punkte bleiben)'
                              : `• ${duel.forfeited_by_name ?? opponentName} hat aufgegeben / Frist abgelaufen (deine Punkte bleiben)`}
                          </span>
                        )}
                      </div>
                      <div className="mt-0.5 text-[11px] text-ink-subtle">
                        Gestartet: {formatGermanDate(duel.created_at)}
                      </div>
                    </div>
                    <div className="flex flex-wrap items-center gap-2">
                      {!isAborted && duel.status === 'completed' && (
                        <button
                          type="button"
                          disabled={busy}
                          onClick={() => void handleDownloadFullDuelPdf(duel)}
                          className="inline-flex items-center gap-1 rounded-full border border-slate-200 bg-slate-50 px-2.5 py-1 text-xs font-semibold text-ink-muted transition-colors hover:bg-slate-100 hover:text-ink dark:border-slate-700 dark:bg-slate-800 dark:hover:bg-slate-700"
                          title="Gesamt-Review (alle Runden) als PDF herunterladen"
                        >
                          <FileDown className="h-3.5 w-3.5 text-brand" />
                          <span>PDF</span>
                        </button>
                      )}
                      {!opponentDeleted && opponentId && (
                        <button
                          type="button"
                          disabled={busy}
                          onClick={() => void handleRematch(duel)}
                          className="inline-flex items-center gap-1 rounded-full border border-brand/30 bg-brand-soft px-2.5 py-1 text-xs font-semibold text-brand-dark transition-colors hover:bg-brand/20"
                          title={`Revanche gegen ${opponentName} (gleicher Modus & Schwierigkeit)`}
                        >
                          <RotateCcw className="h-3.5 w-3.5" />
                          <span>Revanche</span>
                        </button>
                      )}
                      {!opponentDeleted && opponentId && (
                        <button
                          type="button"
                          onClick={() =>
                            setHeartTarget({
                              recipientId: opponentId,
                              recipientName: opponentName,
                              duelId: duel.id,
                            })
                          }
                          className="inline-flex items-center gap-1 rounded-full border border-rose-200 bg-rose-50 px-2.5 py-1 text-xs font-semibold text-rose-600 transition-colors hover:bg-rose-100"
                          title={`Herz an ${opponentName} senden`}
                        >
                          <Heart className="h-3.5 w-3.5 fill-rose-500 text-rose-500" />
                          <span>Herz</span>
                        </button>
                      )}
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
                            ? 'Abgebrochen / Verloren'
                            : opponentDeleted
                            ? 'Spieler ausgetreten'
                            : 'Gegner abgebrochen'
                          : won
                          ? 'Gewonnen'
                          : draw
                          ? 'Unentschieden'
                          : 'Verloren'}
                      </span>
                    </div>
                    {!opponentDeleted && (
                      <DuelReactionChips
                        duelId={duel.id}
                        currentUserId={player.id}
                        reactions={reactionsByDuel[duel.id] ?? []}
                        busy={reactingDuelId === duel.id}
                        onReact={(id, key) => void handleDuelReaction(id, key)}
                      />
                    )}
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

      {/* Announce Close Modal (after 48h inactivity) */}
      {announceTarget && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/45 p-4 backdrop-blur-[2px]"
          role="dialog"
          aria-modal="true"
          aria-labelledby="announce-modal-title"
        >
          <div className="card w-full max-w-md p-6 shadow-xl animate-fade-in">
            <div className="mb-3 flex h-11 w-11 items-center justify-center rounded-2xl bg-amberwarm-soft text-amberwarm">
              <BellRing className="h-6 w-6" />
            </div>
            <h2 id="announce-modal-title" className="text-lg font-bold text-ink">
              Abschluss des Duells ankündigen?
            </h2>
            <p className="mt-2 text-sm leading-relaxed text-ink-muted">
              <strong className="text-ink">{announceOpponentName}</strong> war seit über 48
              Stunden inaktiv. Wenn du den Abschluss jetzt ankündigst:
            </p>
            <ul className="mt-3 list-disc space-y-1.5 pl-5 text-xs leading-relaxed text-ink-muted">
              <li>
                <strong>{announceOpponentName}</strong> erhält eine gut sichtbare Nachricht in
                der App und hat <strong>24 Stunden Zeit</strong>, die Runden abzuschließen.
              </li>
              <li>
                Schafft er/sie es nicht rechtzeitig, wird das Duell abgeschlossen und{' '}
                <strong>{announceOpponentName} verliert die im Duell erspielten Punkte</strong>.
              </li>
              <li>
                Deine eigenen Punkte aus diesem Duell bleiben in jedem Fall vollständig
                erhalten.
              </li>
            </ul>

            <div className="mt-6 flex flex-col-reverse gap-2 sm:flex-row sm:justify-end">
              <button
                type="button"
                disabled={busy}
                onClick={() => setAnnounceTarget(null)}
                className="btn-secondary"
              >
                Abbrechen
              </button>
              <button
                type="button"
                disabled={busy}
                onClick={() => void handleConfirmAnnounceClose()}
                className="btn-primary px-4 py-2.5"
              >
                <BellRing className="h-4 w-4" />
                <span>{busy ? 'Sende…' : 'Jetzt ankündigen (24h)'}</span>
              </button>
            </div>
          </div>
        </div>
      )}

      {h2hTarget && (
        <HeadToHeadModal
          currentUserId={player.id}
          opponentId={h2hTarget.id}
          opponentName={h2hTarget.name}
          onClose={() => setH2hTarget(null)}
          onChallenge={(id, name) => {
            setPreselectedOpponent({ id, name });
            setMode('new');
          }}
          onSendHeart={(id, name) =>
            setHeartTarget({
              recipientId: id,
              recipientName: name,
              duelId: h2hTarget.duelId,
            })
          }
        />
      )}

      {heartTarget && (
        <SendHeartModal
          sender={player}
          recipientId={heartTarget.recipientId}
          recipientName={heartTarget.recipientName}
          duelId={heartTarget.duelId}
          onClose={() => setHeartTarget(null)}
        />
      )}
    </div>
  );
};
