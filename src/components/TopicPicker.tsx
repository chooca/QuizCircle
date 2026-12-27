import React from 'react';
import { Shuffle, Layers, ArrowRight } from 'lucide-react';
import type { Topic } from '../types';

interface TopicPickerProps {
  topics: Topic[];
  minQuestions?: number;
  title?: string;
  subtitle?: string;
  onSelect: (topicId: string | null, topicName: string) => void;
  disabled?: boolean;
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
        className="card group mb-3 flex w-full items-center justify-between gap-4 border-brand/30 bg-brand-soft/30 p-4 text-left transition-colors hover:border-brand hover:bg-brand-soft/50 disabled:cursor-not-allowed disabled:opacity-50"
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

      {/* Single Topics */}
      <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
        {topics.map((topic) => {
          const enough = topic.question_count >= minQuestions;
          return (
            <button
              key={topic.id}
              type="button"
              disabled={disabled || !enough}
              onClick={() => onSelect(topic.id, topic.name)}
              className="card group flex items-center justify-between gap-3 p-4 text-left transition-colors hover:border-slate-300 hover:bg-slate-50/70 disabled:cursor-not-allowed disabled:opacity-50"
            >
              <div className="flex items-center gap-3">
                <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl bg-slate-100 text-ink-muted transition-colors group-hover:bg-slate-200">
                  <Layers className="h-5 w-5" strokeWidth={1.8} />
                </div>
                <div>
                  <div className="text-sm font-semibold text-ink">{topic.name}</div>
                  <div className="mt-0.5 text-xs text-ink-subtle">
                    {topic.question_count} Fragen • 1.0× Punkte
                  </div>
                </div>
              </div>
              <ArrowRight className="h-4 w-4 shrink-0 text-ink-subtle transition-transform group-hover:translate-x-0.5 group-hover:text-ink" />
            </button>
          );
        })}
      </div>
    </div>
  );
};
