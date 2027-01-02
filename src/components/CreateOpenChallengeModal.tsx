import React, { useState } from 'react';
import { X, Users, Zap, SlidersHorizontal, Shuffle, Plus, Play } from 'lucide-react';
import {
  DifficultyPicker,
  type DifficultyChoice,
} from './DifficultyPicker';
import { isKidsTopic, isSpecialTopic } from './TopicPicker';
import type { DuelModeKey, Topic } from '../types';

interface CreateOpenChallengeModalProps {
  topics: Topic[];
  busy: boolean;
  error: string | null;
  onClose: () => void;
  onSubmit: (payload: {
    duelMode: Exclude<DuelModeKey, 'classic'>;
    difficulty: DifficultyChoice;
    topicId: string | null;
    startNow: boolean;
  }) => Promise<void>;
}

const MODES: {
  key: Exclude<DuelModeKey, 'classic'>;
  label: string;
  desc: string;
  icon: React.FC<{ className?: string }>;
}[] = [
  { key: 'blitz', label: 'Blitz (1×8)', desc: '1 Runde · 8 Fragen', icon: Zap },
  { key: 'custom', label: 'Themenwahl (3×5)', desc: '3 Runden · 5 Fragen', icon: SlidersHorizontal },
  { key: 'random', label: 'Rundreise (3×5)', desc: 'Standardthemen gemischt · Streak', icon: Shuffle },
];

export const CreateOpenChallengeModal: React.FC<CreateOpenChallengeModalProps> = ({
  topics,
  busy,
  error,
  onClose,
  onSubmit,
}) => {
  const [duelMode, setDuelMode] = useState<Exclude<DuelModeKey, 'classic'>>('blitz');
  const [difficulty, setDifficulty] = useState<DifficultyChoice>(null);
  const [topicId, setTopicId] = useState<string>('');

  const kidsTopics = topics
    .filter((t) => isKidsTopic(t.name))
    .sort((a, b) => a.name.localeCompare(b.name, 'de'));
  const specialTopics = topics
    .filter((t) => isSpecialTopic(t.name) && !isKidsTopic(t.name))
    .sort((a, b) => a.name.localeCompare(b.name, 'de'));
  const standardTopics = topics
    .filter((t) => !isSpecialTopic(t.name))
    .sort((a, b) => a.name.localeCompare(b.name, 'de'));

  const showTopicSelect = duelMode !== 'random';

  const [submitAction, setSubmitAction] = useState<'later' | 'now' | null>(null);

  const triggerSubmit = (startNow: boolean) => {
    setSubmitAction(startNow ? 'now' : 'later');
    void onSubmit({
      duelMode,
      difficulty,
      topicId: showTopicSelect && topicId ? topicId : null,
      startNow,
    });
  };

  const handleFormSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    triggerSubmit(true);
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/50 p-4 backdrop-blur-sm"
      role="dialog"
      aria-modal="true"
      aria-labelledby="open-challenge-modal-title"
      onClick={(e) => {
        if (e.target === e.currentTarget && !busy) onClose();
      }}
    >
      <form
        onSubmit={handleFormSubmit}
        className="max-h-[90vh] w-full max-w-md space-y-4 overflow-y-auto rounded-2xl border border-borderline bg-white p-5 shadow-xl animate-fade-in"
      >
        <div className="flex items-start justify-between gap-3">
          <div className="flex items-center gap-2.5">
            <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl bg-brand-soft text-brand-dark">
              <Users className="h-5 w-5" />
            </div>
            <div>
              <h2 id="open-challenge-modal-title" className="text-base font-extrabold text-ink">
                Alle herausfordern
              </h2>
              <p className="text-xs text-ink-muted">
                Starte sofort oder erstelle sie für später – der Erste, der annimmt, spielt gegen
                dich.
              </p>
            </div>
          </div>
          <button
            type="button"
            disabled={busy}
            onClick={onClose}
            className="rounded-lg p-1.5 text-ink-subtle hover:bg-slate-100 hover:text-ink"
            aria-label="Schließen"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        {/* Modus */}
        <div>
          <span className="label-text">Duell-Modus</span>
          <div className="grid grid-cols-1 gap-1.5 sm:grid-cols-3">
            {MODES.map(({ key, label, desc, icon: Icon }) => {
              const active = duelMode === key;
              return (
                <button
                  key={key}
                  type="button"
                  onClick={() => setDuelMode(key)}
                  className={`rounded-xl border px-3 py-2 text-left transition-colors ${
                    active
                      ? 'border-brand bg-brand-soft/60 text-brand-dark'
                      : 'border-borderline bg-white text-ink-muted hover:bg-surface'
                  }`}
                >
                  <div className="flex items-center gap-1.5 text-xs font-bold">
                    <Icon className="h-3.5 w-3.5 shrink-0" />
                    <span>{label}</span>
                  </div>
                  <div className="mt-0.5 text-[10px] opacity-80">{desc}</div>
                </button>
              );
            })}
          </div>
        </div>

        {/* Thema */}
        {showTopicSelect && (
          <div>
            <label htmlFor="open-challenge-topic" className="label-text">
              Thema für Runde 1 (vorausgewählt)
            </label>
            <select
              id="open-challenge-topic"
              value={topicId}
              onChange={(e) => setTopicId(e.target.value)}
              className="input-field py-2.5 text-sm"
            >
              <option value="">Gemischte Fragen (Standardthemen)</option>
              {standardTopics.length > 0 && (
                <optgroup label="Standardthemen">
                  {standardTopics.map((t) => (
                    <option key={t.id} value={t.id}>
                      {t.name} ({t.question_count})
                    </option>
                  ))}
                </optgroup>
              )}
              {specialTopics.length > 0 && (
                <optgroup label="Spezialthemen">
                  {specialTopics.map((t) => (
                    <option key={t.id} value={t.id}>
                      {t.name} ({t.question_count})
                    </option>
                  ))}
                </optgroup>
              )}
              {kidsTopics.length > 0 && (
                <optgroup label="Kinderthemen">
                  {kidsTopics.map((t) => (
                    <option key={t.id} value={t.id}>
                      {t.name} ({t.question_count})
                    </option>
                  ))}
                </optgroup>
              )}
            </select>
          </div>
        )}

        {/* Schwierigkeit */}
        <div>
          <span className="label-text">Schwierigkeit</span>
          <DifficultyPicker value={difficulty} onChange={setDifficulty} />
        </div>

        <p className="text-[11px] leading-relaxed text-ink-subtle">
          Max. 2 offene Herausforderungen gleichzeitig · läuft nach 24 Std. automatisch ab, falls
          sie niemand annimmt · jederzeit zurückziehbar.
        </p>

        {error && (
          <div className="rounded-xl border border-red-200 bg-wrong-soft px-3 py-2 text-xs text-wrong">
            {error}
          </div>
        )}

        <div className="flex flex-col-reverse gap-2 sm:flex-row sm:items-center sm:justify-end">
          <button
            type="button"
            disabled={busy}
            onClick={onClose}
            className="btn-ghost px-3 py-2 text-xs sm:mr-auto"
          >
            Abbrechen
          </button>
          <button
            type="button"
            disabled={busy}
            onClick={() => triggerSubmit(false)}
            className="btn-secondary"
          >
            <Plus className="h-4 w-4" />
            <span>{busy && submitAction === 'later' ? 'Erstelle…' : 'Nur erstellen'}</span>
          </button>
          <button type="submit" disabled={busy} className="btn-primary">
            <Play className="h-4 w-4" />
            <span>{busy && submitAction === 'now' ? 'Starte…' : 'Erstellen & starten'}</span>
          </button>
        </div>
      </form>
    </div>
  );
};
