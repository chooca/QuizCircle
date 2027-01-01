import React, { useState } from 'react';
import {
  Newspaper,
  Plus,
  Trash2,
  Sparkles,
  FolderPlus,
  PlusCircle,
  Megaphone,
  RefreshCw,
} from 'lucide-react';
import { formatGermanDate } from '../lib/scoring';
import type { AppNewsItem, AppNewsSource } from '../types';

interface AdminNewsPanelProps {
  items: AppNewsItem[];
  loading: boolean;
  onRefresh: () => Promise<void>;
  onCreate: (payload: {
    title: string;
    body: string | null;
    source: 'manual' | 'feature';
  }) => Promise<void>;
  onDelete: (itemKey: string) => Promise<void>;
}

function getSourceBadge(source: AppNewsSource) {
  switch (source) {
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

export const AdminNewsPanel: React.FC<AdminNewsPanelProps> = ({
  items,
  loading,
  onRefresh,
  onCreate,
  onDelete,
}) => {
  const [title, setTitle] = useState('');
  const [body, setBody] = useState('');
  const [source, setSource] = useState<'manual' | 'feature'>('manual');
  const [submitting, setSubmitting] = useState(false);
  const [busyKey, setBusyKey] = useState<string | null>(null);
  const [localError, setLocalError] = useState<string | null>(null);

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
              onChange={(e) => setSource(e.target.value as 'manual' | 'feature')}
              className="input-field text-sm"
            >
              <option value="manual">App-News</option>
              <option value="feature">Neues Feature</option>
            </select>
          </div>
        </div>

        <div>
          <label htmlFor="news-body" className="label-text">
            Beschreibung (optional)
          </label>
          <textarea
            id="news-body"
            rows={2}
            maxLength={600}
            value={body}
            onChange={(e) => setBody(e.target.value)}
            placeholder="Kurze Erklärung zu dem Update oder Hinweis…"
            className="input-field resize-none text-sm"
          />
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
              return (
                <li
                  key={item.item_key}
                  className="flex items-start justify-between gap-3 rounded-xl border border-borderline bg-canvas/50 px-3.5 py-2.5"
                >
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
                    <div className="mt-1 text-sm font-semibold text-ink">{item.title}</div>
                    {item.body && (
                      <p className="mt-0.5 text-xs text-ink-muted">{item.body}</p>
                    )}
                  </div>
                  <button
                    type="button"
                    disabled={isBusy}
                    onClick={() => void handleDelete(item)}
                    title={item.is_auto ? 'Automatischen Eintrag entfernen' : 'News löschen'}
                    className="inline-flex shrink-0 items-center gap-1 rounded-lg border border-red-200 bg-white px-2.5 py-1.5 text-xs font-semibold text-wrong transition-colors hover:bg-red-50 disabled:opacity-50 dark:border-red-500/35 dark:bg-slate-900 dark:hover:bg-red-950/40"
                  >
                    <Trash2 className="h-3.5 w-3.5" />
                    <span className="hidden sm:inline">{isBusy ? '…' : 'Löschen'}</span>
                  </button>
                </li>
              );
            })}
          </ul>
        )}
      </div>
    </div>
  );
};
