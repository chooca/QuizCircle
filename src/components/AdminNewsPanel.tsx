import React, { useRef, useState } from 'react';
import {
  Newspaper,
  Plus,
  Trash2,
  Pencil,
  Check,
  X,
  Sparkles,
  FolderPlus,
  PlusCircle,
  Megaphone,
  RefreshCw,
  Bold,
  Italic,
  Smile,
  Eye,
} from 'lucide-react';
import { formatGermanDate } from '../lib/scoring';
import { NEWS_EMOJIS, renderNewsText } from '../lib/newsFormat';
import type { AppNewsItem, AppNewsSource } from '../types';

interface AdminNewsPanelProps {
  items: AppNewsItem[];
  loading: boolean;
  onRefresh: () => Promise<void>;
  onCreate: (payload: {
    title: string;
    body: string | null;
    source: 'manual' | 'quizcircle' | 'feature';
  }) => Promise<void>;
  onUpdate: (
    itemKey: string,
    payload: {
      title: string;
      body: string | null;
      source?: 'manual' | 'quizcircle' | 'feature' | null;
    }
  ) => Promise<void>;
  onDelete: (itemKey: string) => Promise<void>;
}

function getSourceBadge(source: AppNewsSource) {
  switch (source) {
    case 'quizcircle':
      return {
        label: 'QuizCircle',
        icon: Megaphone,
        className:
          'border-amber-300/80 bg-amber-50 text-amber-800 dark:border-amber-500/40 dark:bg-amber-950/50 dark:text-amber-300',
      };
    case 'feature':
      return {
        label: 'Feature (auto)',
        icon: Sparkles,
        className:
          'border-indigo-200 bg-indigo-50 text-indigo-700 dark:border-indigo-500/35 dark:bg-indigo-950/50 dark:text-indigo-300',
      };
    case 'new_topic':
      return {
        label: 'Neues Thema (auto)',
        icon: FolderPlus,
        className:
          'border-emerald-200 bg-emerald-50 text-emerald-700 dark:border-emerald-500/35 dark:bg-emerald-950/50 dark:text-emerald-300',
      };
    case 'topic_expanded':
      return {
        label: 'Aufstockung (auto)',
        icon: PlusCircle,
        className:
          'border-sky-200 bg-sky-50 text-sky-700 dark:border-sky-500/35 dark:bg-sky-950/50 dark:text-sky-300',
      };
    default:
      return {
        label: 'App-News',
        icon: Megaphone,
        className:
          'border-brand/25 bg-brand-soft/60 text-brand-dark dark:border-teal-500/35 dark:bg-teal-950/50 dark:text-teal-300',
      };
  }
}

interface NewsFormatToolbarProps {
  textareaRef: React.RefObject<HTMLTextAreaElement | null>;
  value: string;
  onChange: (next: string) => void;
  showPreview: boolean;
  onTogglePreview: () => void;
  emojiOpen: boolean;
  onToggleEmoji: () => void;
  onCloseEmoji: () => void;
}

const NewsFormatToolbar: React.FC<NewsFormatToolbarProps> = ({
  textareaRef,
  value,
  onChange,
  showPreview,
  onTogglePreview,
  emojiOpen,
  onToggleEmoji,
  onCloseEmoji,
}) => {
  const wrapSelection = (marker: string, placeholder: string) => {
    const el = textareaRef.current;
    const start = el?.selectionStart ?? value.length;
    const end = el?.selectionEnd ?? value.length;
    const selected = value.slice(start, end);
    const inner = selected || placeholder;
    const insertion = `${marker}${inner}${marker}`;
    const next = `${value.slice(0, start)}${insertion}${value.slice(end)}`;
    if (next.length > 600) return;
    onChange(next);
    requestAnimationFrame(() => {
      if (!el) return;
      el.focus();
      const selStart = start + marker.length;
      const selEnd = selStart + inner.length;
      el.setSelectionRange(selStart, selEnd);
    });
  };

  const insertEmoji = (emoji: string) => {
    const el = textareaRef.current;
    const start = el?.selectionStart ?? value.length;
    const end = el?.selectionEnd ?? value.length;
    const next = `${value.slice(0, start)}${emoji}${value.slice(end)}`;
    if (next.length > 600) return;
    onChange(next);
    onCloseEmoji();
    requestAnimationFrame(() => {
      if (!el) return;
      el.focus();
      const pos = start + emoji.length;
      el.setSelectionRange(pos, pos);
    });
  };

  return (
    <div className="relative mb-1.5 flex flex-wrap items-center justify-between gap-2">
      <div className="flex flex-wrap items-center gap-1">
        <button
          type="button"
          onClick={() => wrapSelection('**', 'fett')}
          title="Fett (**Text**)"
          className="inline-flex h-7 w-7 items-center justify-center rounded-lg border border-borderline bg-white text-ink-muted transition-colors hover:border-brand/40 hover:bg-brand-soft/40 hover:text-ink dark:bg-slate-900"
        >
          <Bold className="h-3.5 w-3.5" />
        </button>
        <button
          type="button"
          onClick={() => wrapSelection('*', 'kursiv')}
          title="Kursiv (*Text*)"
          className="inline-flex h-7 w-7 items-center justify-center rounded-lg border border-borderline bg-white text-ink-muted transition-colors hover:border-brand/40 hover:bg-brand-soft/40 hover:text-ink dark:bg-slate-900"
        >
          <Italic className="h-3.5 w-3.5" />
        </button>
        <button
          type="button"
          onClick={onToggleEmoji}
          title="Emoji einfügen"
          aria-expanded={emojiOpen}
          className={`inline-flex h-7 items-center gap-1 rounded-lg border px-2 text-[11px] font-semibold transition-colors ${
            emojiOpen
              ? 'border-brand/50 bg-brand-soft/60 text-brand-dark'
              : 'border-borderline bg-white text-ink-muted hover:border-brand/40 hover:bg-brand-soft/40 hover:text-ink dark:bg-slate-900'
          }`}
        >
          <Smile className="h-3.5 w-3.5" />
          <span className="hidden sm:inline">Emoji</span>
        </button>
        <span className="ml-1 hidden text-[10px] text-ink-subtle sm:inline">
          **fett** · *kursiv*
        </span>
      </div>

      <button
        type="button"
        onClick={onTogglePreview}
        aria-pressed={showPreview}
        className={`inline-flex h-7 items-center gap-1 rounded-lg border px-2 text-[11px] font-semibold transition-colors ${
          showPreview
            ? 'border-indigo-300 bg-indigo-50 text-indigo-700 dark:border-indigo-500/40 dark:bg-indigo-950/50 dark:text-indigo-300'
            : 'border-borderline bg-white text-ink-muted hover:bg-slate-50 hover:text-ink dark:bg-slate-900'
        }`}
      >
        <Eye className="h-3.5 w-3.5" />
        <span>Vorschau</span>
      </button>

      {emojiOpen && (
        <div
          className="absolute left-0 top-8 z-20 grid w-64 grid-cols-6 gap-1 rounded-xl border border-borderline bg-white p-2 shadow-lg dark:bg-slate-900"
          role="menu"
          aria-label="Emojis auswählen"
        >
          {NEWS_EMOJIS.map((emoji) => (
            <button
              key={emoji}
              type="button"
              onClick={() => insertEmoji(emoji)}
              className="flex h-8 w-8 items-center justify-center rounded-lg text-base transition-colors hover:bg-slate-100 dark:hover:bg-slate-800"
            >
              {emoji}
            </button>
          ))}
        </div>
      )}
    </div>
  );
};

export const AdminNewsPanel: React.FC<AdminNewsPanelProps> = ({
  items,
  loading,
  onRefresh,
  onCreate,
  onUpdate,
  onDelete,
}) => {
  const [title, setTitle] = useState('');
  const [body, setBody] = useState('');
  const [source, setSource] = useState<'manual' | 'quizcircle' | 'feature'>('manual');
  const [submitting, setSubmitting] = useState(false);
  const [busyKey, setBusyKey] = useState<string | null>(null);
  const [localError, setLocalError] = useState<string | null>(null);
  const [createEmojiOpen, setCreateEmojiOpen] = useState(false);
  const [createPreview, setCreatePreview] = useState(false);
  const createBodyRef = useRef<HTMLTextAreaElement | null>(null);

  const [editingKey, setEditingKey] = useState<string | null>(null);
  const [editTitle, setEditTitle] = useState('');
  const [editBody, setEditBody] = useState('');
  const [editSource, setEditSource] = useState<'manual' | 'quizcircle' | 'feature'>('manual');
  const [savingEdit, setSavingEdit] = useState(false);
  const [editEmojiOpen, setEditEmojiOpen] = useState(false);
  const [editPreview, setEditPreview] = useState(false);
  const editBodyRef = useRef<HTMLTextAreaElement | null>(null);

  const startEdit = (item: AppNewsItem) => {
    setLocalError(null);
    setEditingKey(item.item_key);
    setEditTitle(item.title);
    setEditBody(item.body ?? '');
    setEditEmojiOpen(false);
    setEditPreview(false);
    setEditSource(
      item.source === 'feature'
        ? 'feature'
        : item.source === 'quizcircle'
        ? 'quizcircle'
        : 'manual'
    );
  };

  const cancelEdit = () => {
    setEditingKey(null);
    setEditEmojiOpen(false);
    setEditPreview(false);
    setLocalError(null);
  };

  const handleSaveEdit = async (e: React.FormEvent, item: AppNewsItem) => {
    e.preventDefault();
    const trimmedTitle = editTitle.trim();
    if (trimmedTitle.length < 2) {
      setLocalError('Bitte gib einen Titel mit mindestens 2 Zeichen ein.');
      return;
    }
    setLocalError(null);
    setSavingEdit(true);
    try {
      const canChangeSource =
        item.source === 'manual' || item.source === 'quizcircle' || item.source === 'feature';
      await onUpdate(item.item_key, {
        title: trimmedTitle,
        body: editBody.trim() || null,
        source: canChangeSource ? editSource : null,
      });
      setEditingKey(null);
    } catch (err) {
      setLocalError(err instanceof Error ? err.message : 'News konnte nicht gespeichert werden.');
    } finally {
      setSavingEdit(false);
    }
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    const trimmedTitle = title.trim();
    if (trimmedTitle.length < 2) {
      setLocalError('Bitte gib einen Titel mit mindestens 2 Zeichen ein.');
      return;
    }
    setLocalError(null);
    setSubmitting(true);
    try {
      await onCreate({
        title: trimmedTitle,
        body: body.trim() || null,
        source,
      });
      setTitle('');
      setBody('');
      setSource('manual');
      setCreateEmojiOpen(false);
      setCreatePreview(false);
    } catch (err) {
      setLocalError(err instanceof Error ? err.message : 'News konnte nicht angelegt werden.');
    } finally {
      setSubmitting(false);
    }
  };

  const handleDelete = async (item: AppNewsItem) => {
    const promptText = item.is_auto
      ? `Automatischen Eintrag „${item.title}“ wirklich aus QuizCircle News entfernen? Er wird nicht erneut angezeigt.`
      : `News-Eintrag „${item.title}“ wirklich löschen?`;
    if (!window.confirm(promptText)) return;

    setLocalError(null);
    setBusyKey(item.item_key);
    try {
      await onDelete(item.item_key);
    } catch (err) {
      setLocalError(err instanceof Error ? err.message : 'News konnte nicht gelöscht werden.');
    } finally {
      setBusyKey(null);
    }
  };

  return (
    <div className="space-y-4">
      <form onSubmit={(e) => void handleSubmit(e)} className="card space-y-3 p-5">
        <div className="flex items-center gap-2">
          <Newspaper className="h-5 w-5 text-indigo-600 dark:text-indigo-400" />
          <h2 className="text-base font-bold text-ink">Neue QuizCircle News anlegen</h2>
        </div>
        <p className="text-xs leading-relaxed text-ink-muted">
          Erscheint sofort oben auf der Startseite unter <strong>QuizCircle News</strong>. Neue
          Themen und Themenaufstockungen der letzten 14 Tage werden automatisch eingeblendet und
          können unten bei Bedarf ausgeblendet/gelöscht werden.
        </p>

        {localError && (
          <div className="rounded-xl border border-red-200 bg-wrong-soft px-3.5 py-2 text-xs font-medium text-wrong">
            {localError}
          </div>
        )}

        <div className="grid grid-cols-1 gap-3 sm:grid-cols-3">
          <div className="sm:col-span-2">
            <label htmlFor="news-title" className="label-text">
              Titel *
            </label>
            <input
              id="news-title"
              type="text"
              required
              minLength={2}
              maxLength={160}
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              placeholder="z. B. Sommer-Update oder Wartungshinweis"
              className="input-field text-sm"
            />
          </div>
          <div>
            <label htmlFor="news-source" className="label-text">
              Typ
            </label>
            <select
              id="news-source"
              value={source}
              onChange={(e) => setSource(e.target.value as 'manual' | 'quizcircle' | 'feature')}
              className="input-field text-sm"
            >
              <option value="manual">App-News</option>
              <option value="quizcircle">QuizCircle</option>
              <option value="feature">Neues Feature</option>
            </select>
          </div>
        </div>

        <div>
          <label htmlFor="news-body" className="label-text">
            Beschreibung (optional)
          </label>
          <NewsFormatToolbar
            textareaRef={createBodyRef}
            value={body}
            onChange={setBody}
            showPreview={createPreview}
            onTogglePreview={() => setCreatePreview((prev) => !prev)}
            emojiOpen={createEmojiOpen}
            onToggleEmoji={() => setCreateEmojiOpen((prev) => !prev)}
            onCloseEmoji={() => setCreateEmojiOpen(false)}
          />
          {createPreview ? (
            <div className="min-h-[68px] rounded-xl border border-indigo-200/80 bg-indigo-50/40 px-3 py-2 text-sm text-ink-muted whitespace-pre-line break-words dark:border-indigo-500/30 dark:bg-indigo-950/30">
              {body.trim() ? (
                renderNewsText(body)
              ) : (
                <span className="italic text-ink-subtle">Noch kein Text zur Vorschau…</span>
              )}
            </div>
          ) : (
            <textarea
              ref={createBodyRef}
              id="news-body"
              rows={3}
              maxLength={600}
              value={body}
              onChange={(e) => setBody(e.target.value)}
              placeholder="Kurze Erklärung zu dem Update oder Hinweis… (**fett**, *kursiv*, Emojis)"
              className="input-field resize-y text-sm"
            />
          )}
          <div className="mt-1 text-right text-[10px] tabular-nums text-ink-subtle">
            {body.length}/600
          </div>
        </div>

        <div className="flex justify-end">
          <button
            type="submit"
            disabled={submitting || title.trim().length < 2}
            className="btn-primary text-xs disabled:opacity-50"
          >
            <Plus className="h-4 w-4" />
            <span>{submitting ? 'Speichere…' : 'News veröffentlichen'}</span>
          </button>
        </div>
      </form>

      <div className="card space-y-3 p-5">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div className="flex items-center gap-2">
            <h3 className="text-base font-bold text-ink">
              Aktive Einträge ({items.length})
            </h3>
          </div>
          <button
            type="button"
            disabled={loading}
            onClick={() => void onRefresh()}
            className="btn-secondary px-3 py-1.5 text-xs disabled:opacity-50"
          >
            <RefreshCw className={`h-3.5 w-3.5 ${loading ? 'animate-spin' : ''}`} />
            <span>Aktualisieren</span>
          </button>
        </div>

        {loading && items.length === 0 ? (
          <p className="py-6 text-center text-xs text-ink-subtle">Lade QuizCircle News…</p>
        ) : items.length === 0 ? (
          <p className="py-6 text-center text-xs text-ink-muted">
            Aktuell keine aktiven News-Einträge.
          </p>
        ) : (
          <ul className="space-y-2">
            {items.map((item) => {
              const badge = getSourceBadge(item.source);
              const Icon = badge.icon;
              const isBusy = busyKey === item.item_key;
              const isEditing = editingKey === item.item_key;
              const canChangeSource =
                item.source === 'manual' ||
                item.source === 'quizcircle' ||
                item.source === 'feature';
              return (
                <li
                  key={item.item_key}
                  className="rounded-xl border border-borderline bg-canvas/50 px-3.5 py-2.5"
                >
                  {isEditing ? (
                    <form
                      onSubmit={(e) => void handleSaveEdit(e, item)}
                      className="space-y-2.5"
                    >
                      <div className="flex flex-wrap items-center gap-1.5">
                        <span
                          className={`inline-flex items-center gap-1 rounded-full border px-2 py-0.5 text-[10px] font-bold ${badge.className}`}
                        >
                          <Icon className="h-2.5 w-2.5" />
                          <span>{badge.label}</span>
                        </span>
                        <span className="text-[11px] text-ink-subtle">Bearbeiten</span>
                      </div>

                      <div
                        className={`grid grid-cols-1 gap-2 ${
                          canChangeSource ? 'sm:grid-cols-3' : ''
                        }`}
                      >
                        <input
                          type="text"
                          required
                          minLength={2}
                          maxLength={160}
                          value={editTitle}
                          onChange={(e) => setEditTitle(e.target.value)}
                          placeholder="Titel"
                          className={`input-field py-2 text-sm ${
                            canChangeSource ? 'sm:col-span-2' : ''
                          }`}
                          autoFocus
                        />
                        {canChangeSource && (
                          <select
                            value={editSource}
                            onChange={(e) =>
                              setEditSource(
                                e.target.value as 'manual' | 'quizcircle' | 'feature'
                              )
                            }
                            className="input-field py-2 text-sm"
                          >
                            <option value="manual">App-News</option>
                            <option value="quizcircle">QuizCircle</option>
                            <option value="feature">Neues Feature</option>
                          </select>
                        )}
                      </div>

                      <div>
                        <NewsFormatToolbar
                          textareaRef={editBodyRef}
                          value={editBody}
                          onChange={setEditBody}
                          showPreview={editPreview}
                          onTogglePreview={() => setEditPreview((prev) => !prev)}
                          emojiOpen={editEmojiOpen}
                          onToggleEmoji={() => setEditEmojiOpen((prev) => !prev)}
                          onCloseEmoji={() => setEditEmojiOpen(false)}
                        />
                        {editPreview ? (
                          <div className="min-h-[60px] rounded-xl border border-indigo-200/80 bg-indigo-50/40 px-3 py-2 text-sm text-ink-muted whitespace-pre-line break-words dark:border-indigo-500/30 dark:bg-indigo-950/30">
                            {editBody.trim() ? (
                              renderNewsText(editBody)
                            ) : (
                              <span className="italic text-ink-subtle">
                                Noch kein Text zur Vorschau…
                              </span>
                            )}
                          </div>
                        ) : (
                          <textarea
                            ref={editBodyRef}
                            rows={3}
                            maxLength={600}
                            value={editBody}
                            onChange={(e) => setEditBody(e.target.value)}
                            placeholder="Beschreibung (optional)… (**fett**, *kursiv*, Emojis)"
                            className="input-field resize-y py-2 text-sm"
                          />
                        )}
                        <div className="mt-1 text-right text-[10px] tabular-nums text-ink-subtle">
                          {editBody.length}/600
                        </div>
                      </div>

                      <div className="flex items-center justify-end gap-2">
                        <button
                          type="button"
                          disabled={savingEdit}
                          onClick={cancelEdit}
                          className="btn-secondary px-3 py-1.5 text-xs"
                        >
                          <X className="h-3.5 w-3.5" />
                          <span>Abbrechen</span>
                        </button>
                        <button
                          type="submit"
                          disabled={savingEdit || editTitle.trim().length < 2}
                          className="btn-primary px-3 py-1.5 text-xs disabled:opacity-50"
                        >
                          <Check className="h-3.5 w-3.5" />
                          <span>{savingEdit ? 'Speichere…' : 'Speichern'}</span>
                        </button>
                      </div>
                    </form>
                  ) : (
                    <div className="flex items-start justify-between gap-3">
                      <div className="min-w-0 flex-1">
                        <div className="flex flex-wrap items-center gap-1.5">
                          <span
                            className={`inline-flex items-center gap-1 rounded-full border px-2 py-0.5 text-[10px] font-bold ${badge.className}`}
                          >
                            <Icon className="h-2.5 w-2.5" />
                            <span>{badge.label}</span>
                          </span>
                          <span className="text-[11px] text-ink-subtle">
                            {formatGermanDate(item.created_at)}
                          </span>
                        </div>
                        <div className="mt-1 text-sm font-semibold text-ink">
                          {renderNewsText(item.title)}
                        </div>
                        {item.body && (
                          <p className="mt-0.5 whitespace-pre-line break-words text-xs text-ink-muted">
                            {renderNewsText(item.body)}
                          </p>
                        )}
                      </div>
                      <div className="flex shrink-0 items-center gap-1.5">
                        <button
                          type="button"
                          disabled={isBusy}
                          onClick={() => startEdit(item)}
                          title="News bearbeiten"
                          className="inline-flex items-center gap-1 rounded-lg border border-borderline bg-white px-2.5 py-1.5 text-xs font-semibold text-ink-muted transition-colors hover:border-brand/40 hover:bg-brand-soft/40 hover:text-brand-dark disabled:opacity-50 dark:bg-slate-900"
                        >
                          <Pencil className="h-3.5 w-3.5" />
                          <span className="hidden sm:inline">Bearbeiten</span>
                        </button>
                        <button
                          type="button"
                          disabled={isBusy}
                          onClick={() => void handleDelete(item)}
                          title={
                            item.is_auto ? 'Automatischen Eintrag entfernen' : 'News löschen'
                          }
                          className="inline-flex items-center gap-1 rounded-lg border border-red-200 bg-white px-2.5 py-1.5 text-xs font-semibold text-wrong transition-colors hover:bg-red-50 disabled:opacity-50 dark:border-red-500/35 dark:bg-slate-900 dark:hover:bg-red-950/40"
                        >
                          <Trash2 className="h-3.5 w-3.5" />
                          <span className="hidden sm:inline">{isBusy ? '…' : 'Löschen'}</span>
                        </button>
                      </div>
                    </div>
                  )}
                </li>
              );
            })}
          </ul>
        )}
      </div>
    </div>
  );
};
