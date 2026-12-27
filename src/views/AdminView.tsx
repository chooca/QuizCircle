import React, { useCallback, useState } from 'react';
import {
  ShieldCheck,
  Lock,
  Plus,
  Search,
  Trash2,
  Pencil,
  Upload,
  Download,
  Settings,
  Mail,
  Check,
  X,
  LogOut,
} from 'lucide-react';
import { api } from '../lib/api';
import {
  downloadOptInUsersCsv,
  downloadSampleCsv,
  parseQuestionsCsv,
  parseQuestionsJson,
} from '../lib/csv';
import { DIFFICULTY_META, formatGermanDate } from '../lib/scoring';
import type {
  AdminQuestion,
  AdminSettings,
  AnswerOption,
  DifficultyKey,
  ImportQuestionDraft,
  OptInUser,
} from '../types';

type AdminTab = 'questions' | 'import' | 'settings' | 'users';

const EMPTY_FORM = {
  id: '' as string,
  topic_id: '',
  topic_name: '',
  question_text: '',
  option_a: '',
  option_b: '',
  option_c: '',
  option_d: '',
  correct_option: 'A' as AnswerOption,
  difficulty: 'medium' as DifficultyKey,
  explanation: '',
};

export const AdminView: React.FC = () => {
  const [adminPassword, setAdminPassword] = useState('');
  const [passwordInput, setPasswordInput] = useState('');
  const [authenticated, setAuthenticated] = useState(false);

  const [tab, setTab] = useState<AdminTab>('questions');
  const [settings, setSettings] = useState<AdminSettings | null>(null);
  const [questions, setQuestions] = useState<AdminQuestion[]>([]);
  const [users, setUsers] = useState<OptInUser[]>([]);

  const [loading, setLoading] = useState(false);
  const [notice, setNotice] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);

  // Filter & Form
  const [searchQuery, setSearchQuery] = useState('');
  const [filterTopic, setFilterTopic] = useState('');
  const [filterDifficulty, setFilterDifficulty] = useState('');
  const [showForm, setShowForm] = useState(false);
  const [form, setForm] = useState(EMPTY_FORM);

  // Bulk Import
  const [importDrafts, setImportDrafts] = useState<ImportQuestionDraft[]>([]);
  const [importErrors, setImportErrors] = useState<string[]>([]);

  // Settings
  const [newGroupCode, setNewGroupCode] = useState('');

  const refreshAll = useCallback(async (pw: string) => {
    const [s, q, u] = await Promise.all([
      api.adminGetSettings(pw),
      api.adminListQuestions(pw),
      api.adminListOptInUsers(pw),
    ]);
    setSettings(s);
    setNewGroupCode(s.group_access_code);
    setQuestions(q);
    setUsers(u);
  }, []);

  const handleLogin = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setLoading(true);
    try {
      const ok = await api.verifyAdminPassword(passwordInput);
      if (!ok) {
        setError('Das Admin-Passwort ist nicht korrekt.');
        return;
      }
      setAdminPassword(passwordInput);
      await refreshAll(passwordInput);
      setAuthenticated(true);
      setPasswordInput('');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Anmeldung fehlgeschlagen.');
    } finally {
      setLoading(false);
    }
  };

  const handleSaveQuestion = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setNotice(null);
    setLoading(true);
    try {
      await api.adminUpsertQuestion(adminPassword, {
        id: form.id || undefined,
        topic_id: form.topic_name.trim() ? null : form.topic_id || null,
        topic_name: form.topic_name.trim() || undefined,
        question_text: form.question_text,
        option_a: form.option_a,
        option_b: form.option_b,
        option_c: form.option_c,
        option_d: form.option_d,
        correct_option: form.correct_option,
        difficulty: form.difficulty,
        explanation: form.explanation,
      });
      setNotice(form.id ? 'Frage aktualisiert.' : 'Neue Frage angelegt.');
      setForm(EMPTY_FORM);
      setShowForm(false);
      await refreshAll(adminPassword);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Speichern fehlgeschlagen.');
    } finally {
      setLoading(false);
    }
  };

  const handleEdit = (q: AdminQuestion) => {
    setForm({
      id: q.id,
      topic_id: q.topic_id,
      topic_name: '',
      question_text: q.question_text,
      option_a: q.option_a,
      option_b: q.option_b,
      option_c: q.option_c,
      option_d: q.option_d,
      correct_option: q.correct_option,
      difficulty: q.difficulty,
      explanation: q.explanation ?? '',
    });
    setShowForm(true);
    setTab('questions');
  };

  const handleDelete = async (id: string) => {
    if (!window.confirm('Diese Frage wirklich unwiderruflich löschen?')) return;
    setError(null);
    setNotice(null);
    try {
      await api.adminDeleteQuestion(adminPassword, id);
      setNotice('Frage gelöscht.');
      await refreshAll(adminPassword);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Löschen fehlgeschlagen.');
    }
  };

  const handleFileUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (!file) return;
    setError(null);
    setNotice(null);

    const text = await file.text();
    const isJson = file.name.toLowerCase().endsWith('.json');
    const parsed = isJson ? parseQuestionsJson(text) : parseQuestionsCsv(text);
    setImportDrafts(parsed.items);
    setImportErrors(parsed.errors);
    e.target.value = '';
  };

  const handleExecuteImport = async () => {
    if (importDrafts.length === 0) return;
    setLoading(true);
    setError(null);
    setNotice(null);
    try {
      const res = await api.adminBulkImportQuestions(adminPassword, importDrafts);
      setNotice(
        `Import abgeschlossen: ${res.inserted} Fragen gespeichert, ${res.skipped} übersprungen.`
      );
      setImportDrafts([]);
      setImportErrors([]);
      await refreshAll(adminPassword);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Import fehlgeschlagen.');
    } finally {
      setLoading(false);
    }
  };

  const handleUpdateGroupCode = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setNotice(null);
    try {
      await api.adminUpdateGroupCode(adminPassword, newGroupCode);
      setNotice('Gruppen-Zugangscode wurde erfolgreich aktualisiert.');
      await refreshAll(adminPassword);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Änderung fehlgeschlagen.');
    }
  };

  const handleToggleTopic = async (topicId: string, isActive: boolean) => {
    try {
      await api.adminToggleTopic(adminPassword, topicId, !isActive);
      await refreshAll(adminPassword);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Thema konnte nicht umgeschaltet werden.');
    }
  };

  if (!authenticated) {
    return (
      <div className="mx-auto max-w-md pt-6 animate-fade-in">
        <div className="card p-6 sm:p-7">
          <div className="mb-4 flex h-11 w-11 items-center justify-center rounded-xl bg-slate-900 text-white">
            <ShieldCheck className="h-5 w-5" />
          </div>
          <h1 className="text-xl font-extrabold text-ink">Admin-Bereich</h1>
          <p className="mt-1 text-sm text-ink-muted">
            Das Passwort wird serverseitig über PostgreSQL (pgcrypto) geprüft.
          </p>

          {error && (
            <div className="mt-4 rounded-xl border border-red-200 bg-wrong-soft px-3.5 py-2.5 text-xs font-medium text-wrong">
              {error}
            </div>
          )}

          <form onSubmit={(e) => void handleLogin(e)} className="mt-5 space-y-4">
            <div>
              <label htmlFor="admin-password" className="label-text">
                Admin-Passwort
              </label>
              <div className="relative">
                <Lock className="pointer-events-none absolute left-3.5 top-3 h-4 w-4 text-ink-subtle" />
                <input
                  id="admin-password"
                  type="password"
                  required
                  value={passwordInput}
                  onChange={(e) => setPasswordInput(e.target.value)}
                  placeholder="••••••••"
                  className="input-field pl-10"
                  autoFocus
                />
              </div>
            </div>
            <button type="submit" disabled={loading} className="btn-primary w-full">
              {loading ? 'Prüfe…' : 'Anmelden'}
            </button>
          </form>
        </div>
      </div>
    );
  }

  const filteredQuestions = questions.filter((q) => {
    const matchesSearch =
      !searchQuery.trim() ||
      q.question_text.toLowerCase().includes(searchQuery.toLowerCase()) ||
      q.topic_name.toLowerCase().includes(searchQuery.toLowerCase());
    const matchesTopic = !filterTopic || q.topic_id === filterTopic;
    const matchesDiff = !filterDifficulty || q.difficulty === filterDifficulty;
    return matchesSearch && matchesTopic && matchesDiff;
  });

  const optInUsers = users.filter((u) => u.email_opt_in && u.email);

  return (
    <div className="space-y-5 animate-fade-in">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <h1 className="text-xl font-extrabold text-ink">Admin-Verwaltung</h1>
          <p className="text-xs text-ink-muted">
            {settings?.question_count ?? 0} Fragen • {settings?.user_count ?? 0} Spieler •{' '}
            {settings?.opt_in_count ?? 0} E-Mail-Opt-ins
          </p>
        </div>
        <button
          type="button"
          onClick={() => {
            setAuthenticated(false);
            setAdminPassword('');
          }}
          className="btn-secondary px-3 py-2 text-xs"
        >
          <LogOut className="h-3.5 w-3.5" />
          <span>Sperren</span>
        </button>
      </div>

      {/* Tabs */}
      <div className="flex gap-1.5 overflow-x-auto pb-1">
        {[
          { id: 'questions', label: 'Fragen', icon: Plus },
          { id: 'import', label: 'CSV / JSON-Import', icon: Upload },
          { id: 'settings', label: 'Zugangscode & Themen', icon: Settings },
          { id: 'users', label: `E-Mail-Opt-in (${optInUsers.length})`, icon: Mail },
        ].map(({ id, label, icon: Icon }) => (
          <button
            key={id}
            type="button"
            onClick={() => {
              setTab(id as AdminTab);
              setError(null);
              setNotice(null);
            }}
            className={`inline-flex shrink-0 items-center gap-1.5 rounded-xl px-3.5 py-2 text-xs font-semibold transition-colors ${
              tab === id
                ? 'bg-slate-900 text-white'
                : 'border border-slate-200 bg-white text-ink-muted hover:bg-slate-50'
            }`}
          >
            <Icon className="h-3.5 w-3.5" />
            <span>{label}</span>
          </button>
        ))}
      </div>

      {error && (
        <div className="rounded-xl border border-red-200 bg-wrong-soft px-4 py-3 text-sm text-wrong">
          {error}
        </div>
      )}
      {notice && (
        <div className="flex items-center gap-2 rounded-xl border border-emerald-200 bg-correct-soft px-4 py-3 text-sm font-medium text-correct">
          <Check className="h-4 w-4 shrink-0" />
          <span>{notice}</span>
        </div>
      )}

      {/* TAB: QUESTIONS */}
      {tab === 'questions' && (
        <div className="space-y-4">
          <div className="flex flex-wrap items-center gap-2">
            <div className="relative min-w-[200px] flex-1">
              <Search className="pointer-events-none absolute left-3 top-2.5 h-4 w-4 text-ink-subtle" />
              <input
                type="text"
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
                placeholder="Frage oder Thema suchen…"
                className="input-field py-2 pl-9 text-xs"
              />
            </div>
            <select
              value={filterTopic}
              onChange={(e) => setFilterTopic(e.target.value)}
              className="input-field w-auto py-2 text-xs"
            >
              <option value="">Alle Themen</option>
              {settings?.topics.map((t) => (
                <option key={t.id} value={t.id}>
                  {t.name}
                </option>
              ))}
            </select>
            <select
              value={filterDifficulty}
              onChange={(e) => setFilterDifficulty(e.target.value)}
              className="input-field w-auto py-2 text-xs"
            >
              <option value="">Alle Stufen</option>
              <option value="easy">Leicht</option>
              <option value="medium">Mittel</option>
              <option value="hard">Schwer</option>
            </select>
            <button
              type="button"
              onClick={() => {
                setForm({
                  ...EMPTY_FORM,
                  topic_id: settings?.topics[0]?.id ?? '',
                });
                setShowForm(true);
              }}
              className="btn-primary py-2 text-xs"
            >
              <Plus className="h-4 w-4" />
              <span>Neue Frage</span>
            </button>
          </div>

          {showForm && (
            <form onSubmit={(e) => void handleSaveQuestion(e)} className="card space-y-4 p-5">
              <div className="flex items-center justify-between">
                <h2 className="text-base font-bold text-ink">
                  {form.id ? 'Frage bearbeiten' : 'Neue Frage anlegen'}
                </h2>
                <button
                  type="button"
                  onClick={() => setShowForm(false)}
                  className="rounded-lg p-1 text-ink-subtle hover:bg-slate-100"
                >
                  <X className="h-4 w-4" />
                </button>
              </div>

              <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
                <div>
                  <label className="label-text">Bestehendes Thema</label>
                  <select
                    value={form.topic_id}
                    onChange={(e) =>
                      setForm({ ...form, topic_id: e.target.value, topic_name: '' })
                    }
                    className="input-field"
                  >
                    <option value="">– Oder neues Thema rechts eingeben –</option>
                    {settings?.topics.map((t) => (
                      <option key={t.id} value={t.id}>
                        {t.name}
                      </option>
                    ))}
                  </select>
                </div>
                <div>
                  <label className="label-text">Neues Thema erstellen (optional)</label>
                  <input
                    type="text"
                    value={form.topic_name}
                    onChange={(e) => setForm({ ...form, topic_name: e.target.value })}
                    placeholder="z. B. Geschichte"
                    className="input-field"
                  />
                </div>
              </div>

              <div>
                <label className="label-text">Fragetext *</label>
                <textarea
                  required
                  rows={2}
                  value={form.question_text}
                  onChange={(e) => setForm({ ...form, question_text: e.target.value })}
                  className="input-field"
                />
              </div>

              <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
                {(['A', 'B', 'C', 'D'] as const).map((opt) => {
                  const key = `option_${opt.toLowerCase()}` as
                    | 'option_a'
                    | 'option_b'
                    | 'option_c'
                    | 'option_d';
                  return (
                    <div key={opt}>
                      <label className="label-text">Antwort {opt} *</label>
                      <input
                        type="text"
                        required
                        value={form[key]}
                        onChange={(e) => setForm({ ...form, [key]: e.target.value })}
                        className="input-field"
                      />
                    </div>
                  );
                })}
              </div>

              <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
                <div>
                  <label className="label-text">Korrekte Antwort *</label>
                  <select
                    value={form.correct_option}
                    onChange={(e) =>
                      setForm({ ...form, correct_option: e.target.value as AnswerOption })
                    }
                    className="input-field"
                  >
                    <option value="A">A</option>
                    <option value="B">B</option>
                    <option value="C">C</option>
                    <option value="D">D</option>
                  </select>
                </div>
                <div>
                  <label className="label-text">Schwierigkeitsgrad *</label>
                  <select
                    value={form.difficulty}
                    onChange={(e) =>
                      setForm({ ...form, difficulty: e.target.value as DifficultyKey })
                    }
                    className="input-field"
                  >
                    <option value="easy">Leicht (10 Punkte)</option>
                    <option value="medium">Mittel (20 Punkte)</option>
                    <option value="hard">Schwer (30 Punkte)</option>
                  </select>
                </div>
              </div>

              <div>
                <label className="label-text">Erklärung (optional)</label>
                <input
                  type="text"
                  value={form.explanation}
                  onChange={(e) => setForm({ ...form, explanation: e.target.value })}
                  placeholder="Kurze Hintergrundinfo nach der Antwort"
                  className="input-field"
                />
              </div>

              <div className="flex justify-end gap-2">
                <button
                  type="button"
                  onClick={() => setShowForm(false)}
                  className="btn-secondary"
                >
                  Abbrechen
                </button>
                <button type="submit" disabled={loading} className="btn-primary">
                  Speichern
                </button>
              </div>
            </form>
          )}

          <div className="space-y-2">
            {filteredQuestions.map((q) => (
              <div
                key={q.id}
                className="card flex flex-wrap items-start justify-between gap-3 p-4"
              >
                <div className="min-w-0 flex-1">
                  <div className="flex flex-wrap items-center gap-2 text-xs">
                    <span className="font-semibold text-ink-subtle">{q.topic_name}</span>
                    <span
                      className={`rounded-full border px-2 py-0.5 text-[10px] font-semibold ${
                        DIFFICULTY_META[q.difficulty].badgeClass
                      }`}
                    >
                      {DIFFICULTY_META[q.difficulty].label}
                    </span>
                    <span className="rounded bg-slate-100 px-1.5 py-0.5 text-[10px] font-bold text-ink">
                      Lösung: {q.correct_option}
                    </span>
                  </div>
                  <p className="mt-1 text-sm font-semibold text-ink">{q.question_text}</p>
                </div>
                <div className="flex shrink-0 items-center gap-1.5">
                  <button
                    type="button"
                    onClick={() => handleEdit(q)}
                    className="rounded-lg border border-slate-200 p-2 text-ink-muted hover:bg-slate-50 hover:text-ink"
                    aria-label="Bearbeiten"
                  >
                    <Pencil className="h-4 w-4" />
                  </button>
                  <button
                    type="button"
                    onClick={() => void handleDelete(q.id)}
                    className="rounded-lg border border-red-200 p-2 text-wrong hover:bg-red-50"
                    aria-label="Löschen"
                  >
                    <Trash2 className="h-4 w-4" />
                  </button>
                </div>
              </div>
            ))}
          </div>
        </div>
      )}

      {/* TAB: BULK IMPORT */}
      {tab === 'import' && (
        <div className="space-y-4">
          <div className="card space-y-4 p-5">
            <div className="flex flex-wrap items-center justify-between gap-3">
              <div>
                <h2 className="text-base font-bold text-ink">
                  Massen-Import (CSV & JSON)
                </h2>
                <p className="text-xs text-ink-muted">
                  Unterstützt Semikolon (<code>;</code> für deutsches Excel), Komma (
                  <code>,</code>) und UTF-8-Umlaute.
                </p>
              </div>
              <button
                type="button"
                onClick={downloadSampleCsv}
                className="btn-secondary px-3 py-2 text-xs"
              >
                <Download className="h-4 w-4" />
                <span>Muster-CSV</span>
              </button>
            </div>

            <label className="flex cursor-pointer flex-col items-center justify-center rounded-2xl border-2 border-dashed border-slate-300 bg-slate-50 px-6 py-8 text-center transition-colors hover:border-brand hover:bg-brand-soft/15">
              <Upload className="mb-2 h-7 w-7 text-ink-subtle" />
              <span className="text-sm font-semibold text-ink">
                CSV- oder JSON-Datei auswählen
              </span>
              <span className="mt-0.5 text-xs text-ink-subtle">
                Mit Vorschau-Tabelle vor dem endgültigen Speichern
              </span>
              <input
                type="file"
                accept=".csv,.json,text/csv,application/json"
                onChange={(e) => void handleFileUpload(e)}
                className="hidden"
              />
            </label>

            {importErrors.length > 0 && (
              <div className="rounded-xl border border-amber-200 bg-amberwarm-soft p-3 text-xs text-amberwarm">
                <div className="font-bold">Hinweise / übersprungene Zeilen:</div>
                <ul className="mt-1 list-disc space-y-0.5 pl-4">
                  {importErrors.slice(0, 8).map((err, i) => (
                    <li key={i}>{err}</li>
                  ))}
                </ul>
              </div>
            )}

            {importDrafts.length > 0 && (
              <div className="space-y-3">
                <div className="flex flex-wrap items-center justify-between gap-2">
                  <h3 className="text-sm font-bold text-ink">
                    Vorschau ({importDrafts.length} gültige Fragen)
                  </h3>
                  <button
                    type="button"
                    disabled={loading}
                    onClick={() => void handleExecuteImport()}
                    className="btn-primary py-2 text-xs"
                  >
                    <Check className="h-4 w-4" />
                    <span>{loading ? 'Importiere…' : `Alle ${importDrafts.length} speichern`}</span>
                  </button>
                </div>

                <div className="max-h-72 overflow-auto rounded-xl border border-slate-200">
                  <table className="w-full min-w-[520px] text-left text-xs">
                    <thead className="bg-slate-50 font-semibold text-ink-subtle">
                      <tr>
                        <th className="px-3 py-2">Thema</th>
                        <th className="px-3 py-2">Frage</th>
                        <th className="px-3 py-2">Richtig</th>
                        <th className="px-3 py-2">Stufe</th>
                      </tr>
                    </thead>
                    <tbody className="divide-y divide-slate-100">
                      {importDrafts.map((item, i) => (
                        <tr key={i}>
                          <td className="px-3 py-2 font-medium text-ink-muted">
                            {item.topic_name}
                          </td>
                          <td className="px-3 py-2 text-ink">{item.question_text}</td>
                          <td className="px-3 py-2 font-bold">{item.correct_option}</td>
                          <td className="px-3 py-2">
                            {DIFFICULTY_META[item.difficulty].label}
                          </td>
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              </div>
            )}
          </div>
        </div>
      )}

      {/* TAB: SETTINGS */}
      {tab === 'settings' && settings && (
        <div className="space-y-4">
          <form onSubmit={(e) => void handleUpdateGroupCode(e)} className="card space-y-3 p-5">
            <h2 className="text-base font-bold text-ink">Gruppen-Zugangscode</h2>
            <p className="text-xs text-ink-muted">
              Neue Spieler benötigen diesen Code beim ersten Aufruf der App.
            </p>
            <div className="flex flex-col gap-2 sm:flex-row">
              <input
                type="text"
                required
                minLength={4}
                value={newGroupCode}
                onChange={(e) => setNewGroupCode(e.target.value.toUpperCase())}
                className="input-field font-mono uppercase tracking-wider sm:max-w-xs"
              />
              <button type="submit" className="btn-primary">
                Code speichern
              </button>
            </div>
          </form>

          <div className="card p-5">
            <h2 className="mb-3 text-base font-bold text-ink">Kategorien verwalten</h2>
            <div className="divide-y divide-slate-100">
              {settings.topics.map((t) => (
                <div key={t.id} className="flex items-center justify-between gap-3 py-3">
                  <div>
                    <div className="text-sm font-semibold text-ink">{t.name}</div>
                    <div className="text-xs text-ink-subtle">{t.question_count} Fragen</div>
                  </div>
                  <button
                    type="button"
                    onClick={() => void handleToggleTopic(t.id, t.is_active)}
                    className={`rounded-full px-3 py-1 text-xs font-semibold transition-colors ${
                      t.is_active
                        ? 'bg-correct-soft text-correct hover:bg-emerald-200/70'
                        : 'bg-slate-200 text-ink-subtle hover:bg-slate-300'
                    }`}
                  >
                    {t.is_active ? 'Aktiv' : 'Deaktiviert'}
                  </button>
                </div>
              ))}
            </div>
          </div>
        </div>
      )}

      {/* TAB: OPT-IN USERS */}
      {tab === 'users' && (
        <div className="card space-y-4 p-5">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <div>
              <h2 className="text-base font-bold text-ink">Spieler mit E-Mail-Opt-in</h2>
              <p className="text-xs text-ink-muted">
                {optInUsers.length} von {users.length} Spielern haben Updates per E-Mail erlaubt.
              </p>
            </div>
            <button
              type="button"
              disabled={optInUsers.length === 0}
              onClick={() => downloadOptInUsersCsv(users)}
              className="btn-primary py-2 text-xs"
            >
              <Download className="h-4 w-4" />
              <span>Opt-in CSV exportieren</span>
            </button>
          </div>

          <div className="overflow-x-auto rounded-xl border border-slate-200">
            <table className="w-full min-w-[440px] text-left text-xs">
              <thead className="bg-slate-50 font-semibold uppercase tracking-wide text-ink-subtle">
                <tr>
                  <th className="px-4 py-2.5">Spielername</th>
                  <th className="px-4 py-2.5">E-Mail</th>
                  <th className="px-4 py-2.5">Opt-in</th>
                  <th className="px-4 py-2.5">Registriert</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-100">
                {users.map((u) => (
                  <tr key={u.id}>
                    <td className="px-4 py-2.5 font-semibold text-ink">{u.name}</td>
                    <td className="px-4 py-2.5 text-ink-muted">{u.email ?? '–'}</td>
                    <td className="px-4 py-2.5">
                      {u.email_opt_in && u.email ? (
                        <span className="rounded-full bg-correct-soft px-2 py-0.5 font-semibold text-correct">
                          Ja
                        </span>
                      ) : (
                        <span className="text-ink-subtle">Nein</span>
                      )}
                    </td>
                    <td className="px-4 py-2.5 text-ink-subtle">
                      {formatGermanDate(u.created_at)}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      )}
    </div>
  );
};
