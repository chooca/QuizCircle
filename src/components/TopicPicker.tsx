import React from 'react';
import { Shuffle, Layers, Sparkles, ArrowRight } from 'lucide-react';
import type { Topic } from '../types';

interface TopicPickerProps {
  topics: Topic[];
  minQuestions?: number;
  title?: string;
  subtitle?: string;
  onSelect: (topicId: string | null, topicName: string) => void;
  disabled?: boolean;
}

// Definierte Reihenfolge der Spezialthemen (stehen vor den Standardthemen)
const SPECIAL_TOPIC_NAMES = [
  '80er Kult & NDW',
  '90s Tones',
  'Allet Berlin!',
  'Alltag & Kurioses',
  'Quiz for Kids',
  'Kneipenquiz',
  'Weltreise',
  'Werbung & Marken-Mythen',
];

function isSpecialTopic(name: string): boolean {
  const norm = name.trim().toLowerCase();
  return SPECIAL_TOPIC_NAMES.some((s) => s.toLowerCase() === norm);
}

export const TopicPicker: React.FC<TopicPickerProps> = ({
  topics,
  minQuestions = 3,
  title = 'Thema wählen',
  subtitle = 'Wähle ein einzelnes Thema (1.0× Punkte) oder gemischte Fragen (1.5× Bonus).',
  onSelect,
  disabled = false,
}) => {
  const totalQuestions = topics.reduce((sum, t) => sum + t.question_count, 0);

  const specialTopics = topics
    .filter((t) => isSpecialTopic(t.name))
    .sort((a, b) => {
      const idxA = SPECIAL_TOPIC_NAMES.findIndex((s) => s.toLowerCase() === a.name.trim().toLowerCase());
      const idxB = SPECIAL_TOPIC_NAMES.findIndex((s) => s.toLowerCase() === b.name.trim().toLowerCase());
      return idxA - idxB;
    });

  const standardTopics = topics
    .filter((t) => !isSpecialTopic(t.name))
    .sort((a, b) => a.name.localeCompare(b.name, 'de'));

  return (
    <div className="animate-fade-in">
      <div className="mb-4">
        <h2 className="text-lg font-bold text-ink">{title}</h2>
        <p className="mt-1 text-sm text-ink-muted">{subtitle}</p>
      </div>

      {/* Mixed Topics Highlight */}
      <button
        type="button"
        disabled={disabled || totalQuestions < minQuestions}
        onClick={() => onSelect(null, 'Gemischte Fragen')}
        className="card group mb-5 flex w-full items-center justify-between gap-4 border-brand/30 bg-brand-soft/30 p-4 text-left transition-colors hover:border-brand hover:bg-brand-soft/50 disabled:cursor-not-allowed disabled:opacity-50"
      >
        <div className="flex items-center gap-3.5">
          <div className="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-brand text-white">
            <Shuffle className="h-5 w-5" strokeWidth={2.1} />
          </div>
          <div>
            <div className="flex flex-wrap items-center gap-2">
              <span className="font-bold text-ink">Gemischte Fragen (Alle Themen)</span>
              <span className="rounded-full bg-brand px-2 py-0.5 text-[11px] font-bold text-white">
                1.5× Punkte
              </span>
            </div>
            <p className="mt-0.5 text-xs text-ink-muted">
              Zufälliger Mix aus {totalQuestions} aktiven Fragen • +50 % Bonuspunkte
            </p>
          </div>
        </div>
        <ArrowRight className="h-5 w-5 shrink-0 text-brand transition-transform group-hover:translate-x-0.5" />
      </button>

      {/* Special Topics Section (before Standard Topics, visually accented) */}
      {specialTopics.length > 0 && (
        <section className="space-y-2.5">
          <div className="flex items-center gap-2">
            <Sparkles className="h-4 w-4 text-accent" />
            <h3 className="text-xs font-bold uppercase tracking-wide text-amber-800">
              Spezialthemen ({specialTopics.length})
            </h3>
          </div>
          <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
            {specialTopics.map((topic) => {
              const enough = topic.question_count >= minQuestions;
              return (
                <button
                  key={topic.id}
                  type="button"
                  disabled={disabled || !enough}
                  onClick={() => onSelect(topic.id, topic.name)}
                  className="group flex items-center justify-between gap-3 rounded-2xl border border-amber-300/80 bg-accent-soft/45 p-4 text-left transition-colors hover:border-accent hover:bg-accent-soft/75 disabled:cursor-not-allowed disabled:opacity-50"
                >
                  <div className="flex items-center gap-3 min-w-0">
                    <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl bg-accent text-white transition-colors group-hover:bg-accent-hover">
                      <Sparkles className="h-5 w-5" strokeWidth={2} />
                    </div>
                    <div className="min-w-0">
                      <div className="flex flex-wrap items-center gap-1.5">
                        <span className="truncate text-sm font-bold text-ink">{topic.name}</span>
                        <span className="rounded-full bg-amber-200/80 px-1.5 py-0.5 text-[10px] font-bold text-amber-900">
                          Spezial
                        </span>
                      </div>
                      <div className="mt-0.5 text-xs text-amber-900/75">
                        {topic.question_count} Fragen • 1.0× Punkte
                      </div>
                    </div>
                  </div>
                  <ArrowRight className="h-4 w-4 shrink-0 text-amber-700 transition-transform group-hover:translate-x-0.5" />
                </button>
              );
            })}
          </div>
        </section>
      )}

      {/* Standard Topics Section */}
      {standardTopics.length > 0 && (
        <section
          className={`space-y-2.5 ${
            specialTopics.length > 0 ? 'mt-6 border-t border-borderline pt-5' : ''
          }`}
        >
          <div className="flex items-center gap-2">
            <Layers className="h-4 w-4 text-brand" />
            <h3 className="text-xs font-bold uppercase tracking-wide text-ink-subtle">
              Standardthemen ({standardTopics.length})
            </h3>
          </div>
          <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
            {standardTopics.map((topic) => {
              const enough = topic.question_count >= minQuestions;
              return (
                <button
                  key={topic.id}
                  type="button"
                  disabled={disabled || !enough}
                  onClick={() => onSelect(topic.id, topic.name)}
                  className="card group flex items-center justify-between gap-3 p-4 text-left transition-colors hover:border-brand/50 hover:bg-brand-soft/20 disabled:cursor-not-allowed disabled:opacity-50"
                >
                  <div className="flex items-center gap-3 min-w-0">
                    <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl bg-white border border-borderline text-brand transition-colors group-hover:bg-brand-soft/50">
                      <Layers className="h-5 w-5" strokeWidth={1.8} />
                    </div>
                    <div className="min-w-0">
                      <div className="truncate text-sm font-semibold text-ink">{topic.name}</div>
                      <div className="mt-0.5 text-xs text-ink-subtle">
                        {topic.question_count} Fragen • 1.0× Punkte
                      </div>
                    </div>
                  </div>
                  <ArrowRight className="h-4 w-4 shrink-0 text-ink-subtle transition-transform group-hover:translate-x-0.5 group-hover:text-brand" />
                </button>
              );
            })}
          </div>
        </section>
      )}
    </div>
  );
};
