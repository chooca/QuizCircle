import React, { useState } from 'react';
import {
  Shuffle,
  Layers,
  Sparkles,
  Smile,
  ArrowRight,
  Check,
  ListChecks,
  X,
  ChevronDown,
  ChevronUp,
} from 'lucide-react';
import { APP_CONFIG } from '../config';
import type { Topic } from '../types';

interface TopicPickerProps {
  topics: Topic[];
  minQuestions?: number;
  title?: string;
  subtitle?: string;
  onSelect: (topicId: string | null, topicName: string) => void;
  onSelectMulti?: (topicIds: string[], label: string) => void;
  disabled?: boolean;
}

// Definierte Reihenfolge der Spezialthemen (stehen vor den Standardthemen)
const SPECIAL_TOPIC_NAMES = [
  'Kids 6-8 J.',
  'Quiz for Kids',
  'English for Kids',
  'Facts for Kids',
  'Trivia for Kids',
  'Quiz für Cleverle',
  'Leseratten',
  'Bookworms',
  '80er Kult & NDW',
  '90s Tones',
  'Allet Berlin!',
  'Alltag & Kurioses',
  'Booktok',
  'Business English',
  'Challenger',
  'Deep-Lore',
  'Der Orden des Wissens',
  'Deutschstunde',
  'Disney Quiz',
  'Englischtest',
  'Filmklassiker',
  'Filmkunst & Awards',
  'Griechische Mythologie',
  'Hoops & Strings',
  'Jugendsprache',
  'Kneipenquiz',
  'König Fußball',
  'Leas Quiz',
  'Let’s Party',
  'NaWi für Profis',
  'Nostalgie-Quiz',
  'Weltreise',
  'We were on a break!',
  'Werbung & Marken-Mythen',
  'WWM-Style',
];

// Rein englische Kategorien (Fragen, Antworten und Erklärungen auf Englisch)
const ENGLISH_TOPIC_NAMES = ['Trivia for Kids', 'Bookworms'];

export function isEnglishTopic(name: string): boolean {
  const norm = name.trim().toLowerCase();
  return ENGLISH_TOPIC_NAMES.some((e) => e.toLowerCase() === norm);
}

const UsFlagIcon: React.FC = () => (
  <svg
    viewBox="0 0 24 16"
    className="h-3.5 w-5 shrink-0 rounded-[2px] shadow-sm ring-1 ring-black/10"
    role="img"
    aria-label="Rein englische Kategorie"
  >
    <title>Rein englische Kategorie (Fragen, Antworten &amp; Erklärungen auf Englisch)</title>
    <rect width="24" height="16" fill="#fff" />
    <g fill="#B22234">
      <rect y="0" width="24" height="1.23" />
      <rect y="2.46" width="24" height="1.23" />
      <rect y="4.92" width="24" height="1.23" />
      <rect y="7.38" width="24" height="1.23" />
      <rect y="9.84" width="24" height="1.23" />
      <rect y="12.3" width="24" height="1.23" />
      <rect y="14.76" width="24" height="1.24" />
    </g>
    <rect width="10.2" height="8.61" fill="#3C3B6E" />
    <g fill="#fff">
      <circle cx="1.7" cy="1.5" r="0.45" />
      <circle cx="3.9" cy="1.5" r="0.45" />
      <circle cx="6.1" cy="1.5" r="0.45" />
      <circle cx="8.3" cy="1.5" r="0.45" />
      <circle cx="2.8" cy="2.9" r="0.45" />
      <circle cx="5.0" cy="2.9" r="0.45" />
      <circle cx="7.2" cy="2.9" r="0.45" />
      <circle cx="1.7" cy="4.3" r="0.45" />
      <circle cx="3.9" cy="4.3" r="0.45" />
      <circle cx="6.1" cy="4.3" r="0.45" />
      <circle cx="8.3" cy="4.3" r="0.45" />
      <circle cx="2.8" cy="5.7" r="0.45" />
      <circle cx="5.0" cy="5.7" r="0.45" />
      <circle cx="7.2" cy="5.7" r="0.45" />
      <circle cx="1.7" cy="7.1" r="0.45" />
      <circle cx="3.9" cy="7.1" r="0.45" />
      <circle cx="6.1" cy="7.1" r="0.45" />
      <circle cx="8.3" cy="7.1" r="0.45" />
    </g>
  </svg>
);

export function isKidsTopic(name: string): boolean {
  const norm = name.trim().toLowerCase();
  return (
    norm.includes('kids') ||
    norm.includes('kinder') ||
    norm.includes('cleverle') ||
    norm.includes('leseratten') ||
    norm.includes('bookworms')
  );
}

export function isSpecialTopic(name: string): boolean {
  const norm = name.trim().toLowerCase();
  return isKidsTopic(norm) || SPECIAL_TOPIC_NAMES.some((s) => s.toLowerCase() === norm);
}

const TARGET_MULTI_COUNT = APP_CONFIG.mixed8TopicCount;

export const TopicPicker: React.FC<TopicPickerProps> = ({
  topics,
  minQuestions = 3,
  title = 'Thema wählen',
  subtitle = `Einzelthema (1.0×), Mix aus ${TARGET_MULTI_COUNT} Themen (1.2×) oder Standardthemen gemischt (1.5×).`,
  onSelect,
  onSelectMulti,
  disabled = false,
}) => {
  const [multiMode, setMultiMode] = useState(false);
  const [selectedIds, setSelectedIds] = useState<string[]>([]);
  const [kidsOpen, setKidsOpen] = useState(false);
  const [specialOpen, setSpecialOpen] = useState(false);
  const [standardOpen, setStandardOpen] = useState(true);

  const canUseMulti = Boolean(onSelectMulti) && topics.length >= TARGET_MULTI_COUNT;

  const sortBySpecialOrder = (a: Topic, b: Topic) => {
    const idxA = SPECIAL_TOPIC_NAMES.findIndex((s) => s.toLowerCase() === a.name.trim().toLowerCase());
    const idxB = SPECIAL_TOPIC_NAMES.findIndex((s) => s.toLowerCase() === b.name.trim().toLowerCase());
    if (idxA !== -1 && idxB !== -1) return idxA - idxB;
    if (idxA !== -1) return -1;
    if (idxB !== -1) return 1;
    return a.name.localeCompare(b.name, 'de');
  };

  const kidsTopics = topics
    .filter((t) => isKidsTopic(t.name))
    .sort(sortBySpecialOrder);

  const specialTopics = topics
    .filter((t) => isSpecialTopic(t.name) && !isKidsTopic(t.name))
    .sort(sortBySpecialOrder);

  const standardTopics = topics
    .filter((t) => !isSpecialTopic(t.name))
    .sort((a, b) => a.name.localeCompare(b.name, 'de'));

  const standardTotalQuestions = standardTopics.reduce((sum, t) => sum + t.question_count, 0);

  const toggleTopic = (id: string) => {
    setSelectedIds((prev) => {
      if (prev.includes(id)) return prev.filter((x) => x !== id);
      if (prev.length >= TARGET_MULTI_COUNT) return prev;
      return [...prev, id];
    });
  };

  const handlePickRandomMix = () => {
    const shuffled = [...topics].sort(() => Math.random() - 0.5);
    setSelectedIds(shuffled.slice(0, TARGET_MULTI_COUNT).map((t) => t.id));
  };

  const handleStartMulti = () => {
    if (!onSelectMulti || selectedIds.length !== TARGET_MULTI_COUNT) return;
    onSelectMulti(selectedIds, `Mix (${TARGET_MULTI_COUNT} Themen)`);
  };

  const renderTopicButton = (topic: Topic, isSpecial: boolean) => {
    const isChecked = selectedIds.includes(topic.id);
    const isKids = isKidsTopic(topic.name);
    const enough = topic.question_count >= minQuestions;
    const isBlocked = multiMode
      ? disabled || (!isChecked && selectedIds.length >= TARGET_MULTI_COUNT)
      : disabled || !enough;

    const handleClick = () => {
      if (multiMode) {
        toggleTopic(topic.id);
      } else {
        onSelect(topic.id, topic.name);
      }
    };

    if (isKids) {
      return (
        <button
          key={topic.id}
          type="button"
          disabled={isBlocked}
          onClick={handleClick}
          className={`group flex items-center justify-between gap-3 rounded-2xl border p-4 text-left transition-colors disabled:cursor-not-allowed disabled:opacity-45 ${
            multiMode && isChecked
              ? 'border-brand bg-brand-soft/45 ring-2 ring-brand/30'
              : 'border-sky-300 bg-sky-50/80 hover:border-sky-400 hover:bg-sky-100/75 dark:border-sky-500/45 dark:bg-sky-950/60 dark:hover:border-sky-400/70 dark:hover:bg-sky-900/60'
          }`}
        >
          <div className="flex items-center gap-3 min-w-0">
            <div
              className={`flex h-10 w-10 shrink-0 items-center justify-center rounded-xl text-white transition-colors ${
                multiMode && isChecked
                  ? 'bg-brand'
                  : 'bg-sky-500 group-hover:bg-sky-600'
              }`}
            >
              {multiMode && isChecked ? (
                <Check className="h-5 w-5" strokeWidth={2.5} />
              ) : (
                <Smile className="h-5 w-5" strokeWidth={2.1} />
              )}
            </div>
            <div className="min-w-0">
              <div className="flex flex-wrap items-center gap-1.5">
                <span className="truncate text-sm font-bold text-ink">{topic.name}</span>
                {isEnglishTopic(topic.name) && <UsFlagIcon />}
                <span className="rounded-full bg-sky-200/90 px-1.5 py-0.5 text-[10px] font-bold text-sky-900 dark:bg-sky-500/25 dark:text-sky-200">
                  Kids
                </span>
              </div>
              <div className="mt-0.5 text-xs text-sky-900/75 dark:text-sky-200/80">
                {topic.question_count} Fragen{multiMode ? '' : ' • 1.0× Punkte'}
              </div>
            </div>
          </div>
          {multiMode ? (
            <span
              className={`flex h-5 w-5 shrink-0 items-center justify-center rounded-md border ${
                isChecked
                  ? 'border-brand bg-brand text-white'
                  : 'border-sky-400 bg-white dark:bg-slate-800'
              }`}
            >
              {isChecked && <Check className="h-3.5 w-3.5" strokeWidth={3} />}
            </span>
          ) : (
            <ArrowRight className="h-4 w-4 shrink-0 text-sky-700 transition-transform group-hover:translate-x-0.5 dark:text-sky-300" />
          )}
        </button>
      );
    }

    if (isSpecial) {
      return (
        <button
          key={topic.id}
          type="button"
          disabled={isBlocked}
          onClick={handleClick}
          className={`group flex items-center justify-between gap-3 rounded-2xl border p-4 text-left transition-colors disabled:cursor-not-allowed disabled:opacity-45 ${
            multiMode && isChecked
              ? 'border-brand bg-brand-soft/45 ring-2 ring-brand/30'
              : 'border-amber-300/80 bg-accent-soft/45 hover:border-accent hover:bg-accent-soft/75 dark:border-amber-500/45 dark:bg-amber-950/50 dark:hover:border-amber-400/70 dark:hover:bg-amber-900/50'
          }`}
        >
          <div className="flex items-center gap-3 min-w-0">
            <div
              className={`flex h-10 w-10 shrink-0 items-center justify-center rounded-xl text-white transition-colors ${
                multiMode && isChecked
                  ? 'bg-brand'
                  : 'bg-accent group-hover:bg-accent-hover'
              }`}
            >
              {multiMode && isChecked ? (
                <Check className="h-5 w-5" strokeWidth={2.5} />
              ) : (
                <Sparkles className="h-5 w-5" strokeWidth={2} />
              )}
            </div>
            <div className="min-w-0">
              <div className="flex flex-wrap items-center gap-1.5">
                <span className="truncate text-sm font-bold text-ink">{topic.name}</span>
                {isEnglishTopic(topic.name) && <UsFlagIcon />}
                <span className="rounded-full bg-amber-200/80 px-1.5 py-0.5 text-[10px] font-bold text-amber-900 dark:bg-amber-500/25 dark:text-amber-200">
                  Spezial
                </span>
              </div>
              <div className="mt-0.5 text-xs text-amber-900/75 dark:text-amber-200/80">
                {topic.question_count} Fragen{multiMode ? '' : ' • 1.0× Punkte'}
              </div>
            </div>
          </div>
          {multiMode ? (
            <span
              className={`flex h-5 w-5 shrink-0 items-center justify-center rounded-md border ${
                isChecked
                  ? 'border-brand bg-brand text-white'
                  : 'border-amber-400 bg-white dark:bg-slate-800'
              }`}
            >
              {isChecked && <Check className="h-3.5 w-3.5" strokeWidth={3} />}
            </span>
          ) : (
            <ArrowRight className="h-4 w-4 shrink-0 text-amber-700 transition-transform group-hover:translate-x-0.5 dark:text-amber-300" />
          )}
        </button>
      );
    }

    return (
      <button
        key={topic.id}
        type="button"
        disabled={isBlocked}
        onClick={handleClick}
        className={`card group flex items-center justify-between gap-3 p-4 text-left transition-colors disabled:cursor-not-allowed disabled:opacity-45 ${
          multiMode && isChecked
            ? 'border-brand bg-brand-soft/45 ring-2 ring-brand/30'
            : 'hover:border-brand/50 hover:bg-brand-soft/20'
        }`}
      >
        <div className="flex items-center gap-3 min-w-0">
          <div
            className={`flex h-10 w-10 shrink-0 items-center justify-center rounded-xl transition-colors ${
              multiMode && isChecked
                ? 'bg-brand text-white'
                : 'border border-borderline bg-white text-brand group-hover:bg-brand-soft/50'
            }`}
          >
            {multiMode && isChecked ? (
              <Check className="h-5 w-5" strokeWidth={2.5} />
            ) : (
              <Layers className="h-5 w-5" strokeWidth={1.8} />
            )}
          </div>
          <div className="min-w-0">
            <div className="flex flex-wrap items-center gap-1.5">
              <span className="truncate text-sm font-semibold text-ink">{topic.name}</span>
              {isEnglishTopic(topic.name) && <UsFlagIcon />}
            </div>
            <div className="mt-0.5 text-xs text-ink-subtle">
              {topic.question_count} Fragen{multiMode ? '' : ' • 1.0× Punkte'}
            </div>
          </div>
        </div>
        {multiMode ? (
          <span
            className={`flex h-5 w-5 shrink-0 items-center justify-center rounded-md border ${
              isChecked
                ? 'border-brand bg-brand text-white'
                : 'border-slate-300 bg-white'
            }`}
          >
            {isChecked && <Check className="h-3.5 w-3.5" strokeWidth={3} />}
          </span>
        ) : (
          <ArrowRight className="h-4 w-4 shrink-0 text-ink-subtle transition-transform group-hover:translate-x-0.5 group-hover:text-brand" />
        )}
      </button>
    );
  };

  return (
    <div className="animate-fade-in">
      <div className="mb-4">
        <h2 className="text-lg font-bold text-ink">{title}</h2>
        <p className="mt-1 text-sm text-ink-muted">{subtitle}</p>
      </div>

      {/* Mode Highlight Cards */}
      {!multiMode ? (
        <div className="mb-5 space-y-2.5">
          {/* Standard Mixed Topics Highlight */}
          <button
            type="button"
            disabled={disabled || standardTotalQuestions < minQuestions}
            onClick={() => onSelect(null, 'Gemischte Fragen (Standard)')}
            className="card group flex w-full items-center justify-between gap-4 border-brand/30 bg-brand-soft/30 p-4 text-left transition-colors hover:border-brand hover:bg-brand-soft/50 disabled:cursor-not-allowed disabled:opacity-50"
          >
            <div className="flex items-center gap-3.5">
              <div className="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-brand text-white">
                <Shuffle className="h-5 w-5" strokeWidth={2.1} />
              </div>
              <div>
                <div className="flex flex-wrap items-center gap-2">
                  <span className="font-bold text-ink">
                    Gemischte Fragen (Alle Standardthemen)
                  </span>
                  <span className="rounded-full bg-brand px-2 py-0.5 text-[11px] font-bold text-white">
                    1.5× Punkte
                  </span>
                </div>
                <p className="mt-0.5 text-xs text-ink-muted">
                  Zufälliger Mix aus {standardTotalQuestions} Fragen der {standardTopics.length}{' '}
                  Standardthemen • +50 % Bonuspunkte
                </p>
              </div>
            </div>
            <ArrowRight className="h-5 w-5 shrink-0 text-brand transition-transform group-hover:translate-x-0.5" />
          </button>

          {/* 10 Selected Topics Mix Highlight */}
          {canUseMulti && (
            <button
              type="button"
              disabled={disabled}
              onClick={() => {
                setSelectedIds([]);
                setMultiMode(true);
              }}
              className="card group flex w-full items-center justify-between gap-4 border-brand/30 bg-brand-soft/30 p-4 text-left transition-colors hover:border-brand hover:bg-brand-soft/50 disabled:cursor-not-allowed disabled:opacity-50"
            >
              <div className="flex items-center gap-3.5">
                <div className="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-brand text-white">
                  <ListChecks className="h-5 w-5" strokeWidth={2.1} />
                </div>
                <div>
                  <div className="flex flex-wrap items-center gap-2">
                    <span className="font-bold text-ink">
                      Mix aus {TARGET_MULTI_COUNT} Kategorien
                    </span>
                    <span className="rounded-full bg-brand px-2 py-0.5 text-[11px] font-bold text-white">
                      1.2× Punkte
                    </span>
                  </div>
                  <p className="mt-0.5 text-xs text-ink-muted">
                    Wähle genau {TARGET_MULTI_COUNT} Lieblingskategorien • +20 % Bonuspunkte
                  </p>
                </div>
              </div>
              <ArrowRight className="h-5 w-5 shrink-0 text-brand transition-transform group-hover:translate-x-0.5" />
            </button>
          )}
        </div>
      ) : (
        <div className="sticky top-14 z-20 mb-5 rounded-2xl border border-brand/40 bg-white/95 p-3.5 shadow-sm backdrop-blur-sm md:top-16">
          <div className="flex flex-wrap items-center justify-between gap-2.5">
            <div>
              <div className="flex items-center gap-2 text-sm font-bold text-ink">
                <ListChecks className="h-4 w-4 text-brand" />
                <span>
                  {selectedIds.length} / {TARGET_MULTI_COUNT} Kategorien gewählt
                </span>
                <span className="rounded-full bg-accent-soft px-2 py-0.5 text-[10px] font-bold text-amber-800">
                  1.2×
                </span>
              </div>
              <p className="text-[11px] text-ink-muted">
                Tippe genau {TARGET_MULTI_COUNT} Themen unten an – egal ob Kinder, Spezial oder Standard.
              </p>
            </div>
            <div className="flex flex-wrap items-center gap-2">
              <button
                type="button"
                onClick={handlePickRandomMix}
                className="btn-secondary px-2.5 py-1.5 text-xs"
              >
                <Shuffle className="h-3.5 w-3.5" />
                <span>{TARGET_MULTI_COUNT} zufällig</span>
              </button>
              <button
                type="button"
                onClick={() => {
                  setMultiMode(false);
                  setSelectedIds([]);
                }}
                className="btn-secondary px-2.5 py-1.5 text-xs"
              >
                <X className="h-3.5 w-3.5" />
                <span>Abbrechen</span>
              </button>
              <button
                type="button"
                disabled={disabled || selectedIds.length !== TARGET_MULTI_COUNT}
                onClick={handleStartMulti}
                className="btn-primary px-3.5 py-1.5 text-xs"
              >
                <span>Starten</span>
                <ArrowRight className="h-3.5 w-3.5" />
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Kids Topics Section */}
      {kidsTopics.length > 0 && (
        <section className="space-y-2.5">
          <button
            type="button"
            onClick={() => setKidsOpen((prev) => !prev)}
            aria-expanded={kidsOpen}
            className="flex w-full items-center justify-between gap-2 rounded-xl px-1 py-1 text-left transition-colors hover:bg-sky-50/70 dark:hover:bg-sky-950/30"
          >
            <span className="flex items-center gap-2">
              <Smile className="h-4 w-4 text-sky-600 dark:text-sky-400" />
              <h3 className="text-xs font-bold uppercase tracking-wide text-sky-800 dark:text-sky-300">
                Kinderthemen ({kidsTopics.length})
              </h3>
            </span>
            {kidsOpen ? (
              <ChevronUp className="h-4 w-4 text-sky-700/70 dark:text-sky-300/70" />
            ) : (
              <ChevronDown className="h-4 w-4 text-sky-700/70 dark:text-sky-300/70" />
            )}
          </button>
          {kidsOpen && (
            <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
              {kidsTopics.map((topic) => renderTopicButton(topic, true))}
            </div>
          )}
        </section>
      )}

      {/* Special Topics Section */}
      {specialTopics.length > 0 && (
        <section
          className={`space-y-2.5 ${
            kidsTopics.length > 0 ? 'mt-5 border-t border-borderline pt-4' : ''
          }`}
        >
          <button
            type="button"
            onClick={() => setSpecialOpen((prev) => !prev)}
            aria-expanded={specialOpen}
            className="flex w-full items-center justify-between gap-2 rounded-xl px-1 py-1 text-left transition-colors hover:bg-amber-50/70 dark:hover:bg-amber-950/30"
          >
            <span className="flex items-center gap-2">
              <Sparkles className="h-4 w-4 text-accent" />
              <h3 className="text-xs font-bold uppercase tracking-wide text-amber-800 dark:text-amber-300">
                Spezialthemen ({specialTopics.length})
              </h3>
            </span>
            {specialOpen ? (
              <ChevronUp className="h-4 w-4 text-amber-700/70 dark:text-amber-300/70" />
            ) : (
              <ChevronDown className="h-4 w-4 text-amber-700/70 dark:text-amber-300/70" />
            )}
          </button>
          {specialOpen && (
            <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
              {specialTopics.map((topic) => renderTopicButton(topic, true))}
            </div>
          )}
        </section>
      )}

      {/* Standard Topics Section */}
      {standardTopics.length > 0 && (
        <section
          className={`space-y-2.5 ${
            kidsTopics.length > 0 || specialTopics.length > 0
              ? 'mt-5 border-t border-borderline pt-4'
              : ''
          }`}
        >
          <button
            type="button"
            onClick={() => setStandardOpen((prev) => !prev)}
            aria-expanded={standardOpen}
            className="flex w-full items-center justify-between gap-2 rounded-xl px-1 py-1 text-left transition-colors hover:bg-slate-50 dark:hover:bg-slate-800/40"
          >
            <span className="flex items-center gap-2">
              <Layers className="h-4 w-4 text-brand" />
              <h3 className="text-xs font-bold uppercase tracking-wide text-ink-subtle">
                Standardthemen ({standardTopics.length})
              </h3>
            </span>
            {standardOpen ? (
              <ChevronUp className="h-4 w-4 text-ink-subtle" />
            ) : (
              <ChevronDown className="h-4 w-4 text-ink-subtle" />
            )}
          </button>
          {standardOpen && (
            <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
              {standardTopics.map((topic) => renderTopicButton(topic, false))}
            </div>
          )}
        </section>
      )}
    </div>
  );
};
