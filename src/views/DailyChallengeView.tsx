import React, { useCallback, useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import {
  ArrowLeft,
  CalendarCheck2,
  CheckCircle2,
  ChevronDown,
  ChevronUp,
  Flame,
  Info,
  Play,
  Trophy,
  Users,
  XCircle,
  FileDown,
  Sparkles,
} from 'lucide-react';
import { api } from '../lib/api';
import { downloadReviewPdf } from '../lib/reviewPdf';
import { DIFFICULTY_META, formatGermanNumber } from '../lib/scoring';
import {
  evaluatePersonalBest,
  getRoundFeedback,
  type PersonalBestResult,
} from '../lib/microFeedback';
import { QuizEngine } from '../components/QuizEngine';
import type {
  AnswerOption,
  DailyChallengeStatus,
  DailyChallengeSubmitResult,
  PlayerProfile,
  QuizQuestion,
  RecordedAnswer,
} from '../types';

interface DailyChallengeViewProps {
  player: PlayerProfile;
}

type DailyPhase = 'loading' | 'intro' | 'playing' | 'summary' | 'already_done';

function getOptionLabel(q: QuizQuestion, opt: AnswerOption | '' | null): string {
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

export const DailyChallengeView: React.FC<DailyChallengeViewProps> = ({ player }) => {
  const [phase, setPhase] = useState<DailyPhase>('loading');
  const [status, setStatus] = useState<DailyChallengeStatus | null>(null);
  const [questions, setQuestions] = useState<QuizQuestion[]>([]);
  const [submitResult, setSubmitResult] = useState<DailyChallengeSubmitResult | null>(null);
  const [personalBest, setPersonalBest] = useState<PersonalBestResult | null>(null);
  const [reviewOpen, setReviewOpen] = useState(false);
  const [starting, setStarting] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const loadStatus = useCallback(async () => {
    setError(null);
    try {
      const s = await api.getDailyChallengeStatus(player.id);
      setStatus(s);
      setPhase(s.completed_today ? 'already_done' : 'intro');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Status konnte nicht geladen werden.');
      setPhase('intro');
    }
  }, [player.id]);

  useEffect(() => {
    void loadStatus();
  }, [loadStatus]);

  const handleStart = async () => {
    setStarting(true);
    setError(null);
    try {
      const payload = await api.startDailyChallenge(player.id);
      if (!payload.questions || payload.questions.length === 0) {
        setError('Heute sind leider keine Fragen für die Challenge verfügbar.');
        return;
      }
      setQuestions(payload.questions);
      setStatus((prev) =>
        prev
          ? { ...prev, participants_count: payload.participants_count }
          : prev
      );
      setPhase('playing');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Challenge konnte nicht gestartet werden.');
      void loadStatus();
    } finally {
      setStarting(false);
    }
  };

  const handleComplete = async (answers: RecordedAnswer[]) => {
    setError(null);
    const res = await api.submitDailyChallenge(
      player.id,
      answers.map((a) => ({
        question_id: a.question_id,
        selected_option: a.selected_option,
        elapsed_ms: a.elapsed_ms,
      }))
    );
    setSubmitResult(res);
    setReviewOpen(false);
    setStatus({
      challenge_date: res.challenge_date,
      completed_today: true,
      current_streak: res.streak_day,
      participants_count: res.participants_count,
      today_correct: res.correct_count,
      today_points: res.points_earned,
      today_bonus: res.bonus_awarded,
      today_streak_day: res.streak_day,
    });
    setPersonalBest(evaluatePersonalBest(player.id, 'daily', res.points_earned));
    setPhase('summary');
  };

  const renderStreakPills = (currentDay: number) => (
    <div className="mt-4 flex items-center justify-center gap-2">
      {[1, 2, 3].map((day) => {
        const active = currentDay >= day;
        const isBonusDay = day === 3;
        return (
          <div
            key={day}
            className={`flex flex-col items-center rounded-xl border px-3 py-2 text-xs font-bold transition-colors ${
              active
                ? isBonusDay
                  ? 'border-amber-400 bg-amber-100 text-amber-800 dark:border-amber-500/60 dark:bg-amber-900/50 dark:text-amber-200'
                  : 'border-brand/40 bg-brand-soft text-brand-dark dark:border-brand/50 dark:bg-brand/20 dark:text-brand'
                : 'border-slate-200 bg-slate-50 text-ink-subtle dark:border-slate-700 dark:bg-slate-800/60'
            }`}
          >
            <span>Tag {day}</span>
            <span className="mt-0.5 text-[10px] font-semibold">
              {isBonusDay ? '+200 P.' : active ? '✓' : '○'}
            </span>
          </div>
        );
      })}
    </div>
  );

  if (phase === 'loading') {
    return (
      <div className="mx-auto max-w-lg animate-fade-in">
        <div className="card p-8 text-center text-sm text-ink-muted">
          Tägliche Challenge wird geladen…
        </div>
      </div>
    );
  }

  if (phase === 'playing') {
    return (
      <QuizEngine
        userId={player.id}
        questions={questions}
        mode="mixed"
        topicId={null}
        topicLabel="Tägliche Challenge • 1.5×"
        submitPerQuestion={false}
        recordServerTimeOnTap={true}
        onComplete={handleComplete}
        onCancel={() => {
          setQuestions([]);
          void loadStatus();
        }}
      />
    );
  }

  if (phase === 'summary' && submitResult) {
    const bonusHit = submitResult.bonus_awarded > 0;
    const isNewBest = Boolean(personalBest?.isNewBest);
    const feedback = getRoundFeedback({
      correct: submitResult.correct_count,
      total: submitResult.total_questions,
      seed: submitResult.points_earned,
    });
    return (
      <div className="mx-auto max-w-lg animate-fade-in">
        <div className="card p-6 text-center sm:p-8">
          <div
            className={`mx-auto mb-3 flex h-14 w-14 items-center justify-center rounded-2xl ${
              bonusHit || isNewBest
                ? 'bg-amber-100 text-amber-600 ring-2 ring-amber-300/70 animate-pb-pop dark:bg-amber-900/50 dark:text-amber-300 dark:ring-amber-500/40'
                : 'bg-correct-soft text-correct'
            }`}
          >
            {bonusHit || isNewBest ? (
              <Trophy className="h-7 w-7" />
            ) : (
              <CheckCircle2 className="h-7 w-7" />
            )}
          </div>
          {isNewBest && (
            <div className="mb-2 inline-flex items-center gap-1.5 rounded-full border border-amber-300/80 bg-gradient-to-r from-amber-50 via-yellow-50 to-amber-50 px-3 py-1 text-[11px] font-extrabold text-amber-800 shadow-sm animate-pb-pop animate-pb-shimmer dark:border-amber-500/50 dark:from-amber-950/70 dark:via-amber-900/60 dark:to-amber-950/70 dark:text-amber-200">
              <Sparkles className="h-3.5 w-3.5 text-amber-500" />
              <span>
                Neue Tageschallenge-Bestleistung!
                {personalBest?.previousBest !== null && personalBest?.previousBest !== undefined
                  ? ` (bisher ${formatGermanNumber(personalBest.previousBest)} P.)`
                  : ''}
              </span>
            </div>
          )}
          <h1 className="text-2xl font-extrabold text-ink">
            {bonusHit ? '3-Tage-Streak geschafft! 🎉' : feedback.headline}
          </h1>
          <p className="mt-1 text-sm font-medium text-ink-muted">
            {bonusHit
              ? 'Du warst 3 Tage in Folge dabei und hast +200 Bonuspunkte erhalten! Morgen startet die nächste Serie wieder bei Tag 1.'
              : feedback.message}
          </p>
          {!bonusHit && (
            <p className="mt-1 text-xs text-ink-subtle">
              Tag {submitResult.streak_day} von 3 geschafft – bleib dran für +200 Bonuspunkte!
            </p>
          )}

          {renderStreakPills(submitResult.streak_day)}

          <div className="mt-6 grid grid-cols-2 gap-3">
            <div className="rounded-xl border border-slate-200 bg-slate-50 p-3 dark:border-slate-700 dark:bg-slate-800/60">
              <div className="text-2xl font-extrabold tabular-nums text-brand">
                +{formatGermanNumber(submitResult.points_earned + submitResult.bonus_awarded)}
              </div>
              <div className="mt-0.5 text-[11px] font-medium text-ink-subtle">
                Punkte{bonusHit ? ' (inkl. +200 Bonus)' : ''}
              </div>
            </div>
            <div className="rounded-xl border border-slate-200 bg-slate-50 p-3 dark:border-slate-700 dark:bg-slate-800/60">
              <div className="text-2xl font-extrabold tabular-nums text-ink">
                {submitResult.correct_count}/{submitResult.total_questions}
              </div>
              <div className="mt-0.5 text-[11px] font-medium text-ink-subtle">Richtig</div>
            </div>
          </div>

          <div className="mt-4 inline-flex items-center gap-1.5 rounded-full border border-slate-200 bg-slate-50 px-3 py-1 text-xs font-medium text-ink-muted dark:border-slate-700 dark:bg-slate-800">
            <Users className="h-3.5 w-3.5 text-brand" />
            <span>
              Schon <strong>{submitResult.participants_count}</strong>{' '}
              {submitResult.participants_count === 1 ? 'Spieler hat' : 'Spieler haben'} heute teilgenommen
            </span>
          </div>

          <div className="mt-5 text-left">
            <button
              type="button"
              onClick={() => setReviewOpen((prev) => !prev)}
              aria-expanded={reviewOpen}
              className="flex w-full items-center justify-between gap-2 rounded-xl border border-slate-200 bg-slate-50 px-3.5 py-2.5 text-xs font-semibold text-ink transition-colors hover:bg-slate-100 dark:border-slate-700 dark:bg-slate-800/60 dark:hover:bg-slate-800"
            >
              <span>Fragen-Review ({submitResult.results.length} Fragen)</span>
              {reviewOpen ? (
                <ChevronUp className="h-4 w-4 text-ink-subtle" />
              ) : (
                <ChevronDown className="h-4 w-4 text-ink-subtle" />
              )}
            </button>

            {reviewOpen && (
              <div className="mt-2.5 space-y-2">
                <button
                  type="button"
                  onClick={() =>
                    void downloadReviewPdf({
                      title: 'Tägliche Quiz-Challenge',
                      subtitle: `Tag ${submitResult.streak_day}/3`,
                      summaryText: `${submitResult.correct_count}/${submitResult.total_questions} richtig (+${submitResult.points_earned + submitResult.bonus_awarded} P.)`,
                      fileNamePrefix: 'quizcircle-tageschallenge-review',
                      items: submitResult.results.map((r, i) => {
                        const q = questions.find((item) => item.id === r.question_id);
                        return {
                          index: i + 1,
                          questionText: q?.question_text ?? `Frage ${i + 1}`,
                          isCorrect: r.is_correct,
                          userAnswerLabel: q ? getOptionLabel(q, r.selected_option) : null,
                          correctAnswerLabel: q
                            ? getOptionLabel(q, r.correct_option)
                            : String(r.correct_option),
                          explanation: r.explanation,
                          pointsEarned: r.points_earned,
                        };
                      }),
                    })
                  }
                  className="btn-secondary w-full py-2 text-xs"
                >
                  <FileDown className="h-3.5 w-3.5 text-brand" />
                  <span>Als PDF speichern</span>
                </button>
                {submitResult.results.map((r, i) => {
                  const q = questions.find((item) => item.id === r.question_id);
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
                              Deine Antwort: {getOptionLabel(q, r.selected_option)}
                            </div>
                          )}
                          <div className="font-semibold text-correct">
                            Richtig: {getOptionLabel(q, r.correct_option)}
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
                })}
              </div>
            )}
          </div>

          <Link to="/" className="btn-primary mt-6 w-full">
            Zurück zur Startseite
          </Link>
        </div>
      </div>
    );
  }

  const participants = status?.participants_count ?? 0;
  const streakDay = status?.current_streak ?? 0;

  return (
    <div className="mx-auto max-w-lg space-y-4 animate-fade-in">
      <div className="flex items-center gap-2">
        <Link to="/" className="btn-ghost px-2 py-1.5">
          <ArrowLeft className="h-4 w-4" />
        </Link>
        <div>
          <h1 className="text-xl font-extrabold text-ink">Tägliche Quiz-Challenge</h1>
          <p className="text-xs text-ink-muted">
            5 gleiche Fragen für alle • Alle Standardthemen • 1.5× Punkte
          </p>
        </div>
      </div>

      {error && (
        <div className="rounded-xl border border-red-200 bg-wrong-soft px-4 py-3 text-sm text-wrong">
          {error}
        </div>
      )}

      <div className="card p-6 text-center sm:p-8">
        <div
          className={`mx-auto mb-3 flex h-14 w-14 items-center justify-center rounded-2xl ${
            phase === 'already_done'
              ? 'bg-correct-soft text-correct'
              : 'bg-amber-100 text-amber-600 dark:bg-amber-900/40 dark:text-amber-300'
          }`}
        >
          {phase === 'already_done' ? (
            <CalendarCheck2 className="h-7 w-7" />
          ) : (
            <Flame className="h-7 w-7" />
          )}
        </div>

        {phase === 'already_done' ? (
          <>
            <h2 className="text-xl font-extrabold text-ink">Heute schon erledigt! ✓</h2>
            <p className="mt-1 text-sm text-ink-muted">
              Morgen ab 00:00 Uhr warten 5 neue Fragen auf dich.
            </p>

            <div className="mt-5 grid grid-cols-2 gap-3">
              <div className="rounded-xl border border-slate-200 bg-slate-50 p-3 dark:border-slate-700 dark:bg-slate-800/60">
                <div className="text-2xl font-extrabold tabular-nums text-brand">
                  +{formatGermanNumber((status?.today_points ?? 0) + (status?.today_bonus ?? 0))}
                </div>
                <div className="mt-0.5 text-[11px] font-medium text-ink-subtle">
                  Punkte heute{(status?.today_bonus ?? 0) > 0 ? ' (inkl. +200)' : ''}
                </div>
              </div>
              <div className="rounded-xl border border-slate-200 bg-slate-50 p-3 dark:border-slate-700 dark:bg-slate-800/60">
                <div className="text-2xl font-extrabold tabular-nums text-ink">
                  {status?.today_correct ?? 0}/5
                </div>
                <div className="mt-0.5 text-[11px] font-medium text-ink-subtle">Richtig</div>
              </div>
            </div>
          </>
        ) : (
          <>
            <h2 className="text-xl font-extrabold text-ink">5 Fragen • 1.5× Punkte</h2>
            <p className="mt-1 text-sm text-ink-muted">
              Nimm <strong>3 Tage in Folge</strong> teil und sichere dir automatisch{' '}
              <strong>+200 Bonuspunkte</strong>. Danach startet die nächste Serie wieder bei Tag 1.
            </p>
          </>
        )}

        {renderStreakPills(streakDay)}

        <div className="mt-5 inline-flex items-center gap-1.5 rounded-full border border-slate-200 bg-slate-50 px-3 py-1.5 text-xs font-medium text-ink-muted dark:border-slate-700 dark:bg-slate-800">
          <Users className="h-3.5 w-3.5 text-brand" />
          <span>
            Schon <strong>{participants}</strong>{' '}
            {participants === 1 ? 'Spieler hat' : 'Spieler haben'} heute teilgenommen
          </span>
        </div>

        {phase === 'already_done' ? (
          <Link to="/" className="btn-secondary mt-6 w-full">
            Zurück zur Startseite
          </Link>
        ) : (
          <button
            type="button"
            disabled={starting}
            onClick={() => void handleStart()}
            className="btn-primary mt-6 w-full"
          >
            <Play className="h-4 w-4" />
            <span>{starting ? 'Wird gestartet…' : 'Challenge jetzt starten'}</span>
          </button>
        )}
      </div>
    </div>
  );
};
