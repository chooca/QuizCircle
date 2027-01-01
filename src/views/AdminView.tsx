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
  Users,
  KeyRound,
  Copy,
  Send,
  AlertTriangle,
  Calendar,
  History,
  MessageSquarePlus,
  CheckCircle2,
  Circle,
  Bot,
  BarChart3,
  Activity,
  Vote,
  Newspaper,
} from 'lucide-react';
import { api } from '../lib/api';
import { AdminStatsPanel } from '../components/AdminStatsPanel';
import { AdminPollsPanel } from '../components/AdminPollsPanel';
import { AdminNewsPanel } from '../components/AdminNewsPanel';
import {
  downloadOptInUsersCsv,
  downloadQuestionsCsvBackup,
  downloadQuestionsJsonBackup,
  downloadSampleCsv,
  parseQuestionsCsv,
  parseQuestionsJson,
} from '../lib/csv';
import { DIFFICULTY_META, formatGermanDate, formatGermanNumber } from '../lib/scoring';
import type {
  ActivityFeedKind,
  AdminQuestion,
  AdminSettings,
  AdminStats,
  AdminUser,
  AnswerOption,
  AppNewsItem,
  DifficultyKey,
  FeedbackCategory,
  FeedbackItem,
  FeedbackPriority,
  FeedbackStatus,
  ImportQuestionDraft,
  PollItem,
  SeasonInfo,
} from '../types';

type AdminTab = 'questions' | 'import' | 'settings' | 'users' | 'feedback' | 'news' | 'polls' | 'stats';

const ALL_ACTIVITY_FEED_KINDS: {
  key: ActivityFeedKind;
  label: string;
  description: string;
}[] = [
  {
    key: 'duel_completed',
    label: 'PvP-Duelle (neutral)',
    description: 'Abgeschlossene Duelle zwischen echten Spielern ohne Punktestand (ohne Bot).',
  },
  {
    key: 'daily_completed',
    label: 'Tageschallenge-Highlights',
    description: 'Nur Ergebnisse ab 4/5, 5/5 oder neue Serien (0/5–3/5 bleiben privat).',
  },
  {
    key: 'joker_won',
    label: 'Tagessieger & Zeitjoker',
    description: 'Vergabe neuer Zeitjoker an die Tagessieger.',
  },
  {
    key: 'period_winner',
    label: 'Wochen-, Monats- & Jahressieger',
    description: 'Sieger der abgeschlossenen Woche, des Monats und des Jahres (vorbereitet für Perioden-Joker).',
  },
  {
    key: 'duel_reaction',
    label: 'Duell-Reaktionen',
    description: 'Kurz-Reaktionen wie „Knapp!“ oder „Stark!“ zwischen echten Spielern.',
  },
  {
    key: 'milestone',
    label: 'Meilensteine & Serien',
    description: 'Serien ab 5 bzw. 10 richtigen Antworten in Folge und geheime Erfolge.',
  },
];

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
  const [stats, setStats] = useState<AdminStats | null>(null);
  const [statsLoading, setStatsLoading] = useState(false);
  const [questions, setQuestions] = useState<AdminQuestion[]>([]);
  const [questionsLoaded, setQuestionsLoaded] = useState(false);
  const [questionsLoading, setQuestionsLoading] = useState(false);
  const [visibleQuestionsCount, setVisibleQuestionsCount] = useState(50);
  const [users, setUsers] = useState<AdminUser[]>([]);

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
  const [currentPwInput, setCurrentPwInput] = useState('');
  const [newPwInput, setNewPwInput] = useState('');
  const [confirmPwInput, setConfirmPwInput] = useState('');
  const [seasonInfo, setSeasonInfo] = useState<SeasonInfo | null>(null);
  const [seasonNameInput, setSeasonNameInput] = useState('');
  const [resetDeleteActiveDuels, setResetDeleteActiveDuels] = useState(false);
  const [resetQuestionHistory, setResetQuestionHistory] = useState(false);
  const [resetConfirmText, setResetConfirmText] = useState('');
  const [resetPasswordInput, setResetPasswordInput] = useState('');

  // Player Access Management
  const [userSearch, setUserSearch] = useState('');
  const [copiedCodeId, setCopiedCodeId] = useState<string | null>(null);
  const [editingUser, setEditingUser] = useState<AdminUser | null>(null);
  const [editUserForm, setEditUserForm] = useState({ name: '', email: '', email_opt_in: false });
  const [deletingUser, setDeletingUser] = useState<AdminUser | null>(null);
  const [emailTarget, setEmailTarget] = useState<AdminUser | null>(null);
  const [emailSubject, setEmailSubject] = useState('');
  const [emailBody, setEmailBody] = useState('');
  const [emailCopied, setEmailCopied] = useState(false);
  const [bulkEmailOpen, setBulkEmailOpen] = useState(false);
  const [bulkEmailScope, setBulkEmailScope] = useState<'opt_in' | 'all'>('opt_in');
  const [bulkEmailSubject, setBulkEmailSubject] = useState('');
  const [bulkEmailBody, setBulkEmailBody] = useState('');
  const [bulkEmailCopied, setBulkEmailCopied] = useState(false);
  const [bulkAddressesCopied, setBulkAddressesCopied] = useState(false);
  const [recentResetUser, setRecentResetUser] = useState<AdminUser | null>(null);

  // Feedback / Wishes
  const [feedbackItems, setFeedbackItems] = useState<FeedbackItem[]>([]);
  const [feedbackStatusFilter, setFeedbackStatusFilter] = useState<'all' | FeedbackStatus>('open');
  const [feedbackPriorityFilter, setFeedbackPriorityFilter] = useState<'all' | FeedbackPriority>('all');
  const [feedbackNoteDrafts, setFeedbackNoteDrafts] = useState<Record<string, string>>({});

  // Activity feed config
  const [feedKinds, setFeedKinds] = useState<ActivityFeedKind[]>(
    ALL_ACTIVITY_FEED_KINDS.map((k) => k.key)
  );
  const [feedConfigBusy, setFeedConfigBusy] = useState(false);

  // Polls / Voting
  const [polls, setPolls] = useState<PollItem[]>([]);
  const [pollsLoaded, setPollsLoaded] = useState(false);
  const [pollsLoading, setPollsLoading] = useState(false);

  const loadPolls = useCallback(async (pw: string) => {
    setPollsLoading(true);
    setError(null);
    try {
      const list = await api.adminListPolls(pw);
      setPolls(list);
      setPollsLoaded(true);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Umfragen konnten nicht geladen werden.');
    } finally {
      setPollsLoading(false);
    }
  }, []);

  const handleCreatePoll = async (payload: {
    question: string;
    options: string[];
    allow_multiple: boolean;
    hide_results_until_voted: boolean;
    ends_at?: string | null;
  }) => {
    setError(null);
    setNotice(null);
    const created = await api.adminCreatePoll(adminPassword, payload);
    setPolls((prev) => [created, ...prev]);
    setPollsLoaded(true);
    setNotice('Neue Umfrage veröffentlicht.');
  };

  const handleUpdatePoll = async (
    pollId: string,
    payload: {
      question: string;
      options: string[];
      allow_multiple: boolean;
      hide_results_until_voted: boolean;
      ends_at?: string | null;
    }
  ) => {
    setError(null);
    setNotice(null);
    const updated = await api.adminUpdatePoll(adminPassword, pollId, payload);
    setPolls((prev) => prev.map((p) => (p.id === pollId ? updated : p)));
    setNotice('Umfrage wurde aktualisiert.');
  };

  const handleTogglePollOpen = async (pollId: string, isOpen: boolean) => {
    setError(null);
    setNotice(null);
    try {
      await api.adminSetPollOpen(adminPassword, pollId, isOpen);
      await loadPolls(adminPassword);
      setNotice(isOpen ? 'Umfrage wieder geöffnet.' : 'Umfrage geschlossen.');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Umfrage-Status konnte nicht geändert werden.');
    }
  };

  const handleDeletePoll = async (pollId: string) => {
    setError(null);
    setNotice(null);
    try {
      await api.adminDeletePoll(adminPassword, pollId);
      setPolls((prev) => prev.filter((p) => p.id !== pollId));
      setNotice('Umfrage gelöscht.');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Umfrage konnte nicht gelöscht werden.');
    }
  };

  // QuizCircle News
  const [newsItems, setNewsItems] = useState<AppNewsItem[]>([]);
  const [newsLoaded, setNewsLoaded] = useState(false);
  const [newsLoading, setNewsLoading] = useState(false);

  const loadNews = useCallback(async (pw: string) => {
    setNewsLoading(true);
    setError(null);
    try {
      const list = await api.adminListAppNews(pw);
      setNewsItems(list);
      setNewsLoaded(true);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'QuizCircle News konnten nicht geladen werden.');
    } finally {
      setNewsLoading(false);
    }
  }, []);

  const handleCreateNews = async (payload: {
    title: string;
    body: string | null;
    source: 'manual' | 'quizcircle' | 'feature';
  }) => {
    setError(null);
    setNotice(null);
    const created = await api.adminCreateAppNews(
      adminPassword,
      payload.title,
      payload.body,
      payload.source
    );
    setNewsItems((prev) => [created, ...prev]);
    setNewsLoaded(true);
    setNotice('QuizCircle News veröffentlicht.');
  };

  const handleUpdateNews = async (
    itemKey: string,
    payload: {
      title: string;
      body: string | null;
      source?: 'manual' | 'quizcircle' | 'feature' | null;
    }
  ) => {
    setError(null);
    setNotice(null);
    const updated = await api.adminUpdateAppNews(
      adminPassword,
      itemKey,
      payload.title,
      payload.body,
      payload.source ?? null
    );
    setNewsItems((prev) =>
      prev.map((item) =>
        item.item_key === itemKey
          ? {
              ...item,
              title: updated.title,
              body: updated.body,
              source: updated.source,
              is_auto: updated.is_auto,
            }
          : item
      )
    );
    setNotice('News-Eintrag aktualisiert.');
  };

  const handleDeleteNews = async (itemKey: string) => {
    setError(null);
    setNotice(null);
    await api.adminDeleteAppNews(adminPassword, itemKey);
    setNewsItems((prev) => prev.filter((item) => item.item_key !== itemKey));
    setNotice('News-Eintrag entfernt.');
  };

  const loadQuestions = useCallback(async (pw: string): Promise<AdminQuestion[]> => {
    setQuestionsLoading(true);
    try {
      const q = await api.adminListQuestions(pw);
      setQuestions(q);
      setQuestionsLoaded(true);
      setVisibleQuestionsCount(50);
      return q;
    } finally {
      setQuestionsLoading(false);
    }
  }, []);

  const refreshAll = useCallback(async (pw: string) => {
    const [s, u, season, fb, enabledKinds] = await Promise.all([
      api.adminGetSettings(pw),
      api.adminListUsers(pw),
      api.getSeasonInfo().catch(() => null),
      api.adminListFeedback(pw).catch(() => [] as FeedbackItem[]),
      api.adminGetActivityFeedConfig(pw).catch(() => null),
    ]);
    setSettings(s);
    setNewGroupCode('');
    setUsers(u);
    if (season) setSeasonInfo(season);
    if (enabledKinds !== null) setFeedKinds(enabledKinds);
    setFeedbackItems(fb);
    setFeedbackNoteDrafts((prev) => {
      const next = { ...prev };
      fb.forEach((item) => {
        if (next[item.id] === undefined) next[item.id] = item.admin_note ?? '';
      });
      return next;
    });
  }, []);

  const handleToggleFeedKind = async (kind: ActivityFeedKind) => {
    const isEnabled = feedKinds.includes(kind);
    const nextKinds = isEnabled
      ? feedKinds.filter((k) => k !== kind)
      : [...feedKinds, kind];
    setFeedConfigBusy(true);
    setError(null);
    setNotice(null);
    try {
      const saved = await api.adminSetActivityFeedConfig(adminPassword, nextKinds);
      setFeedKinds(saved);
      setNotice('Aktivitätsfeed-Einstellungen gespeichert.');
    } catch (err) {
      setError(
        err instanceof Error
          ? err.message
          : 'Aktivitätsfeed-Einstellungen konnten nicht gespeichert werden.'
      );
    } finally {
      setFeedConfigBusy(false);
    }
  };

  const handleLogin = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setLoading(true);
    try {
      const sessionToken = await api.adminLogin(passwordInput);
      setAdminPassword(sessionToken);
      await refreshAll(sessionToken);
      setAuthenticated(true);
      setPasswordInput('');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Anmeldung fehlgeschlagen.');
    } finally {
      setLoading(false);
    }
  };

  const loadStats = useCallback(async (pw: string) => {
    setStatsLoading(true);
    setError(null);
    try {
      const data = await api.adminGetStats(pw);
      setStats(data);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Statistiken konnten nicht geladen werden.');
    } finally {
      setStatsLoading(false);
    }
  }, []);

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
      if (questionsLoaded) {
        await loadQuestions(adminPassword);
      }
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
      setQuestions((prev) => prev.filter((q) => q.id !== id));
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
      if (questionsLoaded) {
        await loadQuestions(adminPassword);
      }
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

  const [botBusy, setBotBusy] = useState(false);

  const handleToggleBot = async () => {
    if (!settings) return;
    const nextEnabled = !(settings.bot_enabled ?? true);
    setBotBusy(true);
    setError(null);
    setNotice(null);
    try {
      const updated = await api.adminSetBotEnabled(adminPassword, nextEnabled);
      setSettings((prev) => (prev ? { ...prev, bot_enabled: updated } : prev));
      setNotice(
        updated
          ? 'Qu·Ci (Bot) ist jetzt aktiv.'
          : 'Qu·Ci (Bot) wurde pausiert: keine neuen automatischen Duelle oder Herzen. Laufende und manuell gestartete Duelle laufen regulär weiter.'
      );
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Bot-Status konnte nicht geändert werden.');
    } finally {
      setBotBusy(false);
    }
  };

  const handleUpdateAdminPassword = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setNotice(null);

    if (newPwInput.trim().length < 8) {
      setError('Das neue Admin-Passwort muss mindestens 8 Zeichen lang sein.');
      return;
    }
    if (newPwInput !== confirmPwInput) {
      setError('Die beiden neuen Passwörter stimmen nicht überein.');
      return;
    }

    setLoading(true);
    try {
      const freshToken = await api.adminLogin(currentPwInput);
      await api.adminUpdatePassword(freshToken, newPwInput);
      setAdminPassword(freshToken);
      setCurrentPwInput('');
      setNewPwInput('');
      setConfirmPwInput('');
      setNotice('Dein Admin-Passwort wurde erfolgreich geändert.');
    } catch (err) {
      setError(
        err instanceof Error ? err.message : 'Admin-Passwort konnte nicht geändert werden.'
      );
    } finally {
      setLoading(false);
    }
  };

  const handleStartNewSeason = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setNotice(null);
    const label = seasonNameInput.trim() || `Saison ab ${new Date().toLocaleDateString('de-DE')}`;
    const ok = window.confirm(
      `Möchtest du wirklich „${label}“ jetzt starten?\n\n` +
        `Alle Ranglisten (Tag, Woche, Monat, Jahr, Gesamt) zählen ab diesem Moment wieder bei 0.\n` +
        `Es gehen KEINE Daten verloren – alte Punkte bleiben in der „Ewigen Bestenliste“ erhalten.`
    );
    if (!ok) return;

    setLoading(true);
    try {
      const updated = await api.adminStartNewSeason(adminPassword, seasonNameInput.trim() || undefined);
      setSeasonInfo(updated);
      setSeasonNameInput('');
      setNotice(
        `Neue Saison „${updated.season_name}“ gestartet! Alte Punkte bleiben in der Ewigen Bestenliste erhalten.`
      );
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Neue Saison konnte nicht gestartet werden.');
    } finally {
      setLoading(false);
    }
  };

  const handleResetSeasonFilter = async () => {
    setError(null);
    setNotice(null);
    const ok = window.confirm(
      'Saison-Filter aufheben?\n\nDie normale Rangliste zählt dann wieder alle Punkte seit Beginn der App.'
    );
    if (!ok) return;

    setLoading(true);
    try {
      await api.adminResetSeasonFilter(adminPassword);
      setSeasonInfo({ season_started_at: null, season_name: null });
      setNotice('Saison-Filter aufgehoben – es zählen wieder alle Punkte seit Start.');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Saison-Filter konnte nicht aufgehoben werden.');
    } finally {
      setLoading(false);
    }
  };

  const handleHardReset = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setNotice(null);

    if (resetConfirmText.trim().toUpperCase() !== 'RESET') {
      setError('Bitte tippe zur Bestätigung exakt RESET ein.');
      return;
    }

    if (!resetPasswordInput) {
      setError('Bitte gib dein Admin-Passwort zur Bestätigung ein.');
      return;
    }

    setLoading(true);
    try {
      const freshToken = await api.adminLogin(resetPasswordInput);
      const result = await api.adminHardReset(
        freshToken,
        resetDeleteActiveDuels,
        resetQuestionHistory
      );
      setAdminPassword(freshToken);
      setResetConfirmText('');
      setResetPasswordInput('');
      setResetDeleteActiveDuels(false);
      setResetQuestionHistory(false);
      setSeasonInfo({ season_started_at: null, season_name: null });
      await refreshAll(freshToken);
      const parts = [
        `${result.deleted_scores} Punkte-Einträge`,
        `${result.deleted_duels} Duelle`,
      ];
      if (resetQuestionHistory) {
        parts.push(`${result.deleted_history} Verlaufs-Einträge`);
      }
      setNotice(`Harter Punkte-Reset abgeschlossen – gelöscht: ${parts.join(', ')}.`);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Punkte-Reset konnte nicht ausgeführt werden.');
    } finally {
      setLoading(false);
    }
  };

  const handleUpdateFeedback = async (
    id: string,
    payload: { priority?: FeedbackPriority; status?: FeedbackStatus; admin_note?: string }
  ) => {
    setError(null);
    try {
      const updated = await api.adminUpdateFeedback(adminPassword, id, payload);
      setFeedbackItems((prev) => {
        const next = prev.map((it) => (it.id === id ? updated : it));
        const prioOrder: Record<FeedbackPriority, number> = { high: 0, medium: 1, low: 2 };
        return [...next].sort((a, b) => {
          if (a.status !== b.status) return a.status === 'open' ? -1 : 1;
          if (a.priority !== b.priority) return prioOrder[a.priority] - prioOrder[b.priority];
          return new Date(b.created_at).getTime() - new Date(a.created_at).getTime();
        });
      });
      if (payload.admin_note !== undefined) {
        setNotice('Antwort / Notiz gespeichert.');
      }
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Einreichung konnte nicht aktualisiert werden.');
    }
  };

  const handleDeleteFeedback = async (item: FeedbackItem) => {
    const ok = window.confirm(
      `Einreichung von „${item.player_name}“ wirklich dauerhaft löschen?`
    );
    if (!ok) return;
    setError(null);
    try {
      await api.adminDeleteFeedback(adminPassword, item.id);
      setFeedbackItems((prev) => prev.filter((it) => it.id !== item.id));
      setNotice('Einreichung wurde gelöscht.');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Einreichung konnte nicht gelöscht werden.');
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

  const getAppUrl = () => {
    const { origin, pathname } = window.location;
    return `${origin}${pathname}`;
  };

  const openEmailComposer = (
    user: AdminUser,
    template: 'recovery' | 'reminder' | 'empty' = 'recovery'
  ) => {
    setEmailTarget(user);
    setEmailCopied(false);
    const appUrl = getAppUrl();

    if (template === 'recovery') {
      setEmailSubject('Dein QuizCircle-Zugang / Wiederherstellungscode');
      setEmailBody(
        user.recovery_code
          ? `Hallo ${user.name},\n\nhier ist dein persönlicher Wiederherstellungscode für unser Gruppen-Quiz:\n\n` +
              `Wiederherstellungscode: ${user.recovery_code}\n\n` +
              `Du kannst deinen Spielstand damit jederzeit auf jedem Gerät wiederherstellen:\n${appUrl}\n\n` +
              `Viele Grüße`
          : `Hallo ${user.name},\n\naus Sicherheitsgründen wird dein bisheriger Wiederherstellungscode nur noch verschlüsselt (gehasht) gespeichert.\n\n` +
              `Falls du ihn nicht mehr hast, erzeuge ich dir gerne einen neuen Code.\n${appUrl}\n\n` +
              `Viele Grüße`
      );
    } else if (template === 'reminder') {
      setEmailSubject('Neue Fragen & Duelle in QuizCircle');
      setEmailBody(
        `Hallo ${user.name},\n\nes gibt neue Fragen in unserem Gruppen-Quiz!\n\n` +
          `Schau mal vorbei: ${appUrl}\n\n` +
          `Viele Grüße`
      );
    } else {
      setEmailSubject('');
      setEmailBody(`Hallo ${user.name},\n\n`);
    }
  };

  const openBulkEmailComposer = (
    template: 'reminder' | 'info' | 'empty' = 'reminder'
  ) => {
    setBulkEmailOpen(true);
    setBulkEmailCopied(false);
    setBulkAddressesCopied(false);
    const appUrl = getAppUrl();

    if (template === 'reminder') {
      setBulkEmailSubject('Neue Fragen & Duelle in QuizCircle');
      setBulkEmailBody(
        `Hallo zusammen,\n\nes gibt neue Fragen und Features in unserem Gruppen-Quiz!\n\n` +
          `Schaut mal vorbei: ${appUrl}\n\n` +
          `Viele Grüße`
      );
    } else if (template === 'info') {
      setBulkEmailSubject('Wichtige Info zu QuizCircle');
      setBulkEmailBody(
        `Hallo zusammen,\n\nkurze Information zu unserem Gruppen-Quiz:\n\n\n\n` +
          `${appUrl}\n\nViele Grüße`
      );
    } else {
      setBulkEmailSubject('');
      setBulkEmailBody('Hallo zusammen,\n\n');
    }
  };

  const handleCopyBulkAddresses = async (emails: string[]) => {
    if (emails.length === 0) return;
    try {
      await navigator.clipboard.writeText(emails.join(', '));
      setBulkAddressesCopied(true);
      setTimeout(() => setBulkAddressesCopied(false), 1800);
    } catch {
      // Ignore clipboard failure
    }
  };

  const handleCopyBulkText = async () => {
    try {
      const full = bulkEmailSubject
        ? `Betreff: ${bulkEmailSubject}\n\n${bulkEmailBody}`
        : bulkEmailBody;
      await navigator.clipboard.writeText(full);
      setBulkEmailCopied(true);
      setTimeout(() => setBulkEmailCopied(false), 1800);
    } catch {
      // Ignore clipboard failure
    }
  };

  const handleCopyRecoveryCode = async (user: AdminUser) => {
    if (!user.recovery_code) return;
    try {
      await navigator.clipboard.writeText(user.recovery_code);
      setCopiedCodeId(user.id);
      setTimeout(() => setCopiedCodeId(null), 1800);
    } catch {
      // Ignore clipboard failure
    }
  };

  const handleRegenerateCode = async (user: AdminUser) => {
    if (
      !window.confirm(
        `Neuen Wiederherstellungscode für „${user.name}“ generieren? Der bisherige Code wird dadurch ungültig.`
      )
    ) {
      return;
    }
    setLoading(true);
    setError(null);
    setNotice(null);
    try {
      const updated = await api.adminRegenerateRecoveryCode(adminPassword, user.id);
      const merged: AdminUser = {
        ...user,
        recovery_code: updated.recovery_code,
      };
      setRecentResetUser(merged);
      setNotice(
        `Neuer Wiederherstellungscode für ${user.name} erstellt: ${updated.recovery_code}`
      );
      await refreshAll(adminPassword);
    } catch (err) {
      setError(
        err instanceof Error
          ? err.message
          : 'Wiederherstellungscode konnte nicht neu erzeugt werden.'
      );
    } finally {
      setLoading(false);
    }
  };

  const openEditUser = (user: AdminUser) => {
    setEditingUser(user);
    setEditUserForm({
      name: user.name,
      email: user.email ?? '',
      email_opt_in: Boolean(user.email_opt_in && user.email),
    });
  };

  const handleSaveUserAccess = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!editingUser) return;
    setLoading(true);
    setError(null);
    setNotice(null);
    try {
      await api.adminUpdateUserAccess(adminPassword, editingUser.id, {
        name: editUserForm.name,
        email: editUserForm.email,
        email_opt_in: editUserForm.email_opt_in && Boolean(editUserForm.email.trim()),
      });
      setNotice(`Spielerzugang für „${editUserForm.name.trim()}“ gespeichert.`);
      setEditingUser(null);
      await refreshAll(adminPassword);
    } catch (err) {
      setError(
        err instanceof Error ? err.message : 'Spielerzugang konnte nicht gespeichert werden.'
      );
    } finally {
      setLoading(false);
    }
  };

  const handleConfirmDeleteUser = async () => {
    if (!deletingUser) return;
    setLoading(true);
    setError(null);
    setNotice(null);
    try {
      await api.adminDeleteUser(adminPassword, deletingUser.id);
      setNotice(`Spieler „${deletingUser.name}“ wurde dauerhaft gelöscht.`);
      setDeletingUser(null);
      await refreshAll(adminPassword);
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Spieler konnte nicht gelöscht werden.');
    } finally {
      setLoading(false);
    }
  };

  const handleCopyEmailText = async () => {
    const content = `Betreff: ${emailSubject}\n\n${emailBody}`;
    try {
      await navigator.clipboard.writeText(content);
      setEmailCopied(true);
      setTimeout(() => setEmailCopied(false), 1800);
    } catch {
      // Ignore clipboard failure
    }
  };

  if (!authenticated) {
    return (
      <div className="mx-auto max-w-md pt-6 animate-fade-in">
        <div className="card p-6 sm:p-7">
          <div className="mb-4 flex h-11 w-11 items-center justify-center rounded-xl bg-brand text-white">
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

  const optInUsers = users.filter((u) => u.email_opt_in && Boolean(u.email && u.email.trim()));
  const usersWithEmail = users.filter((u) => Boolean(u.email && u.email.trim()));
  const bulkRecipientEmails = Array.from(
    new Set(
      (bulkEmailScope === 'opt_in' ? optInUsers : usersWithEmail)
        .map((u) => (u.email ?? '').trim())
        .filter(Boolean)
    )
  );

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
            void api.adminLogout(adminPassword).catch(() => {});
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
          { id: 'users', label: `Spieler & Zugänge (${users.length})`, icon: Users },
          {
            id: 'feedback',
            label: `Wünsche (${feedbackItems.filter((f) => f.status === 'open').length})`,
            icon: MessageSquarePlus,
          },
          { id: 'news', label: 'News', icon: Newspaper },
          { id: 'polls', label: 'Umfragen', icon: Vote },
          { id: 'stats', label: 'Statistik', icon: BarChart3 },
        ].map(({ id, label, icon: Icon }) => (
          <button
            key={id}
            type="button"
            onClick={() => {
              const nextTab = id as AdminTab;
              setTab(nextTab);
              setError(null);
              setNotice(null);
              if (nextTab === 'news' && !newsLoaded && adminPassword) {
                void loadNews(adminPassword);
              }
              if (nextTab === 'polls' && !pollsLoaded && adminPassword) {
                void loadPolls(adminPassword);
              }
              if (nextTab === 'stats' && !stats && adminPassword) {
                void loadStats(adminPassword);
              }
            }}
            className={`inline-flex shrink-0 items-center gap-1.5 rounded-xl px-3.5 py-2 text-xs font-semibold transition-colors ${
              tab === id
                ? 'bg-brand text-white shadow-sm'
                : 'border border-borderline bg-white text-ink-muted hover:bg-surface'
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
                onChange={(e) => {
                  setSearchQuery(e.target.value);
                  setVisibleQuestionsCount(50);
                }}
                placeholder="Frage oder Thema suchen…"
                className="input-field py-2 pl-9 text-xs"
              />
            </div>
            <select
              value={filterTopic}
              onChange={(e) => {
                setFilterTopic(e.target.value);
                setVisibleQuestionsCount(50);
              }}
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
              onChange={(e) => {
                setFilterDifficulty(e.target.value);
                setVisibleQuestionsCount(50);
              }}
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

          {!questionsLoaded ? (
            <div className="card space-y-3 p-6 text-center">
              <p className="text-sm font-semibold text-ink">
                {formatGermanNumber(settings?.question_count ?? 0)} Fragen in{' '}
                {settings?.topics.length ?? 0} Themen vorhanden
              </p>
              <p className="mx-auto max-w-md text-xs text-ink-muted">
                Für schnelleres Laden im Adminbereich werden die Fragen erst auf Klick geladen. Du
                kannst oben trotzdem direkt eine <strong>neue Frage</strong> anlegen oder zu den
                anderen Tabs wechseln.
              </p>
              <div>
                <button
                  type="button"
                  disabled={questionsLoading}
                  onClick={() => void loadQuestions(adminPassword)}
                  className="btn-primary py-2.5 text-xs"
                >
                  <Search className="h-4 w-4" />
                  <span>
                    {questionsLoading ? 'Lade Fragen…' : 'Alle Fragen laden'}
                  </span>
                </button>
              </div>
            </div>
          ) : (
            <div className="space-y-2">
              <div className="flex flex-wrap items-center justify-between gap-2 px-1 text-xs text-ink-muted">
                <span>
                  Zeige{' '}
                  <strong className="tabular-nums text-ink">
                    {Math.min(visibleQuestionsCount, filteredQuestions.length)}
                  </strong>{' '}
                  von{' '}
                  <strong className="tabular-nums text-ink">
                    {formatGermanNumber(filteredQuestions.length)}
                  </strong>{' '}
                  {filteredQuestions.length === 1 ? 'Frage' : 'Fragen'}
                </span>
                <button
                  type="button"
                  disabled={questionsLoading}
                  onClick={() => void loadQuestions(adminPassword)}
                  className="font-semibold text-brand hover:underline"
                >
                  {questionsLoading ? 'Aktualisiere…' : 'Fragenliste aktualisieren'}
                </button>
              </div>

              {filteredQuestions.slice(0, visibleQuestionsCount).map((q) => (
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

              {filteredQuestions.length > visibleQuestionsCount && (
                <div className="pt-2 text-center">
                  <button
                    type="button"
                    onClick={() => setVisibleQuestionsCount((prev) => prev + 50)}
                    className="btn-secondary py-2 text-xs"
                  >
                    Weitere {Math.min(50, filteredQuestions.length - visibleQuestionsCount)} anzeigen
                  </button>
                </div>
              )}
            </div>
          )}
        </div>
      )}

      {/* TAB: IMPORT / EXPORT */}
      {tab === 'import' && (
        <div className="space-y-4">
          <div className="card space-y-3 p-5">
            <div className="flex flex-wrap items-center justify-between gap-3">
              <div>
                <h2 className="text-base font-bold text-ink">
                  Fragen sichern (Backup-Export)
                </h2>
                <p className="text-xs text-ink-muted">
                  Exportiert alle{' '}
                  <strong>{formatGermanNumber(settings?.question_count ?? questions.length)} Fragen</strong>{' '}
                  inkl. Thema, Antworten, Lösung, Schwierigkeitsgrad und Erklärung. Beide Formate
                  lassen sich hier jederzeit wieder importieren.
                </p>
              </div>
            </div>
            <div className="flex flex-wrap gap-2">
              <button
                type="button"
                disabled={questionsLoading || (settings?.question_count ?? questions.length) === 0}
                onClick={async () => {
                  const data = questionsLoaded ? questions : await loadQuestions(adminPassword);
                  downloadQuestionsCsvBackup(data);
                }}
                className="btn-primary py-2 text-xs"
              >
                <Download className="h-4 w-4" />
                <span>{questionsLoading ? 'Lade Backup…' : 'Als CSV sichern (Excel)'}</span>
              </button>
              <button
                type="button"
                disabled={questionsLoading || (settings?.question_count ?? questions.length) === 0}
                onClick={async () => {
                  const data = questionsLoaded ? questions : await loadQuestions(adminPassword);
                  downloadQuestionsJsonBackup(data);
                }}
                className="btn-secondary py-2 text-xs"
              >
                <Download className="h-4 w-4" />
                <span>{questionsLoading ? 'Lade Backup…' : 'Als JSON sichern'}</span>
              </button>
            </div>
          </div>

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
          <div className="card space-y-3 p-5">
            <div className="flex flex-wrap items-center justify-between gap-3">
              <div className="flex items-center gap-2">
                <Bot className="h-5 w-5 text-indigo-500" />
                <h2 className="text-base font-bold text-ink">Qu·Ci (QuizCircle-Bot)</h2>
                <span
                  className={`rounded-full px-2 py-0.5 text-[11px] font-bold ${
                    (settings.bot_enabled ?? true)
                      ? 'bg-emerald-50 text-emerald-700 border border-emerald-200 dark:border-emerald-500/40 dark:bg-emerald-950/50 dark:text-emerald-300'
                      : 'bg-slate-100 text-ink-muted border border-slate-200 dark:border-slate-700 dark:bg-slate-800'
                  }`}
                >
                  {(settings.bot_enabled ?? true) ? 'Aktiv' : 'Pausiert'}
                </span>
              </div>
              <button
                type="button"
                disabled={botBusy}
                onClick={() => void handleToggleBot()}
                className={(settings.bot_enabled ?? true) ? 'btn-secondary text-xs' : 'btn-primary text-xs'}
              >
                {botBusy
                  ? 'Speichere…'
                  : (settings.bot_enabled ?? true)
                  ? 'Qu·Ci pausieren'
                  : 'Qu·Ci aktivieren'}
              </button>
            </div>
            <p className="text-xs leading-relaxed text-ink-muted">
              Wenn pausiert, stoppt Qu·Ci nur ihre <strong>automatischen Aktivitäten</strong>{' '}
              (keine neuen automatischen Duelle oder Herzen). Bereits laufende Duelle können regulär
              beendet werden, und Spieler können Qu·Ci weiterhin manuell herausfordern. Die
              72-Stunden-Aufräumregel läuft im Hintergrund weiter.
            </p>
          </div>

          <div className="card space-y-3 p-5">
            <div className="flex flex-wrap items-center justify-between gap-2">
              <div className="flex items-center gap-2">
                <Activity className="h-5 w-5 text-brand" />
                <h2 className="text-base font-bold text-ink">
                  Highlights in der Runde
                </h2>
              </div>
              <span className="rounded-full border border-borderline bg-surface px-2.5 py-0.5 text-[11px] font-semibold text-ink-muted">
                {feedKinds.filter((k) => ALL_ACTIVITY_FEED_KINDS.some((o) => o.key === k)).length} / {ALL_ACTIVITY_FEED_KINDS.length} aktiv
              </span>
            </div>
            <p className="text-xs leading-relaxed text-ink-muted">
              Lege fest, welche Highlight-Arten auf der Startseite angezeigt werden. Spieler
              können ihre eigenen Highlights zusätzlich im Profil unter „Highlights teilen“ steuern.
              Neue Themen &amp; Themenaufstockungen erscheinen jetzt im Bereich{' '}
              <strong>QuizCircle News</strong> (Tab <em>News</em>).
            </p>
            <div className="space-y-2">
              {ALL_ACTIVITY_FEED_KINDS.map((opt) => {
                const enabled = feedKinds.includes(opt.key);
                return (
                  <div
                    key={opt.key}
                    className="flex items-center justify-between gap-3 rounded-xl border border-borderline bg-canvas/50 px-3.5 py-2.5"
                  >
                    <div className="min-w-0">
                      <div className="text-sm font-semibold text-ink">{opt.label}</div>
                      <div className="text-[11px] text-ink-muted">{opt.description}</div>
                    </div>
                    <button
                      type="button"
                      role="switch"
                      aria-checked={enabled}
                      aria-label={`${opt.label} unter Highlights in der Runde anzeigen`}
                      disabled={feedConfigBusy}
                      onClick={() => void handleToggleFeedKind(opt.key)}
                      className={`relative inline-flex h-6 w-11 shrink-0 cursor-pointer items-center rounded-full border-2 border-transparent transition-colors focus:outline-none focus:ring-2 focus:ring-brand/30 disabled:opacity-50 ${
                        enabled ? 'bg-brand' : 'bg-slate-300 dark:bg-slate-600'
                      }`}
                    >
                      <span
                        className={`pointer-events-none inline-block h-5 w-5 transform rounded-full bg-white shadow transition-transform ${
                          enabled ? 'translate-x-5' : 'translate-x-0'
                        }`}
                      />
                    </button>
                  </div>
                );
              })}
            </div>
          </div>

          <form onSubmit={(e) => void handleUpdateGroupCode(e)} className="card space-y-3 p-5">
            <h2 className="text-base font-bold text-ink">Gruppen-Zugangscode</h2>
            <p className="text-xs text-ink-muted">
              Neue Spieler benötigen diesen Code beim ersten Aufruf der App. Aus Sicherheitsgründen wird er nur verschlüsselt (bcrypt-Hash) gespeichert und nicht im Klartext angezeigt.
            </p>
            <div className="flex flex-col gap-2 sm:flex-row">
              <input
                type="text"
                required
                minLength={4}
                placeholder="Neuen Zugangscode eingeben …"
                value={newGroupCode}
                onChange={(e) => setNewGroupCode(e.target.value.toUpperCase())}
                className="input-field font-mono uppercase tracking-wider sm:max-w-xs"
              />
              <button type="submit" className="btn-primary">
                Code speichern
              </button>
            </div>
          </form>

          <form
            onSubmit={(e) => void handleUpdateAdminPassword(e)}
            className="card space-y-4 p-5"
          >
            <div>
              <h2 className="text-base font-bold text-ink">Admin-Passwort ändern</h2>
              <p className="text-xs text-ink-muted">
                Das neue Passwort wird verschlüsselt (bcrypt via pgcrypto) in der Datenbank
                gespeichert.
              </p>
            </div>

            <div className="grid grid-cols-1 gap-3 sm:grid-cols-3">
              <div>
                <label htmlFor="admin-pw-current" className="label-text">
                  Aktuelles Passwort
                </label>
                <input
                  id="admin-pw-current"
                  type="password"
                  required
                  value={currentPwInput}
                  onChange={(e) => setCurrentPwInput(e.target.value)}
                  placeholder="••••••••"
                  autoComplete="current-password"
                  className="input-field"
                />
              </div>
              <div>
                <label htmlFor="admin-pw-new" className="label-text">
                  Neues Passwort (mind. 8 Zeichen)
                </label>
                <input
                  id="admin-pw-new"
                  type="password"
                  required
                  minLength={8}
                  value={newPwInput}
                  onChange={(e) => setNewPwInput(e.target.value)}
                  placeholder="••••••••"
                  autoComplete="new-password"
                  className="input-field"
                />
              </div>
              <div>
                <label htmlFor="admin-pw-confirm" className="label-text">
                  Neues Passwort bestätigen
                </label>
                <input
                  id="admin-pw-confirm"
                  type="password"
                  required
                  minLength={8}
                  value={confirmPwInput}
                  onChange={(e) => setConfirmPwInput(e.target.value)}
                  placeholder="••••••••"
                  autoComplete="new-password"
                  className="input-field"
                />
              </div>
            </div>

            <div>
              <button type="submit" disabled={loading} className="btn-primary">
                <Lock className="h-4 w-4" />
                <span>{loading ? 'Speichere…' : 'Passwort ändern'}</span>
              </button>
            </div>
          </form>

          <form
            onSubmit={(e) => void handleStartNewSeason(e)}
            className="card space-y-4 p-5"
          >
            <div className="flex flex-wrap items-start justify-between gap-2">
              <div>
                <h2 className="flex items-center gap-2 text-base font-bold text-ink">
                  <Calendar className="h-4 w-4 text-brand" />
                  <span>Neue Saison starten (Soft-Reset)</span>
                </h2>
                <p className="mt-1 text-xs text-ink-muted">
                  Ideal, wenn viele neue Spieler dazukommen: Alle Ranglisten starten wieder fair bei
                  0 Punkten. Es werden <strong>keine Daten gelöscht</strong> – bisherige Punkte und
                  abgeschlossene Duelle bleiben erhalten und sind über die{' '}
                  <strong>„Ewige Bestenliste“</strong> abrufbar.
                </p>
              </div>
              {seasonInfo?.season_started_at && (
                <span className="inline-flex items-center gap-1 rounded-full bg-brand-soft px-2.5 py-1 text-[11px] font-semibold text-brand-dark">
                  Aktiv: {seasonInfo.season_name || 'Aktuelle Saison'}
                </span>
              )}
            </div>

            {seasonInfo?.season_started_at && (
              <div className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-slate-200 bg-slate-50 px-3.5 py-2.5 text-xs text-ink-muted">
                <span>
                  Laufende Saison gestartet am{' '}
                  <strong className="text-ink">
                    {formatGermanDate(seasonInfo.season_started_at)}
                  </strong>
                  .
                </span>
                <button
                  type="button"
                  disabled={loading}
                  onClick={() => void handleResetSeasonFilter()}
                  className="inline-flex items-center gap-1 rounded-lg border border-slate-300 bg-white px-2.5 py-1 text-[11px] font-semibold text-ink transition-colors hover:bg-slate-100"
                >
                  <History className="h-3.5 w-3.5" />
                  <span>Saison-Filter aufheben</span>
                </button>
              </div>
            )}

            <div className="flex flex-col gap-2 sm:flex-row">
              <input
                type="text"
                maxLength={50}
                value={seasonNameInput}
                onChange={(e) => setSeasonNameInput(e.target.value)}
                placeholder="Saison-Name (optional, z. B. Saison 2027)"
                className="input-field sm:max-w-xs"
              />
              <button type="submit" disabled={loading} className="btn-primary">
                <Calendar className="h-4 w-4" />
                <span>Neue Saison starten</span>
              </button>
            </div>
          </form>

          <form
            onSubmit={(e) => void handleHardReset(e)}
            className="card space-y-4 border-red-200 bg-red-50/30 p-5 dark:border-red-500/40 dark:bg-red-950/30"
          >
            <div>
              <h2 className="flex items-center gap-2 text-base font-bold text-wrong">
                <AlertTriangle className="h-4 w-4 shrink-0" />
                <span>Harter „Punkte-Reset“ (unwiderruflich)</span>
              </h2>
              <p className="mt-1 text-xs text-ink-muted">
                Löscht <strong>alle Punkte</strong> (<code>score_events</code>) sowie{' '}
                <strong>alle abgeschlossenen und aufgegebenen Duelle</strong> endgültig. Der
                Saison-Filter wird dabei ebenfalls entfernt. Spielerprofile und Fragen bleiben
                erhalten.
              </p>
            </div>

            <div className="space-y-2.5 rounded-xl border border-red-100 bg-white/80 p-3.5 text-xs dark:border-red-500/30 dark:bg-slate-900/70">
              <label className="flex cursor-pointer items-start gap-2.5">
                <input
                  type="checkbox"
                  checked={resetDeleteActiveDuels}
                  onChange={(e) => setResetDeleteActiveDuels(e.target.checked)}
                  className="mt-0.5 h-4 w-4 rounded border-slate-300 accent-wrong focus:ring-wrong dark:border-slate-500"
                />
                <span>
                  <strong className="text-ink">Auch laufende Duelle löschen?</strong>
                  <span className="block text-ink-subtle">
                    Standard: nein (offene Herausforderungen & aktive Duelle bleiben bestehen).
                  </span>
                </span>
              </label>

              <label className="flex cursor-pointer items-start gap-2.5">
                <input
                  type="checkbox"
                  checked={resetQuestionHistory}
                  onChange={(e) => setResetQuestionHistory(e.target.checked)}
                  className="mt-0.5 h-4 w-4 rounded border-slate-300 accent-wrong focus:ring-wrong dark:border-slate-500"
                />
                <span>
                  <strong className="text-ink">Auch Fragen-Verlauf zurücksetzen?</strong>
                  <span className="block text-ink-subtle">
                    Anti-Wiederholung – Standard: nein, damit Bestandsspieler nicht sofort
                    dieselben Fragen bekommen.
                  </span>
                </span>
              </label>
            </div>

            <div className="grid grid-cols-1 gap-3 sm:grid-cols-2">
              <div>
                <label htmlFor="hard-reset-pw" className="label-text">
                  Admin-Passwort zur Bestätigung
                </label>
                <input
                  id="hard-reset-pw"
                  type="password"
                  required
                  autoComplete="current-password"
                  value={resetPasswordInput}
                  onChange={(e) => setResetPasswordInput(e.target.value)}
                  placeholder="••••••••"
                  className="input-field"
                />
              </div>
              <div>
                <label htmlFor="hard-reset-confirm" className="label-text">
                  Zur Bestätigung exakt <span className="font-mono font-bold text-wrong">RESET</span> eintippen
                </label>
                <input
                  id="hard-reset-confirm"
                  type="text"
                  required
                  value={resetConfirmText}
                  onChange={(e) => setResetConfirmText(e.target.value)}
                  placeholder="RESET"
                  className="input-field font-mono uppercase tracking-wider"
                />
              </div>
            </div>

            <div>
              <button
                type="submit"
                disabled={
                  loading ||
                  resetConfirmText.trim().toUpperCase() !== 'RESET' ||
                  !resetPasswordInput
                }
                className="inline-flex items-center justify-center gap-2 rounded-xl bg-wrong px-4 py-2.5 text-sm font-semibold text-white transition-colors hover:bg-red-700 disabled:cursor-not-allowed disabled:opacity-50"
              >
                <Trash2 className="h-4 w-4" />
                <span>{loading ? 'Setze zurück…' : 'Unwiderruflich zurücksetzen'}</span>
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

      {/* TAB: SPIELER & ZUGÄNGE */}
      {tab === 'users' && (
        <div className="space-y-4">
          <div className="card space-y-4 p-5">
            <div className="flex flex-wrap items-center justify-between gap-3">
              <div>
                <h2 className="text-base font-bold text-ink">Spieler & Zugänge verwalten</h2>
                <p className="text-xs text-ink-muted">
                  {users.length} registrierte Spieler • {usersWithEmail.length} mit E-Mail •{' '}
                  {optInUsers.length} mit Opt-in
                </p>
              </div>
              <div className="flex flex-wrap items-center gap-2">
                <button
                  type="button"
                  disabled={usersWithEmail.length === 0}
                  onClick={() => openBulkEmailComposer('reminder')}
                  className="btn-primary py-2 text-xs"
                >
                  <Mail className="h-4 w-4" />
                  <span>E-Mail an alle</span>
                </button>
                <button
                  type="button"
                  disabled={optInUsers.length === 0}
                  onClick={() => downloadOptInUsersCsv(users)}
                  className="btn-secondary py-2 text-xs"
                >
                  <Download className="h-4 w-4" />
                  <span>Opt-in CSV exportieren</span>
                </button>
              </div>
            </div>

            <div className="relative">
              <Search className="pointer-events-none absolute left-3 top-2.5 h-4 w-4 text-ink-subtle" />
              <input
                type="text"
                value={userSearch}
                onChange={(e) => setUserSearch(e.target.value)}
                placeholder="Spielername oder E-Mail suchen…"
                className="input-field py-2 pl-9 text-xs"
              />
            </div>

            {recentResetUser && (
              <div className="flex flex-wrap items-center justify-between gap-3 rounded-xl border border-brand/30 bg-brand-soft/40 p-3.5 text-xs">
                <div>
                  <div className="font-bold text-brand-dark">
                    Neuer Wiederherstellungscode für {recentResetUser.name}:{' '}
                    <code className="rounded bg-white px-2 py-0.5 font-mono text-sm tracking-wider text-ink">
                      {recentResetUser.recovery_code}
                    </code>
                  </div>
                  <p className="mt-0.5 text-ink-muted">
                    Der vorherige Code ist ab sofort ungültig.
                  </p>
                </div>
                <div className="flex items-center gap-2">
                  {recentResetUser.email && (
                    <button
                      type="button"
                      onClick={() => {
                        openEmailComposer(recentResetUser, 'recovery');
                        setRecentResetUser(null);
                      }}
                      className="btn-primary px-3 py-1.5 text-xs"
                    >
                      <Mail className="h-3.5 w-3.5" />
                      <span>Per E-Mail senden</span>
                    </button>
                  )}
                  <button
                    type="button"
                    onClick={() => setRecentResetUser(null)}
                    className="rounded-lg p-1 text-ink-subtle hover:bg-white/60"
                    aria-label="Hinweis schließen"
                  >
                    <X className="h-4 w-4" />
                  </button>
                </div>
              </div>
            )}

            <div className="space-y-2.5">
              {users
                .filter((u) => {
                  const q = userSearch.trim().toLowerCase();
                  if (!q) return true;
                  return (
                    u.name.toLowerCase().includes(q) ||
                    (u.email ?? '').toLowerCase().includes(q)
                  );
                })
                .map((u) => (
                  <div
                    key={u.id}
                    className="rounded-2xl border border-slate-200 bg-white p-4 transition-colors hover:border-slate-300"
                  >
                    <div className="flex flex-col gap-3 sm:flex-row sm:items-start sm:justify-between">
                      <div className="min-w-0 flex-1 space-y-2">
                        <div className="flex flex-wrap items-center gap-2">
                          <span className="text-sm font-bold text-ink">{u.name}</span>
                          <span className="rounded-full bg-slate-100 px-2 py-0.5 text-[11px] font-semibold text-ink-muted tabular-nums">
                            {formatGermanNumber(u.total_points)} P.
                          </span>
                          <span className="text-[11px] text-ink-subtle tabular-nums">
                            {formatGermanNumber(u.answered_count)} Fragen
                          </span>
                        </div>

                        <div className="flex flex-col gap-1 text-xs text-ink-muted sm:flex-row sm:flex-wrap sm:items-center sm:gap-x-3 sm:gap-y-1">
                          <span className="inline-flex items-center gap-1.5">
                            <Mail className="h-3.5 w-3.5 shrink-0 text-ink-subtle" />
                            {u.email ? (
                              <span className="truncate">
                                {u.email}
                                {u.email_opt_in && (
                                  <span className="ml-1.5 rounded-full bg-correct-soft px-1.5 py-0.5 text-[10px] font-semibold text-correct">
                                    Opt-in
                                  </span>
                                )}
                              </span>
                            ) : (
                              <span className="text-ink-subtle">Keine E-Mail hinterlegt</span>
                            )}
                          </span>
                          <span className="hidden text-slate-300 sm:inline">•</span>
                          <span className="text-[11px] text-ink-subtle">
                            Seit {formatGermanDate(u.created_at)}
                          </span>
                          {u.last_active_at && (
                            <>
                              <span className="hidden text-slate-300 sm:inline">•</span>
                              <span className="text-[11px] text-ink-muted">
                                Zuletzt aktiv: {formatGermanDate(u.last_active_at)}
                              </span>
                            </>
                          )}
                          {u.invited_by_name && (
                            <>
                              <span className="hidden text-slate-300 sm:inline">•</span>
                              <span className="text-[11px] font-medium text-brand-dark">
                                Eingeladen von: {u.invited_by_name}
                              </span>
                            </>
                          )}
                          {(u.invited_count ?? 0) > 0 && (
                            <span className="w-fit rounded-full bg-brand-soft px-2 py-0.5 text-[10px] font-semibold text-brand-dark">
                              Hat {u.invited_count} eingeladen
                            </span>
                          )}
                        </div>

                        <div className="flex flex-wrap items-center gap-2 pt-0.5">
                          <span className="inline-flex shrink-0 items-center gap-1.5 whitespace-nowrap rounded-lg border border-slate-200 bg-slate-50 px-2.5 py-1 text-xs">
                            <KeyRound className="h-3.5 w-3.5 shrink-0 text-ink-subtle" />
                            <code className="font-mono font-bold tracking-wider text-ink">
                              {u.recovery_code || '••••-•••• (gehasht)'}
                            </code>
                          </span>
                          {u.recovery_code && (
                            <button
                              type="button"
                              onClick={() => void handleCopyRecoveryCode(u)}
                              className="inline-flex shrink-0 items-center gap-1 rounded-lg px-2 py-1 text-[11px] font-medium text-ink-muted hover:bg-slate-100 hover:text-ink"
                            >
                              {copiedCodeId === u.id ? (
                                <>
                                  <Check className="h-3.5 w-3.5 text-correct" />
                                  <span className="text-correct">Kopiert</span>
                                </>
                              ) : (
                                <>
                                  <Copy className="h-3.5 w-3.5" />
                                  <span>Kopieren</span>
                                </>
                              )}
                            </button>
                          )}
                        </div>
                      </div>

                      {/* Actions */}
                      <div className="flex shrink-0 flex-wrap items-center gap-1.5 border-t border-slate-100 pt-2.5 sm:border-t-0 sm:pt-0">
                        <button
                          type="button"
                          disabled={loading}
                          onClick={() => void handleRegenerateCode(u)}
                          className="btn-secondary px-2.5 py-2 text-xs"
                          title="Neuen Wiederherstellungscode generieren"
                        >
                          <KeyRound className="h-3.5 w-3.5" />
                          <span>Neuer Code</span>
                        </button>

                        {u.email && (
                          <button
                            type="button"
                            onClick={() => openEmailComposer(u, 'recovery')}
                            className="btn-secondary px-2.5 py-2 text-xs"
                            title="Individuelle E-Mail senden"
                          >
                            <Mail className="h-3.5 w-3.5" />
                            <span>E-Mail</span>
                          </button>
                        )}

                        <button
                          type="button"
                          onClick={() => openEditUser(u)}
                          className="rounded-lg border border-slate-200 p-2 text-ink-muted hover:bg-slate-50 hover:text-ink"
                          aria-label="Spieler bearbeiten"
                          title="Zugangsdaten bearbeiten"
                        >
                          <Pencil className="h-4 w-4" />
                        </button>

                        <button
                          type="button"
                          onClick={() => setDeletingUser(u)}
                          className="rounded-lg border border-red-200 p-2 text-wrong hover:bg-red-50"
                          aria-label="Spieler löschen"
                          title="Spieler löschen"
                        >
                          <Trash2 className="h-4 w-4" />
                        </button>
                      </div>
                    </div>
                  </div>
                ))}

              {users.length === 0 && (
                <p className="py-6 text-center text-sm text-ink-muted">
                  Noch keine Spieler registriert.
                </p>
              )}
            </div>
          </div>
        </div>
      )}

      {/* TAB: FEEDBACK / WÜNSCHE */}
      {tab === 'feedback' && (() => {
        const CATEGORY_LABELS: Record<FeedbackCategory, string> = {
          wish: 'Wunsch',
          improvement: 'Verbesserung',
          bug: 'Fehler',
          question: 'Fragen-Idee',
        };
        const PRIORITY_STYLES: Record<FeedbackPriority, string> = {
          high: 'bg-wrong-soft text-wrong border-red-200',
          medium: 'bg-accent-soft text-amber-800 border-amber-200',
          low: 'bg-slate-100 text-ink-muted border-borderline',
        };
        const openCount = feedbackItems.filter((f) => f.status === 'open').length;
        const doneCount = feedbackItems.filter((f) => f.status === 'done').length;
        const filtered = feedbackItems.filter((item) => {
          if (feedbackStatusFilter !== 'all' && item.status !== feedbackStatusFilter) return false;
          if (feedbackPriorityFilter !== 'all' && item.priority !== feedbackPriorityFilter) return false;
          return true;
        });

        return (
          <div className="space-y-4">
            <div className="card space-y-3 p-4 sm:p-5">
              <div className="flex flex-wrap items-center justify-between gap-2">
                <div>
                  <h2 className="text-base font-bold text-ink">
                    Wünsche &amp; Verbesserungen
                  </h2>
                  <p className="text-xs text-ink-muted">
                    {openCount} offen • {doneCount} erledigt • {feedbackItems.length} gesamt
                  </p>
                </div>
                <div className="flex flex-wrap gap-2">
                  <select
                    value={feedbackStatusFilter}
                    onChange={(e) => setFeedbackStatusFilter(e.target.value as 'all' | FeedbackStatus)}
                    className="input-field w-auto py-1.5 text-xs"
                  >
                    <option value="open">Nur offene</option>
                    <option value="done">Nur erledigte</option>
                    <option value="all">Alle Status</option>
                  </select>
                  <select
                    value={feedbackPriorityFilter}
                    onChange={(e) => setFeedbackPriorityFilter(e.target.value as 'all' | FeedbackPriority)}
                    className="input-field w-auto py-1.5 text-xs"
                  >
                    <option value="all">Alle Prioritäten</option>
                    <option value="high">Priorität: Hoch</option>
                    <option value="medium">Priorität: Mittel</option>
                    <option value="low">Priorität: Niedrig</option>
                  </select>
                </div>
              </div>
            </div>

            {filtered.length === 0 ? (
              <div className="card p-8 text-center text-sm text-ink-muted">
                Keine passenden Einreichungen gefunden.
              </div>
            ) : (
              <div className="space-y-3">
                {filtered.map((item) => {
                  const isDone = item.status === 'done';
                  const draftNote = feedbackNoteDrafts[item.id] ?? '';
                  const noteChanged = draftNote.trim() !== (item.admin_note ?? '').trim();

                  return (
                    <div
                      key={item.id}
                      className={`card space-y-3 p-4 ${
                        isDone ? 'opacity-80 bg-surface/50' : 'bg-white'
                      }`}
                    >
                      <div className="flex flex-wrap items-start justify-between gap-2">
                        <div className="flex items-start gap-2.5 min-w-0 flex-1">
                          <button
                            type="button"
                            onClick={() =>
                              void handleUpdateFeedback(item.id, {
                                status: isDone ? 'open' : 'done',
                              })
                            }
                            className={`mt-0.5 shrink-0 transition-colors ${
                              isDone ? 'text-correct hover:text-ink-muted' : 'text-ink-subtle hover:text-brand'
                            }`}
                            title={isDone ? 'Wieder öffnen' : 'Als erledigt abhaken'}
                            aria-label={isDone ? 'Wieder öffnen' : 'Als erledigt abhaken'}
                          >
                            {isDone ? (
                              <CheckCircle2 className="h-5 w-5" />
                            ) : (
                              <Circle className="h-5 w-5" />
                            )}
                          </button>
                          <div className="min-w-0 flex-1">
                            <div className="flex flex-wrap items-center gap-1.5">
                              <span className="text-sm font-bold text-ink">
                                {item.player_name}
                              </span>
                              <span className="rounded-md border border-borderline bg-canvas px-2 py-0.5 text-[10px] font-semibold text-ink-muted">
                                {CATEGORY_LABELS[item.category]}
                              </span>
                              <span className="text-[11px] text-ink-subtle">
                                • {formatGermanDate(item.created_at)}
                              </span>
                            </div>
                            <p
                              className={`mt-1.5 whitespace-pre-wrap text-sm ${
                                isDone ? 'line-through text-ink-muted' : 'text-ink'
                              }`}
                            >
                              {item.message}
                            </p>
                          </div>
                        </div>

                        <div className="flex shrink-0 items-center gap-2">
                          <select
                            aria-label="Priorität"
                            value={item.priority}
                            onChange={(e) =>
                              void handleUpdateFeedback(item.id, {
                                priority: e.target.value as FeedbackPriority,
                              })
                            }
                            className={`rounded-lg border px-2 py-1 text-xs font-semibold ${PRIORITY_STYLES[item.priority]}`}
                          >
                            <option value="high">Hoch</option>
                            <option value="medium">Mittel</option>
                            <option value="low">Niedrig</option>
                          </select>
                          <button
                            type="button"
                            onClick={() => void handleDeleteFeedback(item)}
                            className="rounded-lg p-1.5 text-ink-subtle transition-colors hover:bg-wrong-soft hover:text-wrong"
                            title="Einreichung löschen"
                            aria-label="Einreichung löschen"
                          >
                            <Trash2 className="h-4 w-4" />
                          </button>
                        </div>
                      </div>

                      {/* Optional Admin Note visible to the player */}
                      <div className="flex flex-col gap-2 border-t border-borderline pt-2.5 sm:flex-row">
                        <input
                          type="text"
                          value={draftNote}
                          onChange={(e) =>
                            setFeedbackNoteDrafts((prev) => ({
                              ...prev,
                              [item.id]: e.target.value,
                            }))
                          }
                          placeholder="Optionale Antwort / Notiz für den Spieler…"
                          className="input-field py-1.5 text-xs"
                        />
                        <button
                          type="button"
                          disabled={!noteChanged}
                          onClick={() =>
                            void handleUpdateFeedback(item.id, {
                              admin_note: draftNote,
                            })
                          }
                          className="btn-secondary shrink-0 px-3 py-1.5 text-xs"
                        >
                          <Check className="h-3.5 w-3.5" />
                          <span>Notiz speichern</span>
                        </button>
                      </div>
                    </div>
                  );
                })}
              </div>
            )}
          </div>
        );
      })()}

      {tab === 'news' && (
        <AdminNewsPanel
          items={newsItems}
          loading={newsLoading}
          onRefresh={() => loadNews(adminPassword)}
          onCreate={handleCreateNews}
          onUpdate={handleUpdateNews}
          onDelete={handleDeleteNews}
        />
      )}

      {tab === 'polls' && (
        <AdminPollsPanel
          polls={polls}
          loading={pollsLoading}
          onRefresh={() => void loadPolls(adminPassword)}
          onCreate={handleCreatePoll}
          onUpdate={handleUpdatePoll}
          onToggleOpen={handleTogglePollOpen}
          onDelete={handleDeletePoll}
        />
      )}

      {tab === 'stats' && (
        <AdminStatsPanel
          stats={stats}
          loading={statsLoading}
          onRefresh={() => void loadStats(adminPassword)}
        />
      )}

      {/* MODAL: EDIT USER ACCESS */}
      {editingUser && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/45 p-4 backdrop-blur-[2px]"
          role="dialog"
          aria-modal="true"
        >
          <form
            onSubmit={(e) => void handleSaveUserAccess(e)}
            className="card w-full max-w-md space-y-4 p-6 shadow-xl animate-fade-in"
          >
            <div className="flex items-start justify-between gap-3">
              <div>
                <h2 className="text-lg font-bold text-ink">Spielerzugang bearbeiten</h2>
                <p className="text-xs text-ink-muted">
                  Code:{' '}
                  <code className="font-mono font-semibold">
                    {editingUser.recovery_code || '••••-•••• (gehasht)'}
                  </code>
                </p>
              </div>
              <button
                type="button"
                onClick={() => setEditingUser(null)}
                className="rounded-lg p-1 text-ink-subtle hover:bg-slate-100"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div>
              <label className="label-text">Spielername *</label>
              <input
                type="text"
                required
                minLength={2}
                maxLength={28}
                value={editUserForm.name}
                onChange={(e) => setEditUserForm({ ...editUserForm, name: e.target.value })}
                className="input-field"
              />
            </div>

            <div>
              <label className="label-text">E-Mail (optional)</label>
              <input
                type="email"
                value={editUserForm.email}
                onChange={(e) => setEditUserForm({ ...editUserForm, email: e.target.value })}
                placeholder="name@beispiel.de"
                className="input-field"
              />
              <label className="mt-2 flex cursor-pointer items-center gap-2 text-xs text-ink-muted">
                <input
                  type="checkbox"
                  checked={editUserForm.email_opt_in}
                  onChange={(e) =>
                    setEditUserForm({ ...editUserForm, email_opt_in: e.target.checked })
                  }
                  className="h-4 w-4 rounded border-slate-300 text-brand focus:ring-brand/30"
                />
                <span>E-Mail-Opt-in aktiv</span>
              </label>
            </div>

            <div className="flex justify-end gap-2 pt-2">
              <button
                type="button"
                onClick={() => setEditingUser(null)}
                className="btn-secondary"
              >
                Abbrechen
              </button>
              <button type="submit" disabled={loading} className="btn-primary">
                Speichern
              </button>
            </div>
          </form>
        </div>
      )}

      {/* MODAL: DELETE USER CONFIRM */}
      {deletingUser && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/45 p-4 backdrop-blur-[2px]"
          role="dialog"
          aria-modal="true"
        >
          <div className="card w-full max-w-md p-6 shadow-xl animate-fade-in">
            <div className="mb-3 flex h-11 w-11 items-center justify-center rounded-2xl bg-wrong-soft text-wrong">
              <AlertTriangle className="h-6 w-6" />
            </div>
            <h2 className="text-lg font-bold text-ink">Spieler wirklich löschen?</h2>
            <p className="mt-2 text-sm leading-relaxed text-ink-muted">
              Der Zugang von <strong className="text-ink">{deletingUser.name}</strong> wird
              unwiderruflich gelöscht. Alle Punkte (
              <strong className="text-ink">
                {formatGermanNumber(deletingUser.total_points)} P.
              </strong>
              ), beantworteten Fragen und Duelle dieses Spielers werden dabei entfernt.
            </p>
            <div className="mt-6 flex flex-col-reverse gap-2 sm:flex-row sm:justify-end">
              <button
                type="button"
                disabled={loading}
                onClick={() => setDeletingUser(null)}
                className="btn-secondary"
              >
                Abbrechen
              </button>
              <button
                type="button"
                disabled={loading}
                onClick={() => void handleConfirmDeleteUser()}
                className="btn-danger px-4 py-2.5"
              >
                <Trash2 className="h-4 w-4" />
                <span>{loading ? 'Wird gelöscht…' : 'Dauerhaft löschen'}</span>
              </button>
            </div>
          </div>
        </div>
      )}

      {/* MODAL: INDIVIDUAL EMAIL COMPOSER */}
      {emailTarget && emailTarget.email && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/45 p-4 backdrop-blur-[2px]"
          role="dialog"
          aria-modal="true"
        >
          <div className="card w-full max-w-lg space-y-4 p-6 shadow-xl animate-fade-in">
            <div className="flex items-start justify-between gap-3">
              <div>
                <h2 className="text-lg font-bold text-ink">Individuelle E-Mail senden</h2>
                <p className="text-xs text-ink-muted">
                  An: <strong className="text-ink">{emailTarget.name}</strong> (
                  {emailTarget.email})
                </p>
              </div>
              <button
                type="button"
                onClick={() => setEmailTarget(null)}
                className="rounded-lg p-1 text-ink-subtle hover:bg-slate-100"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            <div className="flex flex-wrap gap-1.5">
              <button
                type="button"
                onClick={() => openEmailComposer(emailTarget, 'recovery')}
                className="rounded-lg border border-slate-200 bg-slate-50 px-2.5 py-1 text-[11px] font-semibold text-ink-muted hover:bg-slate-100 hover:text-ink"
              >
                Vorlage: Wiederherstellungscode
              </button>
              <button
                type="button"
                onClick={() => openEmailComposer(emailTarget, 'reminder')}
                className="rounded-lg border border-slate-200 bg-slate-50 px-2.5 py-1 text-[11px] font-semibold text-ink-muted hover:bg-slate-100 hover:text-ink"
              >
                Vorlage: Neue Fragen
              </button>
              <button
                type="button"
                onClick={() => openEmailComposer(emailTarget, 'empty')}
                className="rounded-lg border border-slate-200 bg-slate-50 px-2.5 py-1 text-[11px] font-semibold text-ink-muted hover:bg-slate-100 hover:text-ink"
              >
                Leer
              </button>
            </div>

            <div>
              <label className="label-text">Betreff</label>
              <input
                type="text"
                value={emailSubject}
                onChange={(e) => setEmailSubject(e.target.value)}
                className="input-field"
              />
            </div>

            <div>
              <label className="label-text">Nachricht</label>
              <textarea
                rows={7}
                value={emailBody}
                onChange={(e) => setEmailBody(e.target.value)}
                className="input-field text-xs leading-relaxed"
              />
            </div>

            <p className="text-[11px] text-ink-subtle">
              Die E-Mail wird sicher in deinem eigenen E-Mail-Programm (z. B. Apple Mail,
              Outlook, Gmail) vorgefüllt geöffnet – du behältst vor dem Absenden die volle
              Kontrolle.
            </p>

            <div className="flex flex-wrap items-center justify-between gap-2 pt-1">
              <button
                type="button"
                onClick={() => void handleCopyEmailText()}
                className="btn-secondary px-3 py-2 text-xs"
              >
                {emailCopied ? (
                  <>
                    <Check className="h-3.5 w-3.5 text-correct" />
                    <span>Text kopiert</span>
                  </>
                ) : (
                  <>
                    <Copy className="h-3.5 w-3.5" />
                    <span>Text kopieren</span>
                  </>
                )}
              </button>

              <div className="flex items-center gap-2">
                <button
                  type="button"
                  onClick={() => setEmailTarget(null)}
                  className="btn-secondary px-3 py-2 text-xs"
                >
                  Schließen
                </button>
                <a
                  href={`mailto:${encodeURIComponent(emailTarget.email)}?subject=${encodeURIComponent(
                    emailSubject
                  )}&body=${encodeURIComponent(emailBody)}`}
                  className="btn-primary px-4 py-2 text-xs"
                >
                  <Send className="h-3.5 w-3.5" />
                  <span>Im E-Mail-Programm öffnen</span>
                </a>
              </div>
            </div>
          </div>
        </div>
      )}

      {/* MODAL: BULK EMAIL COMPOSER (ALL WITH EMAIL / OPT-IN ONLY, BCC) */}
      {bulkEmailOpen && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/45 p-4 backdrop-blur-[2px]"
          role="dialog"
          aria-modal="true"
        >
          <div className="card max-h-[90vh] w-full max-w-lg space-y-4 overflow-y-auto p-6 shadow-xl animate-fade-in">
            <div className="flex items-start justify-between gap-3">
              <div>
                <h2 className="text-lg font-bold text-ink">E-Mail an alle senden</h2>
                <p className="text-xs text-ink-muted">
                  Versand per <strong className="text-ink">BCC</strong>, damit Empfänger sich
                  untereinander nicht sehen (DSGVO-freundlich).
                </p>
              </div>
              <button
                type="button"
                onClick={() => setBulkEmailOpen(false)}
                className="rounded-lg p-1 text-ink-subtle hover:bg-slate-100"
                aria-label="Schließen"
              >
                <X className="h-5 w-5" />
              </button>
            </div>

            {/* Empfänger-Auswahl */}
            <div className="rounded-xl border border-borderline bg-canvas/50 p-3">
              <div className="mb-1.5 text-xs font-semibold text-ink">Empfängergruppe</div>
              <div className="grid grid-cols-1 gap-2 sm:grid-cols-2">
                <button
                  type="button"
                  onClick={() => setBulkEmailScope('opt_in')}
                  className={`rounded-lg border px-3 py-2 text-left text-xs transition-colors ${
                    bulkEmailScope === 'opt_in'
                      ? 'border-brand bg-brand-soft text-brand-dark font-semibold'
                      : 'border-borderline bg-white text-ink-muted hover:bg-surface'
                  }`}
                >
                  <div>Nur mit Opt-in ({optInUsers.length})</div>
                  <div className="mt-0.5 text-[10px] opacity-80">Empfohlen für News &amp; Infos</div>
                </button>
                <button
                  type="button"
                  onClick={() => setBulkEmailScope('all')}
                  className={`rounded-lg border px-3 py-2 text-left text-xs transition-colors ${
                    bulkEmailScope === 'all'
                      ? 'border-brand bg-brand-soft text-brand-dark font-semibold'
                      : 'border-borderline bg-white text-ink-muted hover:bg-surface'
                  }`}
                >
                  <div>Alle mit E-Mail ({usersWithEmail.length})</div>
                  <div className="mt-0.5 text-[10px] opacity-80">Nur für wichtige Hinweise</div>
                </button>
              </div>
              {bulkRecipientEmails.length === 0 ? (
                <p className="mt-2 text-[11px] text-wrong">
                  Keine E-Mail-Adressen in dieser Gruppe vorhanden.
                </p>
              ) : (
                <p className="mt-2 truncate text-[11px] text-ink-subtle" title={bulkRecipientEmails.join(', ')}>
                  {bulkRecipientEmails.length} {bulkRecipientEmails.length === 1 ? 'Adresse' : 'Adressen'}:{' '}
                  {bulkRecipientEmails.join(', ')}
                </p>
              )}
            </div>

            <div className="flex flex-wrap gap-1.5">
              <button
                type="button"
                onClick={() => openBulkEmailComposer('reminder')}
                className="rounded-lg border border-slate-200 bg-slate-50 px-2.5 py-1 text-[11px] font-semibold text-ink-muted hover:bg-slate-100 hover:text-ink"
              >
                Vorlage: Neue Fragen
              </button>
              <button
                type="button"
                onClick={() => openBulkEmailComposer('info')}
                className="rounded-lg border border-slate-200 bg-slate-50 px-2.5 py-1 text-[11px] font-semibold text-ink-muted hover:bg-slate-100 hover:text-ink"
              >
                Vorlage: Info / Update
              </button>
              <button
                type="button"
                onClick={() => openBulkEmailComposer('empty')}
                className="rounded-lg border border-slate-200 bg-slate-50 px-2.5 py-1 text-[11px] font-semibold text-ink-muted hover:bg-slate-100 hover:text-ink"
              >
                Leer
              </button>
            </div>

            <div>
              <label className="label-text">Betreff</label>
              <input
                type="text"
                value={bulkEmailSubject}
                onChange={(e) => setBulkEmailSubject(e.target.value)}
                className="input-field"
              />
            </div>

            <div>
              <label className="label-text">Nachricht</label>
              <textarea
                rows={7}
                value={bulkEmailBody}
                onChange={(e) => setBulkEmailBody(e.target.value)}
                className="input-field text-xs leading-relaxed"
              />
            </div>

            <p className="text-[11px] text-ink-subtle">
              Die E-Mail wird in deinem eigenen E-Mail-Programm mit allen Empfängern im{' '}
              <strong>BCC</strong>-Feld vorgefüllt geöffnet. Falls du Webmail nutzt, kannst du
              Adressen und Text hier direkt kopieren.
            </p>

            <div className="flex flex-wrap items-center justify-between gap-2 pt-1">
              <div className="flex flex-wrap items-center gap-2">
                <button
                  type="button"
                  disabled={bulkRecipientEmails.length === 0}
                  onClick={() => void handleCopyBulkAddresses(bulkRecipientEmails)}
                  className="btn-secondary px-3 py-2 text-xs"
                >
                  {bulkAddressesCopied ? (
                    <>
                      <Check className="h-3.5 w-3.5 text-correct" />
                      <span>BCC kopiert</span>
                    </>
                  ) : (
                    <>
                      <Copy className="h-3.5 w-3.5" />
                      <span>BCC kopieren</span>
                    </>
                  )}
                </button>
                <button
                  type="button"
                  onClick={() => void handleCopyBulkText()}
                  className="btn-secondary px-3 py-2 text-xs"
                >
                  {bulkEmailCopied ? (
                    <>
                      <Check className="h-3.5 w-3.5 text-correct" />
                      <span>Text kopiert</span>
                    </>
                  ) : (
                    <>
                      <Copy className="h-3.5 w-3.5" />
                      <span>Text kopieren</span>
                    </>
                  )}
                </button>
              </div>

              <div className="flex items-center gap-2">
                <button
                  type="button"
                  onClick={() => setBulkEmailOpen(false)}
                  className="btn-secondary px-3 py-2 text-xs"
                >
                  Schließen
                </button>
                {bulkRecipientEmails.length > 0 ? (
                  <a
                    href={`mailto:?bcc=${encodeURIComponent(
                      bulkRecipientEmails.join(',')
                    )}&subject=${encodeURIComponent(
                      bulkEmailSubject
                    )}&body=${encodeURIComponent(bulkEmailBody)}`}
                    className="btn-primary px-4 py-2 text-xs"
                  >
                    <Send className="h-3.5 w-3.5" />
                    <span>In Mail öffnen (BCC)</span>
                  </a>
                ) : (
                  <button type="button" disabled className="btn-primary px-4 py-2 text-xs">
                    <Send className="h-3.5 w-3.5" />
                    <span>In Mail öffnen (BCC)</span>
                  </button>
                )}
              </div>
            </div>
          </div>
        </div>
      )}
    </div>
  );
};
