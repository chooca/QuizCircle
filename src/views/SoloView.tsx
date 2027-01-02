import React, { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import {
  Trophy,
  RotateCcw,
  ArrowLeft,
  CheckCircle2,
  XCircle,
  Flame,
  ChevronDown,
  ChevronUp,
  Info,
  FileDown,
  Sparkles,
  Star,
} from 'lucide-react';
import { APP_CONFIG } from '../config';
import { api } from '../lib/api';
import { downloadReviewPdf } from '../lib/reviewPdf';
import { DIFFICULTY_META, formatGermanNumber } from '../lib/scoring';
import {
  evaluatePersonalBest,
  getRoundFeedback,
  type PersonalBestResult,
} from '../lib/microFeedback';
import { TopicPicker, isSpecialTopic } from '../components/TopicPicker';
import {
  DifficultyPicker,
  getDifficultyFilterLabel,
  type DifficultyChoice,
} from '../components/DifficultyPicker';
import { QuizEngine } from '../components/QuizEngine';
import type {
  AnswerOption,
  AnswerSubmissionResult,
  PlayerProfile,
  QuizMode,
  QuizQuestion,
  RecordedAnswer,
  StreakInfo,
  Topic,
} from '../types';

function getOptionLabel(q: QuizQuestion, opt: AnswerOption | null): string {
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

interface SoloViewProps {
  player: PlayerProfile;
}

type SoloPhase = 'pick' | 'playing' | 'summary';

export const SoloView: React.FC<SoloViewProps> = ({ player }) => {
  const [topics, setTopics] = useState<Topic[]>([]);
  const [streakInfo, setStreakInfo] = useState<StreakInfo | null>(null);
  const [personalBest, setPersonalBest] = useState<PersonalBestResult | null>(null);
  const [bonusQuestionId, setBonusQuestionId] = useState<string | null>(null);
  const [roundSeed, setRoundSeed] = useState(0);
  const [loadingTopics, setLoadingTopics] = useState(true);
  const [phase, setPhase] = useState<SoloPhase>('pick');

  const [selectedDifficulty, setSelectedDifficulty] = useState<DifficultyChoice>(null);
  const [selectedTopicId, setSelectedTopicId] = useState<string | null>(null);
  const [selectedTopicIds, setSelectedTopicIds] = useState<string[] | null>(null);
  const [selectedTopicLabel, setSelectedTopicLabel] = useState('Gemischte Fragen');
  const [mode, setMode] = useState<QuizMode>('mixed');
  const [questions, setQuestions] = useState<QuizQuestion[]>([]);
  const [poolReset, setPoolReset] = useState(false);

  const [summaryAnswers, setSummaryAnswers] = useState<RecordedAnswer[]>([]);
  const [summaryResults, setSummaryResults] = useState<AnswerSubmissionResult[]>([]);
  const [reviewOpen, setReviewOpen] = useState(false);
  const [loadingRound, setLoadingRound] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    const load = async () => {
      try {
        const [list, streak] = await Promise.all([
          api.getTopics(),
          api.getMyStreak(player.id).catch(() => null),
        ]);
        setTopics(list);
        if (streak) setStreakInfo(streak);
      } catch (err) {
        setError(err instanceof Error ? err.message : 'Themen konnten nicht geladen werden.');
      } finally {
        setLoadingTopics(false);
      }
    };
    void load();
  }, [player.id]);

  const injectDailyBonus = async (baseQuestions: QuizQuestion[]) => {
    try {
      const candidate = await api.getDailyBonusCandidate(
        player.id,
        baseQuestions.map((q) => q.id)
      );
      if (candidate.available && candidate.question && baseQuestions.length > 0) {
        const nextQuestions = [...baseQuestions];
        const bonusIdx = Math.floor(Math.random() * nextQuestions.length);
        nextQuestions[bonusIdx] = candidate.question;
        return { nextQuestions, bonusId: candidate.question.id };
      }
    } catch {
      // Bonus question is optional; do not block the Solo round
    }
    return { nextQuestions: baseQuestions, bonusId: null };
  };

  const startRound = async (topicId: string | null, topicName: string) => {
    setError(null);
    setLoadingRound(true);
    try {
      const standardTopicIds =
        topicId === null
          ? topics.filter((t) => !isSpecialTopic(t.name)).map((t) => t.id)
          : null;
      const [pool, freshStreak] = await Promise.all([
        api.getUnplayedQuestions(
          player.id,
          topicId,
          APP_CONFIG.soloQuestionCount,
          selectedDifficulty,
          standardTopicIds && standardTopicIds.length > 0 ? standardTopicIds : null
        ),
        api.getMyStreak(player.id).catch(() => null),
      ]);
      if (freshStreak) setStreakInfo(freshStreak);
      if (pool.questions.length === 0) {
        setError(
          `In dieser Kategorie gibt es aktuell keine Fragen für „${getDifficultyFilterLabel(selectedDifficulty)}“. Bitte wähle eine andere Stufe oder Kategorie.`
        );
        return;
      }
      const { nextQuestions, bonusId } = await injectDailyBonus(pool.questions);
      setSelectedTopicId(topicId);
      setSelectedTopicIds(null);
      setSelectedTopicLabel(topicName);
      setMode(topicId === null ? 'mixed' : 'single');
      setQuestions(nextQuestions);
      setBonusQuestionId(bonusId);
      setPoolReset(pool.pool_reset);
      setPhase('playing');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Runde konnte nicht gestartet werden.');
    } finally {
      setLoadingRound(false);
    }
  };

  const startMultiRound = async (topicIds: string[], label: string) => {
    setError(null);
    setLoadingRound(true);
    try {
      const pool = await api.getUnplayedQuestions(
        player.id,
        null,
        APP_CONFIG.soloQuestionCount,
        selectedDifficulty,
        topicIds
      );
      if (pool.questions.length === 0) {
        setError(
          `Für diese ${APP_CONFIG.mixed8TopicCount} Kategorien gibt es aktuell keine Fragen für „${getDifficultyFilterLabel(selectedDifficulty)}“.`
        );
        return;
      }
      const { nextQuestions, bonusId } = await injectDailyBonus(pool.questions);
      setSelectedTopicId(null);
      setSelectedTopicIds(topicIds);
      setSelectedTopicLabel(label);
      setMode('mixed_8');
      setQuestions(nextQuestions);
      setBonusQuestionId(bonusId);
      setPoolReset(pool.pool_reset);
      setPhase('playing');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Runde konnte nicht gestartet werden.');
    } finally {
      setLoadingRound(false);
    }
  };

  const handleComplete = (
    answers: RecordedAnswer[],
    results?: AnswerSubmissionResult[]
  ) => {
    const safeResults = results ?? [];
    const totalPts = safeResults.reduce((s, r) => s + r.points_earned, 0);
    const streakPts = safeResults.reduce((s, r) => s + (r.streak_bonus ?? 0), 0);
    const bonusPts = safeResults.reduce((s, r) => s + (r.bonus_question_points ?? 0), 0);
    setPersonalBest(
      evaluatePersonalBest(player.id, `solo_${mode}`, totalPts + streakPts + bonusPts)
    );
    setRoundSeed((prev) => prev + 1 + safeResults.length);
    setSummaryAnswers(answers);
    setSummaryResults(safeResults);
    setBonusQuestionId(null);
    setReviewOpen(false);
    void api.getMyStreak(player.id).then(setStreakInfo).catch(() => undefined);
    setPhase('summary');
  };

  if (phase === 'playing') {
    const isStreakEligible = mode === 'mixed' && selectedDifficulty === null;
    return (
      <QuizEngine
        userId={player.id}
        questions={questions}
        mode={mode}
        topicId={selectedTopicId}
        topicLabel={selectedTopicLabel}
        poolReset={poolReset}
        submitPerQuestion={true}
        isStreakEligible={isStreakEligible}
        initialStreak={streakInfo}
        bonusQuestionId={bonusQuestionId}
        onComplete={handleComplete}
        onCancel={() => {
          setBonusQuestionId(null);
          setPhase('pick');
        }}
      />
    );
  }

  if (phase === 'summary') {
    const totalPoints = summaryResults.reduce((s, r) => s + r.points_earned, 0);
    const correctCount = summaryResults.filter((r) => r.is_correct).length;
    const speedBonusTotal = summaryResults.reduce((s, r) => s + r.speed_bonus, 0);
    const streakBonusTotal = summaryResults.reduce((s, r) => s + (r.streak_bonus ?? 0), 0);
    const bonusQuestionPoints = summaryResults.reduce(
      (s, r) => s + (r.bonus_question_points ?? 0),
      0
    );
    const isNewBest = Boolean(personalBest?.isNewBest);
    const feedback = getRoundFeedback({
      correct: correctCount,
      total: summaryResults.length,
      seed: roundSeed,
    });

    return (
      <div className="mx-auto max-w-lg animate-fade-in">
        <div className="card p-6 text-center sm:p-8">
          <div
            className={`mx-auto mb-3 flex h-14 w-14 items-center justify-center rounded-2xl ${
              isNewBest
                ? 'bg-amber-100 text-amber-600 ring-2 ring-amber-300/70 animate-pb-pop dark:bg-amber-900/50 dark:text-amber-300 dark:ring-amber-500/40'
                : 'bg-correct-soft text-correct'
            }`}
          >
            {isNewBest ? <Trophy className="h-7 w-7" /> : <CheckCircle2 className="h-7 w-7" />}
          </div>
          {isNewBest && (
            <div className="mb-2 inline-flex items-center gap-1.5 rounded-full border border-amber-300/80 bg-gradient-to-r from-amber-50 via-yellow-50 to-amber-50 px-3 py-1 text-[11px] font-extrabold text-amber-800 shadow-sm animate-pb-pop animate-pb-shimmer dark:border-amber-500/50 dark:from-amber-950/70 dark:via-amber-900/60 dark:to-amber-950/70 dark:text-amber-200">
              <Sparkles className="h-3.5 w-3.5 text-amber-500" />
              <span>
                Neue persönliche Bestleistung!
                {personalBest?.previousBest !== null && personalBest?.previousBest !== undefined
                  ? ` (bisher ${formatGermanNumber(personalBest.previousBest)} P.)`
                  : ''}
              </span>
            </div>
          )}
          <h1 className="text-2xl font-extrabold text-ink">{feedback.headline}</h1>
          <p className="mt-1 text-sm font-medium text-ink-muted">{feedback.message}</p>
          <p className="mt-1 text-xs text-ink-subtle">
            {selectedTopicLabel} • {getDifficultyFilterLabel(selectedDifficulty)}
            {mode === 'mixed'
              ? ' • 1.5× Multiplikator'
              : mode === 'mixed_8'
              ? ' • 1.2× Multiplikator'
              : ''}
          </p>

          <div className="mt-6 grid grid-cols-3 gap-3">
            <div className="rounded-xl border border-slate-200 bg-slate-50 p-3">
              <div className="text-2xl font-extrabold tabular-nums text-brand">
                {formatGermanNumber(totalPoints + streakBonusTotal + bonusQuestionPoints)}
              </div>
              <div className="mt-0.5 text-[11px] font-medium text-ink-subtle">Punkte</div>
            </div>
            <div className="rounded-xl border border-slate-200 bg-slate-50 p-3">
              <div className="text-2xl font-extrabold tabular-nums text-ink">
                {correctCount}/{summaryResults.length}
              </div>
              <div className="mt-0.5 text-[11px] font-medium text-ink-subtle">Richtig</div>
            </div>
            <div className="rounded-xl border border-slate-200 bg-slate-50 p-3">
              <div className="text-2xl font-extrabold tabular-nums text-amberwarm">
                +{speedBonusTotal}
              </div>
              <div className="mt-0.5 text-[11px] font-medium text-ink-subtle">Speed-Bonus</div>
            </div>
          </div>

          {bonusQuestionPoints > 0 && (
            <div className="mt-3 flex items-center justify-center gap-2 rounded-xl border border-amber-400/80 bg-gradient-to-r from-amber-50 via-yellow-50 to-amber-50 px-3.5 py-2.5 text-xs font-bold text-amber-900 dark:border-amber-500/50 dark:from-amber-950/65 dark:via-amber-900/50 dark:to-amber-950/65 dark:text-amber-200 animate-pb-pop">
              <Star className="h-4 w-4 shrink-0 fill-amber-400 text-amber-500" />
              <span>Bonus-Frage gemeistert: +{formatGermanNumber(bonusQuestionPoints)} Pkt.</span>
            </div>
          )}

          {streakBonusTotal > 0 && (
            <div className="mt-3 flex items-center justify-center gap-2 rounded-xl border border-amber-300/70 bg-amber-50 px-3.5 py-2.5 text-xs font-bold text-amber-800 dark:border-amber-500/40 dark:bg-amber-950/50 dark:text-amber-200">
              <Flame className="h-4 w-4 text-amber-500" />
              <span>Streak-Bonus in dieser Runde: +{formatGermanNumber(streakBonusTotal)} P. (+25 %)</span>
            </div>
          )}

          {summaryResults.length > 0 && (
            <div className="mt-5 text-left">
              <button
                type="button"
                onClick={() => setReviewOpen((prev) => !prev)}
                aria-expanded={reviewOpen}
                className="flex w-full items-center justify-between gap-2 rounded-xl border border-slate-200 bg-slate-50 px-3.5 py-2.5 text-xs font-semibold text-ink transition-colors hover:bg-slate-100 dark:border-slate-700 dark:bg-slate-800/60 dark:hover:bg-slate-800"
              >
                <span>
                  Fragen-Review ({summaryResults.length}{' '}
                  {summaryResults.length === 1 ? 'Frage' : 'Fragen'})
                </span>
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
                        title: `Solo: ${selectedTopicLabel}`,
                        subtitle: getDifficultyFilterLabel(selectedDifficulty),
                        summaryText: `${correctCount}/${summaryResults.length} richtig (+${totalPoints + streakBonusTotal} P.)`,
                        fileNamePrefix: 'quizcircle-solo-review',
                        items: summaryResults.map((r, i) => {
                          const ans = summaryAnswers[i];
                          const q =
                            questions.find((item) => item.id === ans?.question_id) ?? questions[i];
                          return {
                            index: i + 1,
                            questionText: q?.question_text ?? `Frage ${i + 1}`,
                            isCorrect: r.is_correct,
                            userAnswerLabel: q
                              ? getOptionLabel(q, ans?.selected_option ?? null)
                              : null,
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
                  {summaryResults.map((r, i) => {
                    const ans = summaryAnswers[i];
                    const q = questions.find((item) => item.id === ans?.question_id) ?? questions[i];
                    const diffMeta = q?.difficulty ? DIFFICULTY_META[q.difficulty] : null;
                    return (
                      <div
                        key={q?.id ?? i}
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
                                Deine Antwort: {getOptionLabel(q, ans?.selected_option ?? null)}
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
          )}

          <div className="mt-6 flex flex-col gap-2.5 sm:flex-row">
            <button
              type="button"
              onClick={() =>
                mode === 'mixed_8' && selectedTopicIds
                  ? void startMultiRound(selectedTopicIds, selectedTopicLabel)
                  : void startRound(selectedTopicId, selectedTopicLabel)
              }
              className="btn-primary flex-1"
            >
              <RotateCcw className="h-4 w-4" />
              <span>Nochmal spielen</span>
            </button>
            <button
              type="button"
              onClick={() => setPhase('pick')}
              className="btn-secondary flex-1"
            >
              Thema wechseln
            </button>
          </div>

          <Link
            to="/highscores"
            className="mt-4 inline-flex items-center gap-1.5 text-sm font-semibold text-brand hover:underline"
          >
            <Trophy className="h-4 w-4" />
            <span>Aktuelle Highscores ansehen</span>
          </Link>
        </div>
      </div>
    );
  }

  return (
    <div className="space-y-5 animate-fade-in">
      <div className="flex items-center gap-2">
        <Link to="/" className="btn-ghost px-2 py-1.5">
          <ArrowLeft className="h-4 w-4" />
        </Link>
        <div>
          <h1 className="text-xl font-extrabold text-ink">Solo</h1>
          <p className="text-xs text-ink-muted">
            {APP_CONFIG.soloQuestionCount} Fragen • {APP_CONFIG.questionTimeLimitSec} Sekunden Zeit pro Frage
          </p>
        </div>
      </div>

      {/* Difficulty Selector */}
      <section className="space-y-2">
        <div className="text-xs font-bold uppercase tracking-wide text-ink-subtle">
          Schwierigkeitsgrad wählen
        </div>
        <DifficultyPicker
          value={selectedDifficulty}
          onChange={setSelectedDifficulty}
          disabled={loadingRound}
        />
      </section>

      {error && (
        <div className="rounded-xl border border-red-200 bg-wrong-soft px-4 py-3 text-sm text-wrong">
          {error}
        </div>
      )}

      {loadingTopics ? (
        <div className="card p-8 text-center text-sm text-ink-subtle">
          Lade verfügbare Themen…
        </div>
      ) : (
        <TopicPicker
          topics={topics}
          minQuestions={1}
          disabled={loadingRound}
          onSelect={(id, name) => void startRound(id, name)}
          onSelectMulti={(ids, label) => void startMultiRound(ids, label)}
        />
      )}
    </div>
  );
};
