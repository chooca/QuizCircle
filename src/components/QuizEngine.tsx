import React, { useEffect, useRef, useState } from 'react';
import {
  Clock,
  CheckCircle2,
  XCircle,
  Zap,
  ArrowRight,
  Info,
  RotateCcw,
  Flame,
  Timer,
  RefreshCw,
  Ban,
  Sparkles,
  Star,
} from 'lucide-react';
import { APP_CONFIG } from '../config';
import { DIFFICULTY_META } from '../lib/scoring';
import { api } from '../lib/api';
import type {
  AnswerOption,
  AnswerSubmissionResult,
  QuizMode,
  QuizQuestion,
  RecordedAnswer,
  StreakInfo,
  TimeJokerInfo,
} from '../types';

interface QuizEngineProps {
  userId: string;
  questions: QuizQuestion[];
  mode: QuizMode;
  topicId: string | null;
  topicLabel: string;
  poolReset?: boolean;
  /** If true, submits each answer immediately via RPC (Solo mode). If false, validates locally at end via duel RPC. */
  submitPerQuestion?: boolean;
  /** Duel ID when playing a duel round (used for server-side per-question timing). */
  duelId?: string | null;
  /** Freeze server-side elapsed time immediately on answer tap even without duelId (e.g. Daily Challenge). */
  recordServerTimeOnTap?: boolean;
  /** If true, enables cross-round Solo Mixed streak tracking (+25% bonus every 5 correct in a row). */
  isStreakEligible?: boolean;
  initialStreak?: StreakInfo | null;
  /** Question ID designated as today's daily Bonus-Frage (Solo only, +60 flat extra points). */
  bonusQuestionId?: string | null;
  onComplete: (answers: RecordedAnswer[], results?: AnswerSubmissionResult[]) => Promise<void> | void;
  onCancel?: () => void;
}

const OPTION_KEYS: AnswerOption[] = ['A', 'B', 'C', 'D'];

export const QuizEngine: React.FC<QuizEngineProps> = ({
  userId,
  questions,
  mode,
  topicId,
  topicLabel,
  poolReset = false,
  submitPerQuestion = true,
  duelId = null,
  recordServerTimeOnTap = false,
  isStreakEligible = false,
  initialStreak = null,
  bonusQuestionId = null,
  onComplete,
  onCancel,
}) => {
  const [localQuestions, setLocalQuestions] = useState<QuizQuestion[]>(questions);
  const [index, setIndex] = useState(0);
  const [timeLeftMs, setTimeLeftMs] = useState(APP_CONFIG.questionTimeLimitSec * 1000);
  const [selected, setSelected] = useState<AnswerOption | null>(null);
  const [submitting, setSubmitting] = useState(false);
  const [currentResult, setCurrentResult] = useState<AnswerSubmissionResult | null>(null);
  const [recordedAnswers, setRecordedAnswers] = useState<RecordedAnswer[]>([]);
  const [finishing, setFinishing] = useState(false);
  const [errorMsg, setErrorMsg] = useState<string | null>(null);
  const [liveStreakProgress, setLiveStreakProgress] = useState<number>(
    initialStreak?.progress_in_block ?? 0
  );
  const [liveStreakCurrent, setLiveStreakCurrent] = useState<number>(
    initialStreak?.current_streak ?? 0
  );
  const [activeBonusQuestionId, setActiveBonusQuestionId] = useState<string | null>(bonusQuestionId);
  const [jokerInfo, setJokerInfo] = useState<TimeJokerInfo | null>(null);
  const [regularJokerUsedInQuiz, setRegularJokerUsedInQuiz] = useState(false);
  const [timeJokerUsedForQuestion, setTimeJokerUsedForQuestion] = useState(false);
  const [swapJokerUsedForQuestion, setSwapJokerUsedForQuestion] = useState(false);
  const [doubleJokerUsedForQuestion, setDoubleJokerUsedForQuestion] = useState(false);
  const [eliminatedOption, setEliminatedOption] = useState<AnswerOption | null>(null);
  const [jokerBusyKind, setJokerBusyKind] = useState<'time' | 'swap' | 'double' | 'eliminate' | null>(null);

  const startTimeRef = useRef<number>(Date.now());
  const lockedRef = useRef<boolean>(false);
  const issuedPromiseRef = useRef<Promise<void> | null>(null);
  const skipNextIssueRef = useRef<boolean>(false);
  const claimedBonusRef = useRef<string | null>(null);
  const baseTotalTimeMs = APP_CONFIG.questionTimeLimitSec * 1000;
  const totalTimeMsRef = useRef<number>(baseTotalTimeMs);

  useEffect(() => {
    setLocalQuestions(questions);
  }, [questions]);

  useEffect(() => {
    setActiveBonusQuestionId(bonusQuestionId);
  }, [bonusQuestionId]);

  const currentQuestion = localQuestions[index];
  const isCurrentBonus = Boolean(
    !duelId && submitPerQuestion && activeBonusQuestionId && currentQuestion?.id === activeBonusQuestionId
  );
  const totalTimeMs = totalTimeMsRef.current;
  const elapsedMsNow = Math.max(0, totalTimeMs - timeLeftMs);
  const secondsLeft = Math.ceil(timeLeftMs / 1000);
  const progressPct = Math.max(0, Math.min(100, (timeLeftMs / totalTimeMs) * 100));

  useEffect(() => {
    let active = true;
    api
      .getMyJokers(userId)
      .then((info) => {
        if (active) setJokerInfo(info);
      })
      .catch(() => {
        if (active) setJokerInfo(null);
      });
    return () => {
      active = false;
    };
  }, [userId]);

  useEffect(() => {
    window.scrollTo({ top: 0, left: 0, behavior: 'auto' });
    startTimeRef.current = Date.now();
    lockedRef.current = false;
    totalTimeMsRef.current = baseTotalTimeMs;
    setTimeJokerUsedForQuestion(false);
    setSwapJokerUsedForQuestion(false);
    setDoubleJokerUsedForQuestion(false);
    setEliminatedOption(null);
    setJokerBusyKind(null);
    setTimeLeftMs(baseTotalTimeMs);
    setSelected(null);
    setCurrentResult(null);
    setErrorMsg(null);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [index]);

  useEffect(() => {
    if (skipNextIssueRef.current) {
      skipNextIssueRef.current = false;
      issuedPromiseRef.current = null;
    } else if (currentQuestion?.id) {
      const issuePromise = api
        .markQuestionIssued(userId, currentQuestion.id, duelId, mode)
        .catch(() => {});
      if (isCurrentBonus && claimedBonusRef.current !== currentQuestion.id) {
        claimedBonusRef.current = currentQuestion.id;
        const claimPromise = api
          .claimDailyBonusQuestion(userId, currentQuestion.id)
          .catch(() => {});
        issuedPromiseRef.current = Promise.all([issuePromise, claimPromise]).then(() => {});
      } else {
        issuedPromiseRef.current = issuePromise;
      }
    } else {
      issuedPromiseRef.current = null;
    }

    const interval = window.setInterval(() => {
      if (lockedRef.current) return;
      const elapsed = Date.now() - startTimeRef.current;
      const remaining = Math.max(0, totalTimeMsRef.current - elapsed);
      setTimeLeftMs(remaining);
      if (remaining <= 0) {
        window.clearInterval(interval);
        void handleAnswer(null);
      }
    }, 80);

    return () => window.clearInterval(interval);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [index, currentQuestion?.id]);

  const timeJokersLeft = jokerInfo?.time_jokers ?? 0;
  const swapJokersLeft = jokerInfo?.swap_jokers ?? 0;
  const doubleJokersLeft = jokerInfo?.double_jokers ?? 0;
  const eliminateJokersLeft = jokerInfo?.eliminate_jokers ?? 0;
  const isYearlyChampion = Boolean(jokerInfo?.is_yearly_champion);
  const canUseAnyBeforeAnswer =
    !lockedRef.current && selected === null && !submitting && !finishing && timeLeftMs > 0;
  const jokerBusy = jokerBusyKind !== null;

  const handleUseTimeJoker = async () => {
    if (
      !currentQuestion ||
      !canUseAnyBeforeAnswer ||
      jokerBusy ||
      regularJokerUsedInQuiz ||
      timeJokerUsedForQuestion ||
      timeJokersLeft <= 0
    ) {
      return;
    }

    setJokerBusyKind('time');
    setErrorMsg(null);
    try {
      if (issuedPromiseRef.current) {
        await issuedPromiseRef.current;
      }
      const res = await api.useTimeJoker(userId, currentQuestion.id, duelId, mode);
      const bonusMs = res.bonus_seconds * 1000;
      totalTimeMsRef.current += bonusMs;
      setJokerInfo((prev) => (prev ? { ...prev, time_jokers: res.time_jokers_left } : prev));
      setTimeJokerUsedForQuestion(true);
      setRegularJokerUsedInQuiz(true);
      const elapsed = Date.now() - startTimeRef.current;
      setTimeLeftMs(Math.max(0, totalTimeMsRef.current - elapsed));
    } catch (err) {
      setErrorMsg(
        err instanceof Error ? err.message : 'Zeitjoker konnte nicht eingesetzt werden.'
      );
    } finally {
      setJokerBusyKind(null);
    }
  };

  const handleUseSwapJoker = async () => {
    if (
      !currentQuestion ||
      !canUseAnyBeforeAnswer ||
      jokerBusy ||
      regularJokerUsedInQuiz ||
      swapJokerUsedForQuestion ||
      eliminatedOption !== null ||
      swapJokersLeft <= 0
    ) {
      return;
    }

    setJokerBusyKind('swap');
    setErrorMsg(null);
    try {
      if (issuedPromiseRef.current) {
        await issuedPromiseRef.current;
      }
      const excludeIds = localQuestions.map((q) => q.id);
      const res = await api.useSwapJoker(userId, currentQuestion.id, duelId, mode, excludeIds);
      skipNextIssueRef.current = true;
      startTimeRef.current = Date.now();
      totalTimeMsRef.current = baseTotalTimeMs;
      setTimeLeftMs(baseTotalTimeMs);
      setLocalQuestions((prev) =>
        prev.map((q, i) => (i === index ? res.question : q))
      );
      setJokerInfo((prev) => (prev ? { ...prev, swap_jokers: res.swap_jokers_left } : prev));
      if (res.bonus_forfeited) {
        setActiveBonusQuestionId(null);
      }
      setSwapJokerUsedForQuestion(true);
      setRegularJokerUsedInQuiz(true);
    } catch (err) {
      setErrorMsg(
        err instanceof Error ? err.message : 'Tauschjoker konnte nicht eingesetzt werden.'
      );
    } finally {
      setJokerBusyKind(null);
    }
  };

  const handleUseDoubleJoker = async () => {
    if (
      !currentQuestion ||
      !canUseAnyBeforeAnswer ||
      jokerBusy ||
      regularJokerUsedInQuiz ||
      doubleJokerUsedForQuestion ||
      doubleJokersLeft <= 0
    ) {
      return;
    }

    setJokerBusyKind('double');
    setErrorMsg(null);
    try {
      if (issuedPromiseRef.current) {
        await issuedPromiseRef.current;
      }
      const res = await api.useDoubleJoker(userId, currentQuestion.id, duelId, mode);
      setJokerInfo((prev) => (prev ? { ...prev, double_jokers: res.double_jokers_left } : prev));
      setDoubleJokerUsedForQuestion(true);
      setRegularJokerUsedInQuiz(true);
    } catch (err) {
      setErrorMsg(
        err instanceof Error ? err.message : 'Doppelnjoker konnte nicht eingesetzt werden.'
      );
    } finally {
      setJokerBusyKind(null);
    }
  };

  const handleUseEliminateJoker = async () => {
    if (
      !currentQuestion ||
      !canUseAnyBeforeAnswer ||
      jokerBusy ||
      eliminatedOption !== null ||
      !isYearlyChampion ||
      eliminateJokersLeft <= 0
    ) {
      return;
    }

    setJokerBusyKind('eliminate');
    setErrorMsg(null);
    try {
      if (issuedPromiseRef.current) {
        await issuedPromiseRef.current;
      }
      const res = await api.useEliminateJoker(userId, currentQuestion.id, duelId, mode);
      setEliminatedOption(res.eliminated_option);
      setJokerInfo((prev) =>
        prev
          ? {
              ...prev,
              eliminate_jokers: res.eliminate_jokers_left,
              eliminate_used_this_week: true,
            }
          : prev
      );
    } catch (err) {
      setErrorMsg(
        err instanceof Error ? err.message : 'Ausschlussjoker konnte nicht eingesetzt werden.'
      );
    } finally {
      setJokerBusyKind(null);
    }
  };

  const handleAnswer = async (option: AnswerOption | null) => {
    if (lockedRef.current || !currentQuestion) return;
    lockedRef.current = true;
    const elapsedMs = Math.min(totalTimeMsRef.current, Math.max(0, Date.now() - startTimeRef.current));
    setSelected(option);

    if (!submitPerQuestion) {
      // Duel / Daily Challenge mode: atomically lock answer + server-side elapsed time IMMEDIATELY on tap
      const lockPromise =
        duelId || recordServerTimeOnTap
          ? (async () => {
              if (issuedPromiseRef.current) {
                await issuedPromiseRef.current;
              }
              try {
                await api.lockQuestionAnswer(userId, currentQuestion.id, option, duelId);
              } catch {
                // Einmaliger Retry, falls markQuestionIssued zuvor kurz fehlgeschlagen war
                await api.markQuestionIssued(userId, currentQuestion.id, duelId, mode);
                await api.lockQuestionAnswer(userId, currentQuestion.id, option, duelId);
              }
            })()
          : Promise.resolve();

      const entry: RecordedAnswer = {
        question_id: currentQuestion.id,
        selected_option: option,
        elapsed_ms: elapsedMs,
      };
      const nextRecorded = [...recordedAnswers, entry];

      window.setTimeout(async () => {
        try {
          await lockPromise;
        } catch (err) {
          setErrorMsg(
            err instanceof Error
              ? err.message
              : 'Antwort konnte nicht serverseitig gespeichert werden.'
          );
          lockedRef.current = false;
          setSelected(null);
          return;
        }

        setRecordedAnswers(nextRecorded);
        if (index + 1 >= questions.length) {
          setFinishing(true);
          try {
            await onComplete(nextRecorded);
          } catch (err) {
            setErrorMsg(err instanceof Error ? err.message : 'Fehler beim Speichern.');
            setFinishing(false);
          }
        } else {
          setIndex((prev) => prev + 1);
        }
      }, 450);
      return;
    }

    // Solo mode: immediately verify & score on server using server-side issued_at
    setSubmitting(true);
    try {
      if (issuedPromiseRef.current) {
        await issuedPromiseRef.current;
      }
      const result = await api.submitAnswer(
        userId,
        currentQuestion.id,
        option,
        elapsedMs,
        mode,
        topicId,
        isStreakEligible
      );
      setCurrentResult(result);
      if (isStreakEligible && typeof result.streak_progress === 'number') {
        setLiveStreakProgress(result.streak_progress);
        setLiveStreakCurrent(result.streak_current ?? 0);
      }
      setRecordedAnswers((prev) => [
        ...prev,
        {
          question_id: currentQuestion.id,
          selected_option: option,
          elapsed_ms: elapsedMs,
          result,
        },
      ]);
    } catch (err) {
      setErrorMsg(err instanceof Error ? err.message : 'Antwort konnte nicht geprüft werden.');
    } finally {
      setSubmitting(false);
    }
  };

  const handleNext = async () => {
    window.scrollTo({ top: 0, left: 0, behavior: 'auto' });
    if (index + 1 >= questions.length) {
      setFinishing(true);
      const results = recordedAnswers
        .map((a) => a.result)
        .filter((r): r is AnswerSubmissionResult => Boolean(r));
      await onComplete(recordedAnswers, results);
      setFinishing(false);
    } else {
      setIndex((prev) => prev + 1);
    }
  };

  if (!currentQuestion) {
    return (
      <div className="card p-6 text-center">
        <p className="text-sm text-ink-muted">Keine Fragen verfügbar.</p>
      </div>
    );
  }

  const diffMeta = DIFFICULTY_META[currentQuestion.difficulty];

  const getOptionText = (opt: AnswerOption): string => {
    switch (opt) {
      case 'A':
        return currentQuestion.option_a;
      case 'B':
        return currentQuestion.option_b;
      case 'C':
        return currentQuestion.option_c;
      case 'D':
        return currentQuestion.option_d;
    }
  };

  const getButtonStyle = (opt: AnswerOption): string => {
    const base =
      'w-full flex items-center gap-2.5 sm:gap-3.5 rounded-xl sm:rounded-2xl border px-3 py-2.5 sm:p-3.5 text-left text-[13.5px] sm:text-base font-medium transition-colors min-h-[46px] sm:min-h-[56px] active:scale-[0.99] focus:outline-none focus-visible:ring-2 focus-visible:ring-brand/40';

    if (!submitPerQuestion) {
      if (selected === opt) {
        return `${base} border-brand bg-brand-soft/60 text-brand-dark`;
      }
      if (selected !== null) {
        return `${base} border-slate-200 bg-slate-50 text-ink-subtle`;
      }
      return `${base} border-slate-200 bg-white text-ink [@media(hover:hover)]:hover:border-brand/50 [@media(hover:hover)]:hover:bg-slate-50`;
    }

    if (!currentResult) {
      if (selected === opt && submitting) {
        return `${base} border-brand bg-brand-soft/40 text-brand-dark`;
      }
      return `${base} border-slate-200 bg-white text-ink [@media(hover:hover)]:hover:border-brand/50 [@media(hover:hover)]:hover:bg-slate-50 disabled:cursor-default`;
    }

    if (opt === currentResult.correct_option) {
      return `${base} border-correct bg-correct-soft text-correct`;
    }
    if (selected === opt && !currentResult.is_correct) {
      return `${base} border-wrong bg-wrong-soft text-wrong`;
    }
    return `${base} border-slate-200 bg-slate-50 text-ink-subtle opacity-75`;
  };

  return (
    <>
      <div
        className={`space-y-2.5 sm:space-y-3 animate-fade-in ${
          submitPerQuestion && currentResult ? 'pb-20 md:pb-0' : ''
        }`}
      >
      {poolReset && index === 0 && (
        <div className="flex items-start gap-2 rounded-xl border border-amber-200 bg-amberwarm-soft px-3 py-2 text-xs text-amberwarm">
          <RotateCcw className="mt-0.5 h-3.5 w-3.5 shrink-0" />
          <span>
            Alle Fragen in diesem Pool wurden beantwortet – der Pool wurde frisch zurückgesetzt!
          </span>
        </div>
      )}

      {/* Top Meta Bar */}
      <div className="flex items-center justify-between gap-2">
        <div className="flex min-w-0 items-center gap-1.5 text-xs sm:text-sm font-semibold text-ink">
          <span className="shrink-0">
            Frage {index + 1}/{questions.length}
          </span>
          <span className="text-slate-300">•</span>
          <span className="truncate text-ink-muted">{topicLabel}</span>
          {mode === 'mixed' && (
            <span className="shrink-0 rounded-full bg-brand-soft px-1.5 py-0.5 text-[10px] font-bold text-brand-dark sm:text-[11px]">
              1.5×
            </span>
          )}
          {isStreakEligible && (
            <span
              className="inline-flex shrink-0 items-center gap-0.5 rounded-full border border-amber-300/70 bg-amber-50 px-1.5 py-0.5 text-[10px] font-bold text-amber-800 tabular-nums dark:border-amber-500/40 dark:bg-amber-950/60 dark:text-amber-300 sm:text-[11px]"
              title={`Aktuelle Serie: ${liveStreakCurrent} in Folge (+25 % Bonus alle 5 Richtige)`}
            >
              <Flame className="h-3 w-3 text-amber-500" />
              {liveStreakProgress}/5
            </span>
          )}
          {mode === 'mixed_8' && (
            <span className="shrink-0 rounded-full bg-accent-soft px-1.5 py-0.5 text-[10px] font-bold text-amber-800 sm:text-[11px]">
              1.2×
            </span>
          )}
        </div>

        <div className="flex shrink-0 items-center gap-2">
          <span
            className={`inline-flex items-center rounded-full border px-2 py-0.5 text-[11px] font-semibold sm:px-2.5 sm:text-xs ${diffMeta.badgeClass}`}
          >
            {diffMeta.label} • Basis {diffMeta.basePoints} P.
          </span>
          {onCancel && !finishing && (
            <button
              type="button"
              onClick={onCancel}
              className="text-xs font-medium text-ink-subtle hover:text-ink"
            >
              Abbrechen
            </button>
          )}
        </div>
      </div>

      {/* Segmented Question Progress Bar */}
      {questions.length > 1 && (
        <div
          className="flex items-center gap-1"
          role="progressbar"
          aria-valuenow={Math.min(index + (currentResult ? 1 : 0), questions.length)}
          aria-valuemin={0}
          aria-valuemax={questions.length}
          aria-label={`Fortschritt: Frage ${index + 1} von ${questions.length}`}
        >
          {questions.map((q, i) => {
            const recorded = recordedAnswers[i];
            const isCurrent = i === index;
            let barClass = 'bg-slate-200/80 dark:bg-slate-700/70';

            if (recorded) {
              if (submitPerQuestion && recorded.result) {
                barClass = recorded.result.is_correct ? 'bg-correct' : 'bg-wrong/75';
              } else {
                barClass = 'bg-brand';
              }
            } else if (isCurrent) {
              barClass = 'bg-brand/60 ring-1 ring-brand/30';
            }

            return (
              <span
                key={q.id || i}
                className={`h-1.5 flex-1 rounded-full transition-all duration-300 ease-out ${barClass}`}
              />
            );
          })}
        </div>
      )}

      {/* Countdown Bar + Question + Answers */}
      <div
        className={`card p-3 sm:p-5 transition-colors ${
          isCurrentBonus
            ? 'border-amber-400/80 ring-1 ring-amber-300/60 dark:border-amber-400/60 dark:ring-amber-500/35'
            : ''
        }`}
      >
        {isCurrentBonus && (
          <div className="mb-2.5 flex flex-wrap items-center justify-between gap-2 rounded-xl border border-amber-300/80 bg-gradient-to-r from-amber-50 via-yellow-50/80 to-amber-50 px-3 py-1.5 text-[11px] font-bold text-amber-900 dark:border-amber-500/45 dark:from-amber-950/60 dark:via-amber-900/40 dark:to-amber-950/60 dark:text-amber-200">
            <span className="inline-flex items-center gap-1.5">
              <Star className="h-3.5 w-3.5 fill-amber-400 text-amber-500" />
              <span>Bonus-Frage des Tages</span>
            </span>
            <span className="rounded-full bg-amber-200/70 px-2 py-0.5 text-[10px] font-extrabold text-amber-900 dark:bg-amber-500/25 dark:text-amber-200">
              +60 Extra-Punkte
            </span>
          </div>
        )}
        <div className="mb-2.5 sm:mb-3.5 flex items-center gap-2.5">
          <div
            className={`flex items-center gap-1 text-xs font-bold tabular-nums ${
              secondsLeft <= 8 ? 'text-wrong' : 'text-ink-muted'
            }`}
          >
            <Clock className="h-3.5 w-3.5 sm:h-4 sm:w-4" />
            <span>{secondsLeft}s</span>
          </div>
          <div className="h-2 flex-1 overflow-hidden rounded-full bg-slate-100">
            <div
              className={`h-full rounded-full transition-all duration-100 ${
                secondsLeft <= 8
                  ? 'bg-wrong'
                  : secondsLeft <= 15
                  ? 'bg-amber-500'
                  : 'bg-brand'
              }`}
              style={{ width: `${progressPct}%` }}
            />
          </div>
          {elapsedMsNow < APP_CONFIG.speedBonusThresholdSec * 1000 && (
            <span className="hidden items-center gap-1 rounded-full bg-amber-50 px-2 py-0.5 text-[11px] font-semibold text-amber-700 sm:inline-flex">
              <Zap className="h-3 w-3" />
              Speed-Bonus
            </span>
          )}
        </div>

        {/* Joker-Leiste (immer vor der Antwort & solange die Zeit läuft; max. 1 regulärer Joker pro Quiz + optional Jahresjoker) */}
        {jokerInfo &&
          (timeJokersLeft > 0 ||
            swapJokersLeft > 0 ||
            doubleJokersLeft > 0 ||
            isYearlyChampion ||
            timeJokerUsedForQuestion ||
            swapJokerUsedForQuestion ||
            doubleJokerUsedForQuestion ||
            eliminatedOption !== null) && (
            <div className="mb-3 flex flex-wrap items-center gap-1.5">
              {(timeJokersLeft > 0 || timeJokerUsedForQuestion) && (
                <button
                  type="button"
                  disabled={
                    !canUseAnyBeforeAnswer ||
                    jokerBusy ||
                    regularJokerUsedInQuiz ||
                    timeJokerUsedForQuestion ||
                    timeJokersLeft <= 0
                  }
                  onClick={() => void handleUseTimeJoker()}
                  className={`inline-flex shrink-0 items-center gap-1 rounded-full border px-2.5 py-1 text-[11px] font-bold transition-colors ${
                    timeJokerUsedForQuestion
                      ? 'border-emerald-300 bg-emerald-50 text-emerald-700 dark:border-emerald-500/40 dark:bg-emerald-950/50 dark:text-emerald-300'
                      : 'border-brand/40 bg-brand-soft text-brand-dark hover:bg-brand hover:text-white disabled:cursor-not-allowed disabled:opacity-45'
                  }`}
                  title={
                    timeJokerUsedForQuestion
                      ? `Zeitjoker aktiv (+${APP_CONFIG.timeJokerBonusSec} Sek.)`
                      : regularJokerUsedInQuiz
                      ? 'Pro Quiz ist regulär nur 1 Joker einsetzbar.'
                      : `Zeitjoker: +${APP_CONFIG.timeJokerBonusSec} Sek. für diese Frage (${timeJokersLeft} verfügbar)`
                  }
                >
                  <Timer className="h-3 w-3" />
                  <span>
                    {timeJokerUsedForQuestion
                      ? `+${APP_CONFIG.timeJokerBonusSec}s aktiv`
                      : jokerBusyKind === 'time'
                      ? '…'
                      : `Zeit (${timeJokersLeft})`}
                  </span>
                </button>
              )}

              {(swapJokersLeft > 0 || swapJokerUsedForQuestion) && (
                <button
                  type="button"
                  disabled={
                    !canUseAnyBeforeAnswer ||
                    jokerBusy ||
                    regularJokerUsedInQuiz ||
                    swapJokerUsedForQuestion ||
                    eliminatedOption !== null ||
                    swapJokersLeft <= 0
                  }
                  onClick={() => void handleUseSwapJoker()}
                  className={`inline-flex shrink-0 items-center gap-1 rounded-full border px-2.5 py-1 text-[11px] font-bold transition-colors ${
                    swapJokerUsedForQuestion
                      ? 'border-emerald-300 bg-emerald-50 text-emerald-700 dark:border-emerald-500/40 dark:bg-emerald-950/50 dark:text-emerald-300'
                      : 'border-sky-300 bg-sky-50 text-sky-800 hover:bg-sky-600 hover:text-white disabled:cursor-not-allowed disabled:opacity-45 dark:border-sky-500/40 dark:bg-sky-950/50 dark:text-sky-200'
                  }`}
                  title={
                    swapJokerUsedForQuestion
                      ? 'Frage wurde getauscht'
                      : eliminatedOption !== null
                      ? 'Ausschlussjoker bereits aktiv — erst tauschen, dann ausschließen.'
                      : regularJokerUsedInQuiz
                      ? 'Pro Quiz ist regulär nur 1 Joker einsetzbar.'
                      : isCurrentBonus
                      ? `Tauschjoker: Achtung – beim Tauschen verfallen die +60 Bonus-Punkte! (${swapJokersLeft} verfügbar)`
                      : `Tauschjoker: Neue Frage aus Standardthemen bei gleicher Schwierigkeit (${swapJokersLeft} verfügbar)`
                  }
                >
                  <RefreshCw className="h-3 w-3" />
                  <span>
                    {swapJokerUsedForQuestion
                      ? 'Getauscht'
                      : jokerBusyKind === 'swap'
                      ? '…'
                      : `Tausch (${swapJokersLeft})`}
                  </span>
                </button>
              )}

              {(doubleJokersLeft > 0 || doubleJokerUsedForQuestion) && (
                <button
                  type="button"
                  disabled={
                    !canUseAnyBeforeAnswer ||
                    jokerBusy ||
                    regularJokerUsedInQuiz ||
                    doubleJokerUsedForQuestion ||
                    doubleJokersLeft <= 0
                  }
                  onClick={() => void handleUseDoubleJoker()}
                  className={`inline-flex shrink-0 items-center gap-1 rounded-full border px-2.5 py-1 text-[11px] font-bold transition-colors ${
                    doubleJokerUsedForQuestion
                      ? 'border-emerald-300 bg-emerald-50 text-emerald-700 dark:border-emerald-500/40 dark:bg-emerald-950/50 dark:text-emerald-300'
                      : 'border-purple-300 bg-purple-50 text-purple-800 hover:bg-purple-600 hover:text-white disabled:cursor-not-allowed disabled:opacity-45 dark:border-purple-500/40 dark:bg-purple-950/50 dark:text-purple-200'
                  }`}
                  title={
                    doubleJokerUsedForQuestion
                      ? 'Doppelnjoker aktiv (2× Basispunkte, Extras danach obendrauf)'
                      : regularJokerUsedInQuiz
                      ? 'Pro Quiz ist regulär nur 1 Joker einsetzbar.'
                      : `Doppelnjoker: verdoppelt nur die regulären Basispunkte – Extras kommen danach obendrauf (${doubleJokersLeft} verfügbar)`
                  }
                >
                  <Sparkles className="h-3 w-3" />
                  <span>
                    {doubleJokerUsedForQuestion
                      ? '2× aktiv'
                      : jokerBusyKind === 'double'
                      ? '…'
                      : `2× (${doubleJokersLeft})`}
                  </span>
                </button>
              )}

              {(isYearlyChampion || eliminatedOption !== null) && (
                <button
                  type="button"
                  disabled={
                    !canUseAnyBeforeAnswer ||
                    jokerBusy ||
                    eliminatedOption !== null ||
                    eliminateJokersLeft <= 0
                  }
                  onClick={() => void handleUseEliminateJoker()}
                  className={`inline-flex shrink-0 items-center gap-1 rounded-full border px-2.5 py-1 text-[11px] font-bold transition-colors ${
                    eliminatedOption !== null
                      ? 'border-amber-300 bg-amber-100 text-amber-800 dark:border-amber-500/40 dark:bg-amber-950/60 dark:text-amber-200'
                      : 'border-amber-400 bg-amber-50 text-amber-800 hover:bg-amber-500 hover:text-white disabled:cursor-not-allowed disabled:opacity-45 dark:border-amber-500/50 dark:bg-amber-950/40 dark:text-amber-200'
                  }`}
                  title={
                    eliminatedOption !== null
                      ? `Ausschlussjoker aktiv (Antwort ${eliminatedOption} ausgeblendet)`
                      : eliminateJokersLeft <= 0
                      ? 'Jahresjoker für diese Woche bereits genutzt (Reset Montag 00:00 Uhr)'
                      : 'Jahresjoker (Champion-Bonus): Blendet 1 falsche Antwort aus. Kombinierbar mit anderen Jokern!'
                  }
                >
                  <Ban className="h-3 w-3" />
                  <span>
                    {eliminatedOption !== null
                      ? `${eliminatedOption} raus`
                      : jokerBusyKind === 'eliminate'
                      ? '…'
                      : `Ausschluss (${eliminateJokersLeft}/1)`}
                  </span>
                </button>
              )}
            </div>
          )}

        {/* Question */}
        <p className="mb-0.5 text-[11px] font-semibold uppercase tracking-wide text-ink-subtle">
          {currentQuestion.topic_name}
        </p>
        <h2 className="text-[15px] font-bold leading-snug text-ink sm:text-lg">
          {currentQuestion.question_text}
        </h2>

        {/* Answer Options */}
        <div
          key={currentQuestion.id}
          className="mt-3 sm:mt-4 grid grid-cols-1 gap-2 sm:grid-cols-2 sm:gap-2.5"
        >
          {OPTION_KEYS.map((opt) => {
            const isEliminated = eliminatedOption === opt;
            let badgeClass =
              'border-brand/35 bg-brand-soft/70 text-brand-dark dark:border-teal-400/50 dark:bg-teal-500/20 dark:text-teal-200';
            if (isEliminated && !(submitPerQuestion && currentResult)) {
              badgeClass =
                'border-slate-200 bg-slate-100 text-slate-400 dark:border-slate-700 dark:bg-slate-800 dark:text-slate-500';
            } else if (submitPerQuestion && currentResult) {
              if (opt === currentResult.correct_option) {
                badgeClass = 'border-correct/50 bg-correct/20 text-correct';
              } else if (selected === opt && !currentResult.is_correct) {
                badgeClass = 'border-wrong/50 bg-wrong/20 text-wrong';
              } else {
                badgeClass =
                  'border-borderline bg-slate-100 text-ink-subtle dark:bg-slate-800 dark:text-slate-400';
              }
            } else if (!submitPerQuestion && selected === opt) {
              badgeClass = 'border-brand bg-brand text-white';
            }

            return (
              <button
                key={`${currentQuestion.id}-${opt}`}
                type="button"
                disabled={selected !== null || submitting || finishing || isEliminated}
                onClick={(e) => {
                  e.currentTarget.blur();
                  void handleAnswer(opt);
                }}
                className={
                  isEliminated && !(submitPerQuestion && currentResult)
                    ? 'w-full flex items-center gap-2.5 sm:gap-3.5 rounded-xl sm:rounded-2xl border border-dashed border-slate-200 bg-slate-50/70 px-3 py-2.5 sm:p-3.5 text-left text-[13.5px] sm:text-base font-medium min-h-[46px] sm:min-h-[56px] text-slate-400 line-through opacity-50 cursor-not-allowed dark:border-slate-700 dark:bg-slate-800/40 dark:text-slate-500'
                    : getButtonStyle(opt)
                }
              >
                <span
                  className={`flex h-7 w-7 sm:h-8 sm:w-8 shrink-0 items-center justify-center rounded-lg border text-xs font-extrabold ${badgeClass}`}
                >
                  {opt}
                </span>
                <span className="flex-1 leading-snug">{getOptionText(opt)}</span>
                {submitPerQuestion && currentResult && opt === currentResult.correct_option && (
                  <CheckCircle2 className="h-5 w-5 shrink-0 text-correct" />
                )}
                {submitPerQuestion &&
                  currentResult &&
                  selected === opt &&
                  !currentResult.is_correct &&
                  opt !== currentResult.correct_option && (
                    <XCircle className="h-5 w-5 shrink-0 text-wrong" />
                  )}
              </button>
            );
          })}
        </div>

        {errorMsg && (
          <div className="mt-3 rounded-xl border border-red-200 bg-wrong-soft px-3 py-2 text-xs sm:text-sm text-wrong">
            {errorMsg}
          </div>
        )}

        {/* Solo Immediate Feedback */}
        {submitPerQuestion && currentResult && (
          <div className="mt-3 space-y-2.5 border-t border-slate-100 pt-3 animate-fade-in">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <div className="flex items-center gap-1.5">
                {currentResult.is_correct ? (
                  <>
                    <CheckCircle2 className="h-4 w-4 sm:h-5 sm:w-5 text-correct" />
                    <span className="text-xs sm:text-sm font-bold text-correct">Richtig beantwortet!</span>
                  </>
                ) : (
                  <>
                    <XCircle className="h-4 w-4 sm:h-5 sm:w-5 text-wrong" />
                    <span className="text-xs sm:text-sm font-bold text-wrong">
                      {selected === null || selected === currentResult.correct_option
                        ? 'Zeit abgelaufen!'
                        : `Leider falsch (Richtig: ${currentResult.correct_option})`}
                    </span>
                  </>
                )}
              </div>

              <div className="flex items-center gap-1.5">
                {currentResult.double_joker_used && (
                  <span className="inline-flex items-center gap-1 rounded-full bg-purple-50 px-2 py-0.5 text-[11px] font-semibold text-purple-700 dark:bg-purple-950/60 dark:text-purple-300">
                    <Sparkles className="h-3 w-3" />2× Doppeln
                  </span>
                )}
                {currentResult.speed_bonus > 0 && (
                  <span className="inline-flex items-center gap-1 rounded-full bg-amber-50 px-2 py-0.5 text-[11px] font-semibold text-amber-700">
                    <Zap className="h-3 w-3" />+{currentResult.speed_bonus} Speed
                  </span>
                )}
                <span className="rounded-full bg-slate-100 px-2.5 py-0.5 text-xs font-bold text-ink">
                  +{currentResult.points_earned} P.
                </span>
              </div>
            </div>

            {currentResult.streak_triggered && (currentResult.streak_bonus ?? 0) > 0 && (
              <div className="flex items-center gap-2 rounded-xl border border-amber-300/80 bg-amber-50 px-3 py-2 text-xs font-bold text-amber-800 dark:border-amber-500/45 dark:bg-amber-950/60 dark:text-amber-200 animate-pb-pop">
                <Flame className="h-4 w-4 shrink-0 text-amber-500" />
                <span>
                  Streak geschafft ({currentResult.streak_current} in Folge)! +{currentResult.streak_bonus} Extrapunkte (+25 % auf die 5er-Serie)
                </span>
              </div>
            )}

            {currentResult.is_bonus_question && (currentResult.bonus_question_points ?? 0) > 0 && (
              <div className="flex items-center gap-2 rounded-xl border border-amber-400/80 bg-gradient-to-r from-amber-50 via-yellow-50 to-amber-50 px-3 py-2 text-xs font-bold text-amber-900 dark:border-amber-500/50 dark:from-amber-950/65 dark:via-amber-900/50 dark:to-amber-950/65 dark:text-amber-200 animate-pb-pop">
                <Star className="h-4 w-4 shrink-0 fill-amber-400 text-amber-500" />
                <span>
                  Bonus-Frage gemeistert: +{currentResult.bonus_question_points} Pkt.!
                </span>
              </div>
            )}

            {currentResult.explanation && (
              <div className="flex items-start gap-2 rounded-xl bg-slate-50 p-2.5 text-xs leading-relaxed text-ink-muted">
                <Info className="mt-0.5 h-3.5 w-3.5 shrink-0 text-ink-subtle" />
                <span>{currentResult.explanation}</span>
              </div>
            )}

            <div className="hidden md:block">
              <button
                type="button"
                disabled={finishing}
                onClick={() => void handleNext()}
                className="btn-primary w-full py-3"
              >
                <span>
                  {index + 1 >= questions.length
                    ? 'Ergebnis anzeigen'
                    : 'Nächste Frage'}
                </span>
                <ArrowRight className="h-4 w-4" />
              </button>
            </div>
          </div>
        )}

        {!submitPerQuestion && finishing && (
          <div className="mt-5 text-center text-sm font-medium text-ink-muted">
            Duellrunde wird ausgewertet…
          </div>
        )}
      </div>
    </div>

      {submitPerQuestion && currentResult && (
        <div className="fixed bottom-[64px] left-0 right-0 z-20 border-t border-borderline bg-canvas/95 px-4 py-2.5 shadow-[0_-4px_12px_rgba(15,23,42,0.08)] backdrop-blur-sm md:hidden">
          <div className="mx-auto max-w-4xl">
            <button
              type="button"
              disabled={finishing}
              onClick={() => void handleNext()}
              className="btn-primary w-full py-2.5"
            >
              <span>
                {index + 1 >= questions.length
                  ? 'Ergebnis anzeigen'
                  : 'Nächste Frage'}
              </span>
              <ArrowRight className="h-4 w-4" />
            </button>
          </div>
        </div>
      )}
    </>
  );
};
