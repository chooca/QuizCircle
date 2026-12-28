import React, { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { Trophy, RotateCcw, ArrowLeft, CheckCircle2, Flame } from 'lucide-react';
import { APP_CONFIG } from '../config';
import { api } from '../lib/api';
import { formatGermanNumber } from '../lib/scoring';
import { TopicPicker } from '../components/TopicPicker';
import {
  DifficultyPicker,
  getDifficultyFilterLabel,
  type DifficultyChoice,
} from '../components/DifficultyPicker';
import { QuizEngine } from '../components/QuizEngine';
import type {
  AnswerSubmissionResult,
  PlayerProfile,
  QuizMode,
  QuizQuestion,
  RecordedAnswer,
  StreakInfo,
  Topic,
} from '../types';

interface SoloViewProps {
  player: PlayerProfile;
}

type SoloPhase = 'pick' | 'playing' | 'summary';

export const SoloView: React.FC<SoloViewProps> = ({ player }) => {
  const [topics, setTopics] = useState<Topic[]>([]);
  const [streakInfo, setStreakInfo] = useState<StreakInfo | null>(null);
  const [loadingTopics, setLoadingTopics] = useState(true);
  const [phase, setPhase] = useState<SoloPhase>('pick');

  const [selectedDifficulty, setSelectedDifficulty] = useState<DifficultyChoice>(null);
  const [selectedTopicId, setSelectedTopicId] = useState<string | null>(null);
  const [selectedTopicIds, setSelectedTopicIds] = useState<string[] | null>(null);
  const [selectedTopicLabel, setSelectedTopicLabel] = useState('Gemischte Fragen');
  const [mode, setMode] = useState<QuizMode>('mixed');
  const [questions, setQuestions] = useState<QuizQuestion[]>([]);
  const [poolReset, setPoolReset] = useState(false);

  const [summaryResults, setSummaryResults] = useState<AnswerSubmissionResult[]>([]);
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

  const startRound = async (topicId: string | null, topicName: string) => {
    setError(null);
    setLoadingRound(true);
    try {
      const [pool, freshStreak] = await Promise.all([
        api.getUnplayedQuestions(
          player.id,
          topicId,
          APP_CONFIG.soloQuestionCount,
          selectedDifficulty,
          null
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
      setSelectedTopicId(topicId);
      setSelectedTopicIds(null);
      setSelectedTopicLabel(topicName);
      setMode(topicId === null ? 'mixed' : 'single');
      setQuestions(pool.questions);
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
          `Für diese 8 Kategorien gibt es aktuell keine Fragen für „${getDifficultyFilterLabel(selectedDifficulty)}“.`
        );
        return;
      }
      setSelectedTopicId(null);
      setSelectedTopicIds(topicIds);
      setSelectedTopicLabel(label);
      setMode('mixed_8');
      setQuestions(pool.questions);
      setPoolReset(pool.pool_reset);
      setPhase('playing');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Runde konnte nicht gestartet werden.');
    } finally {
      setLoadingRound(false);
    }
  };

  const handleComplete = (
    _answers: RecordedAnswer[],
    results?: AnswerSubmissionResult[]
  ) => {
    setSummaryResults(results ?? []);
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
        onComplete={handleComplete}
        onCancel={() => setPhase('pick')}
      />
    );
  }

  if (phase === 'summary') {
    const totalPoints = summaryResults.reduce((s, r) => s + r.points_earned, 0);
    const correctCount = summaryResults.filter((r) => r.is_correct).length;
    const speedBonusTotal = summaryResults.reduce((s, r) => s + r.speed_bonus, 0);
    const streakBonusTotal = summaryResults.reduce((s, r) => s + (r.streak_bonus ?? 0), 0);

    return (
      <div className="mx-auto max-w-lg animate-fade-in">
        <div className="card p-6 text-center sm:p-8">
          <div className="mx-auto mb-3 flex h-14 w-14 items-center justify-center rounded-2xl bg-correct-soft text-correct">
            <CheckCircle2 className="h-7 w-7" />
          </div>
          <h1 className="text-2xl font-extrabold text-ink">Runde abgeschlossen!</h1>
          <p className="mt-1 text-sm text-ink-muted">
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
                {formatGermanNumber(totalPoints + streakBonusTotal)}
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

          {streakBonusTotal > 0 && (
            <div className="mt-3 flex items-center justify-center gap-2 rounded-xl border border-amber-300/70 bg-amber-50 px-3.5 py-2.5 text-xs font-bold text-amber-800 dark:border-amber-500/40 dark:bg-amber-950/50 dark:text-amber-200">
              <Flame className="h-4 w-4 text-amber-500" />
              <span>Streak-Bonus in dieser Runde: +{formatGermanNumber(streakBonusTotal)} P. (+25 %)</span>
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
        {selectedDifficulty === null && (
          <div className="flex items-center gap-2 rounded-xl border border-amber-200 bg-amber-50/80 px-3 py-2 text-xs text-amber-900 dark:border-amber-500/40 dark:bg-amber-950/50 dark:text-amber-200">
            <Flame className="h-4 w-4 shrink-0 text-amber-500" />
            <span>
              <strong>Streak-Modus aktiv</strong> bei „Gemischte Schwierigkeit und Themen (Alle)“: Bei 5 Richtigen in Folge gibt es <strong>+25 % Extrapunkte</strong> auf die 5er-Serie!
              {streakInfo && streakInfo.current_streak > 0 && (
                <> (Aktuell: <strong>{streakInfo.progress_in_block}/5</strong>)</>
              )}
            </span>
          </div>
        )}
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
