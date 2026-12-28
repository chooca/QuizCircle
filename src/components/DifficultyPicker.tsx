import React from 'react';
import type { DifficultyKey } from '../types';

export type DifficultyChoice = DifficultyKey | null;

interface DifficultyPickerProps {
  value: DifficultyChoice;
  onChange: (value: DifficultyChoice) => void;
  disabled?: boolean;
}

const OPTIONS: { id: DifficultyChoice; label: string; pointsHint: string }[] = [
  { id: null, label: 'Alle', pointsHint: 'Gemischt' },
  { id: 'easy', label: 'Leicht', pointsHint: '10 P.' },
  { id: 'medium', label: 'Mittel', pointsHint: '20 P.' },
  { id: 'hard', label: 'Schwer', pointsHint: '30 P.' },
];

export function getDifficultyFilterLabel(difficulty?: DifficultyKey | null): string {
  switch (difficulty) {
    case 'easy':
      return 'Leicht';
    case 'medium':
      return 'Mittel';
    case 'hard':
      return 'Schwer';
    default:
      return 'Alle Stufen';
  }
}

export const DifficultyPicker: React.FC<DifficultyPickerProps> = ({
  value,
  onChange,
  disabled = false,
}) => {
  return (
    <div className="grid grid-cols-4 gap-1.5 sm:gap-2">
      {OPTIONS.map((opt) => {
        const active = value === opt.id;
        return (
          <button
            key={opt.id ?? 'all'}
            type="button"
            disabled={disabled}
            onClick={() => onChange(opt.id)}
            className={`flex flex-col items-center justify-center rounded-xl border px-2 py-2.5 text-center transition-colors disabled:opacity-50 ${
              active
                ? 'border-brand bg-brand text-white shadow-sm'
                : 'border-borderline bg-white text-ink hover:border-brand/50 hover:bg-surface'
            }`}
          >
            <span className="text-xs font-bold sm:text-sm">{opt.label}</span>
            <span
              className={`mt-0.5 text-[10px] font-medium ${
                active ? 'text-white/85' : 'text-ink-subtle'
              }`}
            >
              {opt.pointsHint}
            </span>
          </button>
        );
      })}
    </div>
  );
};
