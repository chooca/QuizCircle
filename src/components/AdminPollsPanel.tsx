import React, { useState } from 'react';
import { Vote, Plus, Trash2, Lock, Unlock, RefreshCw, X, Pencil, Check } from 'lucide-react';
import { formatGermanDate } from '../lib/scoring';
import type { PollItem } from '../types';

function toLocalDatetimeInput(iso: string | null | undefined): string {
  if (!iso) return '';
  const d = new Date(iso);
  if (Number.isNaN(d.getTime())) return '';
  const pad = (n: number) => String(n).padStart(2, '0');
  return `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}T${pad(d.getHours())}:${pad(d.getMinutes())}`;
}

interface AdminPollsPanelProps {
  polls: PollItem[];
  loading: boolean;
  onRefresh: () => void;
  onCreate: (payload: {
    question: string;
    options: string[];
    allow_multiple: boolean;
    hide_results_until_voted: boolean;
    ends_at?: string | null;
  }) => Promise<void>;
  onUpdate: (
    pollId: string,
    payload: {
      question: string;
      options: string[];
      allow_multiple: boolean;
      hide_results_until_voted: boolean;
      ends_at?: string | null;
    }
  ) => Promise<void>;
  onToggleOpen: (pollId: string, isOpen: boolean) => Promise<void>;
  onDelete: (pollId: string) => Promise<void>;
}

export const AdminPollsPanel: React.FC<AdminPollsPanelProps> = ({
  polls,
  loading,
  onRefresh,
  onCreate,
  onUpdate,
  onToggleOpen,
  onDelete,
}) => {
  const [question, setQuestion] = useState('');
  const [options, setOptions] = useState<string[]>(['', '']);
  const [allowMultiple, setAllowMultiple] = useState(false);
  const [hideUntilVoted, setHideUntilVoted] = useState(false);
  const [endsAtInput, setEndsAtInput] = useState('');
  const [creating, setCreating] = useState(false);
  const [busyId, setBusyId] = useState<string | null>(null);
  const [localError, setLocalError] = useState<string | null>(null);

  // Edit state
  const [editingId, setEditingId] = useState<string | null>(null);
  const [editQuestion, setEditQuestion] = useState('');
  const [editOptions, setEditOptions] = useState<string[]>(['', '']);
  const [editAllowMultiple, setEditAllowMultiple] = useState(false);
  const [editHideUntilVoted, setEditHideUntilVoted] = useState(false);
  const [editEndsAt, setEditEndsAt] = useState('');
  const [editError, setEditError] = useState<string | null>(null);
  const [savingEdit, setSavingEdit] = useState(false);

  const handleAddOption = () => {
    if (options.length >= 6) return;
    setOptions((prev) => [...prev, '']);
  };

  const handleRemoveOption = (idx: number) => {
    if (options.length <= 2) return;
    setOptions((prev) => prev.filter((_, i) => i !== idx));
  };

  const startEditing = (poll: PollItem) => {
    setEditingId(poll.id);
    setEditQuestion(poll.question);
    setEditOptions(poll.options.length >= 2 ? [...poll.options] : ['', '']);
    setEditAllowMultiple(Boolean(poll.allow_multiple));
    setEditHideUntilVoted(Boolean(poll.hide_results_until_voted));
    setEditEndsAt(toLocalDatetimeInput(poll.ends_at));
    setEditError(null);
  };

  const cancelEditing = () => {
    setEditingId(null);
    setEditError(null);
  };

  const handleSaveEdit = async (e: React.FormEvent, poll: PollItem) => {
    e.preventDefault();
    setEditError(null);
    const trimmedQ = editQuestion.trim();
    const cleanedOpts = editOptions.map((o) => o.trim()).filter(Boolean);

    if (trimmedQ.length < 3) {
      setEditError('Bitte gib eine Frage mit mindestens 3 Zeichen ein.');
      return;
    }
    if (cleanedOpts.length < 2) {
      setEditError('Bitte gib mindestens 2 Antwortoptionen an.');
      return;
    }

    let endsAtIso: string | null = null;
    if (editEndsAt.trim()) {
      const parsed = new Date(editEndsAt);
      if (Number.isNaN(parsed.getTime())) {
        setEditError('Bitte gib ein gültiges Enddatum an.');
        return;
      }
      const existingLocal = toLocalDatetimeInput(poll.ends_at);
      if (editEndsAt !== existingLocal && parsed.getTime() <= Date.now()) {
        setEditError('Das Enddatum muss in der Zukunft liegen.');
        return;
      }
      endsAtIso = editEndsAt === existingLocal && poll.ends_at ? poll.ends_at : parsed.toISOString();
    }

    setSavingEdit(true);
    try {
      await onUpdate(poll.id, {
        question: trimmedQ,
        options: cleanedOpts,
        allow_multiple: editAllowMultiple,
        hide_results_until_voted: editHideUntilVoted,
        ends_at: endsAtIso,
      });
      setEditingId(null);
    } catch (err) {
      setEditError(err instanceof Error ? err.message : 'Umfrage konnte nicht gespeichert werden.');
    } finally {
      setSavingEdit(false);
    }
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setLocalError(null);
    const trimmedQ = question.trim();
    const cleanedOpts = options.map((o) => o.trim()).filter(Boolean);

    if (trimmedQ.length < 3) {
      setLocalError('Bitte gib eine Frage mit mindestens 3 Zeichen ein.');
      return;
    }
    if (cleanedOpts.length < 2) {
      setLocalError('Bitte gib mindestens 2 Antwortoptionen an.');
      return;
    }

    let endsAtIso: string | null = null;
    if (endsAtInput.trim()) {
      const parsed = new Date(endsAtInput);
      if (Number.isNaN(parsed.getTime()) || parsed.getTime() <= Date.now()) {
        setLocalError('Das Enddatum muss in der Zukunft liegen.');
        return;
      }
      endsAtIso = parsed.toISOString();
    }

    setCreating(true);
    try {
      await onCreate({
        question: trimmedQ,
        options: cleanedOpts,
        allow_multiple: allowMultiple,
        hide_results_until_voted: hideUntilVoted,
        ends_at: endsAtIso,
      });
      setQuestion('');
      setOptions(['', '']);
      setAllowMultiple(false);
      setHideUntilVoted(false);
      setEndsAtInput('');
    } catch (err) {
      setLocalError(err instanceof Error ? err.message : 'Umfrage konnte nicht erstellt werden.');
    } finally {
      setCreating(false);
    }
  };

  return (
    <div className="space-y-4">
      {/* Create Form */}
      <form onSubmit={(e) => void handleSubmit(e)} className="card space-y-4 p-5">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div className="flex items-center gap-2">
            <Vote className="h-5 w-5 text-brand" />
            <h2 className="text-base font-bold text-ink">Neue Umfrage erstellen</h2>
          </div>
          <button
            type="button"
            onClick={onRefresh}
            disabled={loading}
            className="btn-secondary px-3 py-1.5 text-xs"
          >
            <RefreshCw className={`h-3.5 w-3.5 ${loading ? 'animate-spin' : ''}`} />
            <span>Aktualisieren</span>
          </button>
        </div>

        <div>
          <label htmlFor="poll-question" className="label-text">
            Frage
          </label>
          <input
            id="poll-question"
            type="text"
            required
            minLength={3}
            maxLength={220}
            value={question}
            onChange={(e) => setQuestion(e.target.value)}
            placeholder="z. B. Welches Thema für unseren nächsten Live-Quiz-Abend?"
            className="input-field"
          />
        </div>

        <div className="space-y-2">
          <div className="flex items-center justify-between">
            <span className="label-text mb-0">Antwortoptionen ({options.length}/6)</span>
            {options.length < 6 && (
              <button
                type="button"
                onClick={handleAddOption}
                className="inline-flex items-center gap-1 rounded-lg px-2 py-1 text-xs font-semibold text-brand-dark hover:bg-surface"
              >
                <Plus className="h-3.5 w-3.5" />
                <span>Option hinzufügen</span>
              </button>
            )}
          </div>
          {options.map((val, idx) => (
            <div key={idx} className="flex items-center gap-2">
              <input
                type="text"
                maxLength={80}
                value={val}
                onChange={(e) =>
                  setOptions((prev) => prev.map((o, i) => (i === idx ? e.target.value : o)))
                }
                placeholder={`Option ${idx + 1}`}
                className="input-field py-2 text-sm"
              />
              {options.length > 2 && (
                <button
                  type="button"
                  onClick={() => handleRemoveOption(idx)}
                  className="rounded-lg p-2 text-ink-subtle hover:bg-red-50 hover:text-wrong"
                  aria-label={`Option ${idx + 1} entfernen`}
                >
                  <X className="h-4 w-4" />
                </button>
              )}
            </div>
          ))}
        </div>

        <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
          <div className="rounded-xl border border-borderline bg-canvas/50 p-3">
            <div className="mb-1.5 text-xs font-semibold text-ink">Auswahlmodus</div>
            <div className="flex gap-2">
              <button
                type="button"
                onClick={() => setAllowMultiple(false)}
                className={`flex-1 rounded-lg border px-2.5 py-1.5 text-xs font-semibold transition-colors ${
                  !allowMultiple
                    ? 'border-brand bg-brand-soft text-brand-dark'
                    : 'border-borderline bg-white text-ink-muted hover:bg-surface'
                }`}
              >
                Einfachauswahl
              </button>
              <button
                type="button"
                onClick={() => setAllowMultiple(true)}
                className={`flex-1 rounded-lg border px-2.5 py-1.5 text-xs font-semibold transition-colors ${
                  allowMultiple
                    ? 'border-brand bg-brand-soft text-brand-dark'
                    : 'border-borderline bg-white text-ink-muted hover:bg-surface'
                }`}
              >
                Mehrfachauswahl
              </button>
            </div>
          </div>

          <div className="rounded-xl border border-borderline bg-canvas/50 p-3">
            <label htmlFor="poll-ends-at" className="mb-1.5 block text-xs font-semibold text-ink">
              Enddatum (optional)
            </label>
            <input
              id="poll-ends-at"
              type="datetime-local"
              value={endsAtInput}
              onChange={(e) => setEndsAtInput(e.target.value)}
              className="input-field py-1.5 text-xs"
            />
          </div>
        </div>

        <label className="flex cursor-pointer items-center gap-2.5 text-xs text-ink-muted">
          <input
            type="checkbox"
            checked={hideUntilVoted}
            onChange={(e) => setHideUntilVoted(e.target.checked)}
            className="h-4 w-4 rounded border-slate-300 text-brand focus:ring-brand/30"
          />
          <span>Ergebnis für Spieler erst nach eigener Stimmabgabe anzeigen</span>
        </label>

        {localError && (
          <div className="rounded-xl border border-red-200 bg-wrong-soft px-3.5 py-2.5 text-xs text-wrong">
            {localError}
          </div>
        )}

        <button type="submit" disabled={creating} className="btn-primary w-full sm:w-auto">
          <Plus className="h-4 w-4" />
          <span>{creating ? 'Erstelle…' : 'Umfrage veröffentlichen'}</span>
        </button>
      </form>

      {/* Existing Polls */}
      <div className="space-y-3">
        {polls.length === 0 ? (
          <div className="card p-6 text-center text-xs text-ink-subtle">
            Noch keine Umfragen erstellt.
          </div>
        ) : (
          polls.map((poll) => {
            const totalBase = poll.allow_multiple
              ? Math.max(1, poll.total_voters)
              : Math.max(1, poll.total_votes);
            const maxCount = Math.max(1, ...(poll.counts ?? [0]));
            const busy = busyId === poll.id;
            const isEditing = editingId === poll.id;

            if (isEditing) {
              return (
                <form
                  key={poll.id}
                  onSubmit={(e) => void handleSaveEdit(e, poll)}
                  className="card space-y-3 border-brand/50 p-4"
                >
                  <div className="flex items-center justify-between gap-2">
                    <div className="flex items-center gap-2">
                      <Pencil className="h-4 w-4 text-brand" />
                      <h3 className="text-sm font-bold text-ink">Umfrage bearbeiten</h3>
                    </div>
                    <button
                      type="button"
                      disabled={savingEdit}
                      onClick={cancelEditing}
                      className="rounded-lg p-1 text-ink-subtle hover:bg-surface hover:text-ink"
                      aria-label="Bearbeitung abbrechen"
                    >
                      <X className="h-4 w-4" />
                    </button>
                  </div>

                  <div>
                    <label htmlFor={`edit-poll-q-${poll.id}`} className="label-text">
                      Frage
                    </label>
                    <input
                      id={`edit-poll-q-${poll.id}`}
                      type="text"
                      required
                      minLength={3}
                      maxLength={220}
                      value={editQuestion}
                      onChange={(e) => setEditQuestion(e.target.value)}
                      className="input-field py-2 text-sm"
                    />
                  </div>

                  <div className="space-y-2">
                    <div className="flex items-center justify-between">
                      <span className="label-text mb-0">
                        Antwortoptionen ({editOptions.length}/6)
                      </span>
                      {editOptions.length < 6 && (
                        <button
                          type="button"
                          onClick={() => setEditOptions((prev) => [...prev, ''])}
                          className="inline-flex items-center gap-1 rounded-lg px-2 py-1 text-xs font-semibold text-brand-dark hover:bg-surface"
                        >
                          <Plus className="h-3.5 w-3.5" />
                          <span>Option hinzufügen</span>
                        </button>
                      )}
                    </div>
                    {editOptions.map((val, idx) => (
                      <div key={idx} className="flex items-center gap-2">
                        <input
                          type="text"
                          maxLength={80}
                          value={val}
                          onChange={(e) =>
                            setEditOptions((prev) =>
                              prev.map((o, i) => (i === idx ? e.target.value : o))
                            )
                          }
                          placeholder={`Option ${idx + 1}`}
                          className="input-field py-2 text-sm"
                        />
                        {editOptions.length > 2 && (
                          <button
                            type="button"
                            onClick={() =>
                              setEditOptions((prev) => prev.filter((_, i) => i !== idx))
                            }
                            className="rounded-lg p-2 text-ink-subtle hover:bg-red-50 hover:text-wrong"
                            aria-label={`Option ${idx + 1} entfernen`}
                          >
                            <X className="h-4 w-4" />
                          </button>
                        )}
                      </div>
                    ))}
                    <p className="text-[11px] text-ink-subtle">
                      Bestehende Stimmen für beibehaltene Positionen bleiben erhalten. Werden
                      Optionen am Ende entfernt, werden nur deren Stimmen gelöscht.
                    </p>
                  </div>

                  <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
                    <div className="rounded-xl border border-borderline bg-canvas/50 p-3">
                      <div className="mb-1.5 text-xs font-semibold text-ink">Auswahlmodus</div>
                      <div className="flex gap-2">
                        <button
                          type="button"
                          onClick={() => setEditAllowMultiple(false)}
                          className={`flex-1 rounded-lg border px-2.5 py-1.5 text-xs font-semibold transition-colors ${
                            !editAllowMultiple
                              ? 'border-brand bg-brand-soft text-brand-dark'
                              : 'border-borderline bg-white text-ink-muted hover:bg-surface'
                          }`}
                        >
                          Einfachauswahl
                        </button>
                        <button
                          type="button"
                          onClick={() => setEditAllowMultiple(true)}
                          className={`flex-1 rounded-lg border px-2.5 py-1.5 text-xs font-semibold transition-colors ${
                            editAllowMultiple
                              ? 'border-brand bg-brand-soft text-brand-dark'
                              : 'border-borderline bg-white text-ink-muted hover:bg-surface'
                          }`}
                        >
                          Mehrfachauswahl
                        </button>
                      </div>
                    </div>

                    <div className="rounded-xl border border-borderline bg-canvas/50 p-3">
                      <label
                        htmlFor={`edit-poll-end-${poll.id}`}
                        className="mb-1.5 block text-xs font-semibold text-ink"
                      >
                        Enddatum (optional)
                      </label>
                      <input
                        id={`edit-poll-end-${poll.id}`}
                        type="datetime-local"
                        value={editEndsAt}
                        onChange={(e) => setEditEndsAt(e.target.value)}
                        className="input-field py-1.5 text-xs"
                      />
                    </div>
                  </div>

                  <label className="flex cursor-pointer items-center gap-2.5 text-xs text-ink-muted">
                    <input
                      type="checkbox"
                      checked={editHideUntilVoted}
                      onChange={(e) => setEditHideUntilVoted(e.target.checked)}
                      className="h-4 w-4 rounded border-slate-300 text-brand focus:ring-brand/30"
                    />
                    <span>Ergebnis für Spieler erst nach eigener Stimmabgabe anzeigen</span>
                  </label>

                  {editError && (
                    <div className="rounded-xl border border-red-200 bg-wrong-soft px-3.5 py-2.5 text-xs text-wrong">
                      {editError}
                    </div>
                  )}

                  <div className="flex flex-wrap items-center gap-2">
                    <button
                      type="submit"
                      disabled={savingEdit}
                      className="btn-primary px-4 py-2 text-xs"
                    >
                      <Check className="h-3.5 w-3.5" />
                      <span>{savingEdit ? 'Speichere…' : 'Änderungen speichern'}</span>
                    </button>
                    <button
                      type="button"
                      disabled={savingEdit}
                      onClick={cancelEditing}
                      className="btn-secondary px-4 py-2 text-xs"
                    >
                      Abbrechen
                    </button>
                  </div>
                </form>
              );
            }

            return (
              <div key={poll.id} className="card space-y-3 p-4">
                <div className="flex flex-col gap-2.5 sm:flex-row sm:items-start sm:justify-between">
                  <div className="min-w-0 flex-1">
                    <div className="flex flex-wrap items-center gap-1.5">
                      <h3 className="text-sm font-bold text-ink">{poll.question}</h3>
                      <span
                        className={`rounded-full px-2 py-0.5 text-[10px] font-bold ${
                          poll.is_open
                            ? 'bg-emerald-50 text-emerald-700 border border-emerald-200 dark:border-emerald-500/40 dark:bg-emerald-950/50 dark:text-emerald-300'
                            : 'bg-slate-100 text-ink-muted border border-slate-200 dark:border-slate-700 dark:bg-slate-800'
                        }`}
                      >
                        {poll.is_open ? 'Offen' : 'Geschlossen'}
                      </span>
                      <span className="rounded-full border border-borderline bg-surface px-2 py-0.5 text-[10px] font-semibold text-ink-muted">
                        {poll.allow_multiple ? 'Mehrfachauswahl' : 'Einfachauswahl'}
                      </span>
                    </div>
                    <p className="mt-1 text-[11px] text-ink-subtle">
                      {poll.total_voters} Teilnahmen · {poll.total_votes} Stimmen · Erstellt:{' '}
                      {formatGermanDate(poll.created_at)}
                      {poll.ends_at ? ` · Ende: ${formatGermanDate(poll.ends_at)}` : ''}
                    </p>
                  </div>
                  <div className="flex flex-wrap items-center gap-1.5 sm:shrink-0">
                    <button
                      type="button"
                      disabled={busy}
                      onClick={() => startEditing(poll)}
                      className="btn-secondary px-2.5 py-1.5 text-xs"
                    >
                      <Pencil className="h-3.5 w-3.5" />
                      <span>Bearbeiten</span>
                    </button>
                    <button
                      type="button"
                      disabled={busy}
                      onClick={async () => {
                        setBusyId(poll.id);
                        try {
                          await onToggleOpen(poll.id, !poll.is_open_flag);
                        } finally {
                          setBusyId(null);
                        }
                      }}
                      className="btn-secondary px-2.5 py-1.5 text-xs"
                    >
                      {poll.is_open_flag ? (
                        <>
                          <Lock className="h-3.5 w-3.5" />
                          <span>Schließen</span>
                        </>
                      ) : (
                        <>
                          <Unlock className="h-3.5 w-3.5" />
                          <span>Öffnen</span>
                        </>
                      )}
                    </button>
                    <button
                      type="button"
                      disabled={busy}
                      onClick={async () => {
                        if (!window.confirm(`Umfrage „${poll.question}“ wirklich löschen?`)) return;
                        setBusyId(poll.id);
                        try {
                          await onDelete(poll.id);
                        } finally {
                          setBusyId(null);
                        }
                      }}
                      className="inline-flex items-center gap-1 rounded-xl border border-red-200 bg-white px-2.5 py-1.5 text-xs font-semibold text-wrong hover:bg-red-50"
                      aria-label="Umfrage löschen"
                    >
                      <Trash2 className="h-3.5 w-3.5" />
                    </button>
                  </div>
                </div>

                <div className="space-y-1.5">
                  {poll.options.map((opt, idx) => {
                    const count = poll.counts[idx] ?? 0;
                    const pct = poll.total_voters > 0 ? Math.round((count / totalBase) * 100) : 0;
                    const barPct = poll.total_voters > 0 ? Math.round((count / maxCount) * 100) : 0;
                    return (
                      <div
                        key={idx}
                        className="relative overflow-hidden rounded-lg border border-borderline bg-canvas/60 px-3 py-1.5 text-xs"
                      >
                        <div
                          className="pointer-events-none absolute inset-y-0 left-0 bg-brand/15 dark:bg-brand/25"
                          style={{ width: `${barPct}%` }}
                        />
                        <div className="relative flex items-center justify-between gap-2">
                          <span className="truncate font-medium text-ink">{opt}</span>
                          <span className="shrink-0 whitespace-nowrap font-bold tabular-nums text-ink-muted">
                            {count} ({pct} %)
                          </span>
                        </div>
                      </div>
                    );
                  })}
                </div>
              </div>
            );
          })
        )}
      </div>
    </div>
  );
};
