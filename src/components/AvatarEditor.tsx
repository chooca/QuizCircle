import React, { useState } from 'react';
import { Check, Dices, Sparkles, X } from 'lucide-react';
import {
  AVATAR_ACCESSORIES,
  AVATAR_BACKGROUNDS,
  AVATAR_CHARACTERS,
  formatAvatarKey,
  randomAvatarConfig,
  resolveAvatarConfig,
  type AvatarCategory,
  type AvatarConfig,
} from '../lib/avatars';
import { PlayerAvatar } from './PlayerAvatar';

interface AvatarEditorProps {
  currentAvatarKey?: string | null;
  playerName: string;
  playerId: string;
  saving?: boolean;
  onSave: (avatarKey: string) => Promise<void> | void;
  onCancel: () => void;
}

export const AvatarEditor: React.FC<AvatarEditorProps> = ({
  currentAvatarKey,
  playerName,
  playerId,
  saving = false,
  onSave,
  onCancel,
}) => {
  const initialConfig = resolveAvatarConfig(currentAvatarKey, playerId || playerName);
  const initialCategory: AvatarCategory =
    AVATAR_CHARACTERS.find((c) => c.id === initialConfig.character)?.category ?? 'animals';

  const [draft, setDraft] = useState<AvatarConfig>(initialConfig);
  const [category, setCategory] = useState<AvatarCategory>(initialCategory);

  const visibleCharacters = AVATAR_CHARACTERS.filter((c) => c.category === category);
  const activeCharMeta = AVATAR_CHARACTERS.find((c) => c.id === draft.character);
  const activeBgMeta = AVATAR_BACKGROUNDS.find((b) => b.id === draft.bg);
  const activeAccMeta = AVATAR_ACCESSORIES.find((a) => a.id === draft.accessory);

  const handleRandomize = () => {
    const next = randomAvatarConfig();
    setDraft(next);
    const meta = AVATAR_CHARACTERS.find((c) => c.id === next.character);
    if (meta) setCategory(meta.category);
  };

  const handleConfirm = () => {
    void onSave(formatAvatarKey(draft));
  };

  return (
    <div className="mt-4 rounded-2xl border border-brand/25 bg-slate-50/80 p-4 dark:bg-slate-900/50 animate-fade-in">
      {/* Live Preview Header */}
      <div className="flex items-center justify-between gap-3">
        <div className="flex items-center gap-3 min-w-0">
          <div className="relative">
            <PlayerAvatar
              config={draft}
              size={72}
              className="shadow-sm ring-2 ring-white dark:ring-slate-800"
              title={`Vorschau: ${activeCharMeta?.label ?? 'Avatar'}`}
            />
          </div>
          <div className="min-w-0">
            <div className="flex items-center gap-1.5 text-sm font-bold text-ink">
              <Sparkles className="h-3.5 w-3.5 text-brand" />
              <span>Avatar gestalten</span>
            </div>
            <div className="mt-0.5 truncate text-xs text-ink-muted">
              {activeCharMeta?.label} • {activeBgMeta?.label}
              {draft.accessory !== 'none' ? ` • ${activeAccMeta?.label}` : ''}
            </div>
          </div>
        </div>

        <button
          type="button"
          onClick={handleRandomize}
          disabled={saving}
          className="inline-flex shrink-0 items-center gap-1.5 rounded-xl border border-slate-200 bg-white px-2.5 py-2 text-xs font-semibold text-ink shadow-sm transition-colors hover:bg-brand-soft/40 hover:border-brand/40 dark:border-slate-700 dark:bg-slate-800"
          title="Zufälligen Avatar würfeln"
        >
          <Dices className="h-4 w-4 text-brand" />
          <span className="hidden sm:inline">Zufällig</span>
        </button>
      </div>

      {/* Category Tabs */}
      <div className="mt-4 grid grid-cols-4 gap-1 rounded-xl border border-slate-200 bg-white p-1 dark:border-slate-700 dark:bg-slate-800">
        <button
          type="button"
          onClick={() => setCategory('animals')}
          className={`min-w-0 truncate rounded-lg px-0.5 py-1.5 text-center text-[10px] font-semibold leading-tight transition-colors sm:px-2 sm:text-xs ${
            category === 'animals'
              ? 'bg-brand text-white shadow-sm'
              : 'text-ink-muted hover:text-ink'
          }`}
        >
          Tierbabies
        </button>
        <button
          type="button"
          onClick={() => setCategory('monsters')}
          className={`min-w-0 truncate rounded-lg px-0.5 py-1.5 text-center text-[10px] font-semibold leading-tight transition-colors sm:px-2 sm:text-xs ${
            category === 'monsters'
              ? 'bg-brand text-white shadow-sm'
              : 'text-ink-muted hover:text-ink'
          }`}
        >
          Monster
        </button>
        <button
          type="button"
          onClick={() => setCategory('smileys')}
          className={`min-w-0 truncate rounded-lg px-0.5 py-1.5 text-center text-[10px] font-semibold leading-tight transition-colors sm:px-2 sm:text-xs ${
            category === 'smileys'
              ? 'bg-brand text-white shadow-sm'
              : 'text-ink-muted hover:text-ink'
          }`}
        >
          Smileys
        </button>
        <button
          type="button"
          onClick={() => setCategory('dumplings')}
          className={`min-w-0 truncate rounded-lg px-0.5 py-1.5 text-center text-[10px] font-semibold leading-tight transition-colors sm:px-2 sm:text-xs ${
            category === 'dumplings'
              ? 'bg-brand text-white shadow-sm'
              : 'text-ink-muted hover:text-ink'
          }`}
        >
          Dumpling
        </button>
      </div>

      {/* Character Grid */}
      <div className="mt-3 grid grid-cols-4 gap-2">
        {visibleCharacters.map((item) => {
          const selected = draft.character === item.id;
          return (
            <button
              key={item.id}
              type="button"
              onClick={() => setDraft((prev) => ({ ...prev, character: item.id }))}
              className={`flex flex-col items-center gap-1 rounded-xl border p-2 transition-all ${
                selected
                  ? 'border-brand bg-brand-soft/40 ring-2 ring-brand/25'
                  : 'border-slate-200 bg-white hover:border-brand/40 dark:border-slate-700 dark:bg-slate-800/80'
              }`}
              title={item.label}
              aria-pressed={selected}
            >
              <PlayerAvatar
                config={{ character: item.id, bg: draft.bg, accessory: draft.accessory }}
                size={40}
              />
              <span className="w-full truncate text-center text-[10px] font-semibold text-ink-muted">
                {item.label}
              </span>
            </button>
          );
        })}
      </div>

      {/* Background Color Swatches */}
      <div className="mt-4">
        <div className="text-[11px] font-semibold uppercase tracking-wide text-ink-subtle">
          Hintergrund
        </div>
        <div className="mt-2 flex flex-wrap gap-2">
          {AVATAR_BACKGROUNDS.map((bg) => {
            const selected = draft.bg === bg.id;
            return (
              <button
                key={bg.id}
                type="button"
                onClick={() => setDraft((prev) => ({ ...prev, bg: bg.id }))}
                className={`flex h-7 w-7 items-center justify-center rounded-full border-2 transition-transform ${
                  selected
                    ? 'scale-110 border-brand ring-2 ring-brand/25'
                    : 'border-transparent hover:scale-105'
                }`}
                style={{ backgroundColor: bg.fill, boxShadow: `inset 0 0 0 1.5px ${bg.ring}` }}
                title={bg.label}
                aria-label={`Hintergrund ${bg.label}`}
                aria-pressed={selected}
              >
                {selected && <Check className="h-3.5 w-3.5 text-slate-800" strokeWidth={3} />}
              </button>
            );
          })}
        </div>
      </div>

      {/* Accessory Chips */}
      <div className="mt-4">
        <div className="text-[11px] font-semibold uppercase tracking-wide text-ink-subtle">
          Accessoire
        </div>
        <div className="mt-2 flex flex-wrap gap-1.5">
          {AVATAR_ACCESSORIES.map((acc) => {
            const selected = draft.accessory === acc.id;
            return (
              <button
                key={acc.id}
                type="button"
                onClick={() => setDraft((prev) => ({ ...prev, accessory: acc.id }))}
                className={`rounded-lg border px-2.5 py-1 text-[11px] font-semibold transition-colors ${
                  selected
                    ? 'border-brand bg-brand text-white'
                    : 'border-slate-200 bg-white text-ink-muted hover:border-brand/40 hover:text-ink dark:border-slate-700 dark:bg-slate-800'
                }`}
                aria-pressed={selected}
              >
                {acc.label}
              </button>
            );
          })}
        </div>
      </div>

      {/* Action Buttons */}
      <div className="mt-4 flex items-center justify-end gap-2 border-t border-slate-200 pt-3 dark:border-slate-700">
        <button
          type="button"
          onClick={onCancel}
          disabled={saving}
          className="btn-secondary px-3 py-1.5 text-xs"
        >
          <X className="h-3.5 w-3.5" />
          <span>Abbrechen</span>
        </button>
        <button
          type="button"
          onClick={handleConfirm}
          disabled={saving}
          className="btn-primary px-3.5 py-1.5 text-xs"
        >
          <Check className="h-3.5 w-3.5" />
          <span>{saving ? 'Speichere…' : 'Avatar speichern'}</span>
        </button>
      </div>
    </div>
  );
};
