import React, { useEffect, useState } from 'react';
import { Copy, Check, LogOut, X, KeyRound, Mail, Pencil, Trash2, UserPlus, MessageSquarePlus, Heart, AlertTriangle, Flame, Swords, Target, Clock, TrendingUp, TrendingDown, ChevronDown, ChevronUp, BarChart3, CalendarCheck2, Eye, EyeOff, Timer, Sparkles, History, Trophy, Zap, RefreshCw, Ban } from 'lucide-react';
import { api } from '../lib/api';
import { saveStoredPlayer } from '../lib/storage';
import { formatGermanDate, formatGermanNumber } from '../lib/scoring';
import { useAvatars } from '../lib/avatarStore';
import { AvatarEditor } from './AvatarEditor';
import { PlayerAvatar } from './PlayerAvatar';
import { BotBadge, isBotName } from './BotBadge';
import { ChampionCrown } from './ChampionCrown';
import type { ActivityFeedKind, BonusQuestionStats, DailyChallengeStats, DuelStats, HeartsSummary, PeriodWinsStats, PlayerDifficultyStats, PlayerProfile, PlayerProfileInsights, PointsHistoryItem, PointsHistorySummary, StreakInfo, TimeJokerInfo } from '../types';

const PLAYER_ACTIVITY_FEED_KINDS: {
  key: ActivityFeedKind;
  label: string;
}[] = [
  { key: 'duel_completed', label: 'PvP-Duelle (ohne Punktestand)' },
  { key: 'daily_completed', label: 'Tageschallenge (4/5, 5/5 & Serien)' },
  { key: 'joker_won', label: 'Tagessieger & Zeitjoker' },
  { key: 'period_winner', label: 'Wochen-, Monats- & Jahressieger' },
  { key: 'duel_reaction', label: 'Duell-Reaktionen' },
  { key: 'milestone', label: 'Meilensteine & Serien' },
];

function formatSeconds(ms: number | null | undefined): string {
  if (ms === null || ms === undefined || Number.isNaN(ms)) return '–';
  return `${(ms / 1000).toFixed(1).replace('.', ',')} s`;
}

function getBerlinDateKey(date = new Date()): string {
  const parts = new Intl.DateTimeFormat('en-CA', {
    timeZone: 'Europe/Berlin',
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
  }).formatToParts(date);
  const year = parts.find((p) => p.type === 'year')?.value ?? '';
  const month = parts.find((p) => p.type === 'month')?.value ?? '';
  const day = parts.find((p) => p.type === 'day')?.value ?? '';
  return `${year}-${month}-${day}`;
}

function formatPointsDayLabel(isoDay: string): string {
  const today = new Date();
  if (isoDay === getBerlinDateKey(today)) return 'Heute';
  const yesterday = new Date(today.getTime() - 24 * 60 * 60 * 1000);
  if (isoDay === getBerlinDateKey(yesterday)) return 'Gestern';
  const [y, m, d] = isoDay.split('-').map(Number);
  if (!y || !m || !d) return isoDay;
  return new Intl.DateTimeFormat('de-DE', {
    weekday: 'short',
    day: '2-digit',
    month: '2-digit',
    timeZone: 'UTC',
  }).format(new Date(Date.UTC(y, m - 1, d)));
}

function describePointsItem(item: PointsHistoryItem): {
  title: string;
  detail: string | null;
} {
  const qDetail =
    item.questions_count > 0
      ? `${item.questions_count} ${item.questions_count === 1 ? 'Frage' : 'Fragen'} • ${item.correct_count} richtig`
      : null;

  switch (item.kind) {
    case 'duel':
      return {
        title: item.opponent_name ? `Duell gegen ${item.opponent_name}` : 'Duell',
        detail: qDetail,
      };
    case 'duel_bonus':
      return {
        title: 'Duell-Sieg-Bonus',
        detail: item.opponent_name ? `Gegen ${item.opponent_name}` : 'Gewonnenes Duell',
      };
    case 'daily':
      return {
        title: 'Tageschallenge',
        detail: qDetail,
      };
    case 'daily_bonus':
      return {
        title: 'Tageschallenge-Bonus',
        detail: 'Tagessieger-Bonus',
      };
    case 'streak_bonus':
      return {
        title: 'Streak-Bonus',
        detail: 'Mixed-Serie belohnt',
      };
    case 'bonus_question':
      return {
        title: 'Bonus-Frage',
        detail: 'Tägliche Bonus-Frage gemeistert',
      };
    case 'solo_single':
      return {
        title: item.topic_name ? `Solo • ${item.topic_name}` : 'Solo-Quiz',
        detail: qDetail,
      };
    case 'solo_mixed':
      return {
        title: 'Solo-Mix',
        detail: qDetail,
      };
    case 'solo_mixed_8':
      return {
        title: 'Solo-Mix (8 Themen)',
        detail: qDetail,
      };
    default:
      return {
        title: 'Quiz-Punkte',
        detail: qDetail,
      };
  }
}

interface ProfileModalProps {
  player: PlayerProfile;
  heartsSummary?: HeartsSummary | null;
  onHeartsRead?: (updated: HeartsSummary) => void;
  onClose: () => void;
  onLogout: () => void;
  onPlayerUpdated: (player: PlayerProfile) => void;
  onOpenInvite?: () => void;
  onOpenFeedback?: () => void;
}

export const ProfileModal: React.FC<ProfileModalProps> = ({
  player,
  heartsSummary,
  onHeartsRead,
  onClose,
  onLogout,
  onPlayerUpdated,
  onOpenInvite,
  onOpenFeedback,
}) => {
  const [copied, setCopied] = useState(false);
  const [showRecoveryCode, setShowRecoveryCode] = useState(false);
  const [localHearts, setLocalHearts] = useState<HeartsSummary | null>(heartsSummary ?? null);
  const [streakInfo, setStreakInfo] = useState<StreakInfo | null>(null);
  const [bonusStats, setBonusStats] = useState<BonusQuestionStats | null>(null);
  const [duelStats, setDuelStats] = useState<DuelStats | null>(null);
  const [difficultyStats, setDifficultyStats] = useState<PlayerDifficultyStats | null>(null);
  const [insights, setInsights] = useState<PlayerProfileInsights | null>(null);
  const [dailyStats, setDailyStats] = useState<DailyChallengeStats | null>(null);
  const [timeJokerInfo, setTimeJokerInfo] = useState<TimeJokerInfo | null>(null);
  const [periodWins, setPeriodWins] = useState<PeriodWinsStats | null>(null);
  const [pointsHistory, setPointsHistory] = useState<PointsHistorySummary | null>(null);
  const [feedKinds, setFeedKinds] = useState<ActivityFeedKind[]>(
    PLAYER_ACTIVITY_FEED_KINDS.map((k) => k.key)
  );
  const [savingFeedVis, setSavingFeedVis] = useState<boolean>(false);
  const [recoveryOpen, setRecoveryOpen] = useState(false);
  const [emailOpen, setEmailOpen] = useState(false);
  const [feedOpen, setFeedOpen] = useState(false);
  const [jokerOpen, setJokerOpen] = useState(false);
  const [statsOpen, setStatsOpen] = useState(false);
  const [pointsHistoryOpen, setPointsHistoryOpen] = useState(false);
  const [heartsOpen, setHeartsOpen] = useState(false);

  useEffect(() => {
    let active = true;
    const syncProfileData = async () => {
      try {
        const [fresh, streak, bonus, stats, diffStats, profInsights, dcStats, jokerInfo, winsStats, myFeedKinds, historyData] = await Promise.all([
          api.getMyHearts(player.id),
          api.getMyStreak(player.id).catch(() => null),
          api.getMyBonusQuestionStats(player.id).catch(() => null),
          api.getMyDuelStats(player.id).catch(() => null),
          api.getMyDifficultyStats(player.id).catch(() => null),
          api.getMyProfileInsights(player.id).catch(() => null),
          api.getMyDailyChallengeStats(player.id).catch(() => null),
          api.getMyTimeJokers(player.id).catch(() => null),
          api.getMyPeriodWins(player.id).catch(() => null),
          api.getMyActivityFeedKinds(player.id).catch(() => null),
          api.getMyPointsHistory(player.id, 7).catch(() => null),
        ]);
        if (!active) return;
        if (streak) setStreakInfo(streak);
        if (bonus) setBonusStats(bonus);
        if (stats) setDuelStats(stats);
        if (diffStats) setDifficultyStats(diffStats);
        if (profInsights) setInsights(profInsights);
        if (dcStats) setDailyStats(dcStats);
        if (jokerInfo) setTimeJokerInfo(jokerInfo);
        if (winsStats) setPeriodWins(winsStats);
        if (myFeedKinds !== null) setFeedKinds(myFeedKinds);
        if (historyData) setPointsHistory(historyData);
        setLocalHearts(fresh);
        if (fresh.unread_count > 0) {
          await api.markHeartsRead(player.id);
          if (!active) return;
          const marked: HeartsSummary = {
            ...fresh,
            unread_count: 0,
            items: fresh.items.map((item) => ({ ...item, is_read: true })),
          };
          setLocalHearts(marked);
          onHeartsRead?.(marked);
        } else {
          onHeartsRead?.(fresh);
        }
      } catch {
        // Keep cached data silently
      }
    };
    void syncProfileData();
    return () => {
      active = false;
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [player.id]);

  const { getAvatarKey, setPlayerAvatar } = useAvatars();
  const currentAvatarKey = player.avatar_key ?? getAvatarKey(player.id, player.name);

  const [editingAvatar, setEditingAvatar] = useState(false);
  const [editingName, setEditingName] = useState(false);
  const [nameInput, setNameInput] = useState(player.name);

  const [editingEmail, setEditingEmail] = useState(false);
  const [emailInput, setEmailInput] = useState(player.email ?? '');
  const [emailOptInInput, setEmailOptInInput] = useState(Boolean(player.email_opt_in));

  const [deleteConfirmOpen, setDeleteConfirmOpen] = useState(false);
  const [deleteConfirmText, setDeleteConfirmText] = useState('');
  const [deletingAccount, setDeletingAccount] = useState(false);

  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [savedNotice, setSavedNotice] = useState<string | null>(null);

  const handleSaveAvatar = async (nextAvatarKey: string) => {
    setError(null);
    setSavedNotice(null);
    setSaving(true);
    try {
      const updated = await api.updatePlayerAvatar(player.id, player.recovery_code, nextAvatarKey);
      const merged: PlayerProfile = {
        ...player,
        ...updated,
        avatar_key: updated.avatar_key ?? nextAvatarKey,
      };
      saveStoredPlayer(merged);
      setPlayerAvatar(merged.id, merged.name, merged.avatar_key ?? null);
      onPlayerUpdated(merged);
      setEditingAvatar(false);
      setSavedNotice('Dein Avatar wurde gespeichert.');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Avatar konnte nicht gespeichert werden.');
    } finally {
      setSaving(false);
    }
  };

  const handleSetFeedPublic = async (nextPublic: boolean) => {
    setSavingFeedVis(true);
    setError(null);
    setSavedNotice(null);
    try {
      const savedPublic = await api.updateActivityFeedVisibility(player.id, nextPublic);
      setFeedKinds(savedPublic ? PLAYER_ACTIVITY_FEED_KINDS.map((k) => k.key) : []);
      setSavedNotice(
        savedPublic
          ? 'Deine Highlights werden jetzt geteilt.'
          : 'Deine Highlights sind jetzt privat.'
      );
    } catch (err) {
      setError(
        err instanceof Error ? err.message : 'Einstellung konnte nicht gespeichert werden.'
      );
    } finally {
      setSavingFeedVis(false);
    }
  };

  const handleToggleFeedKind = async (kind: ActivityFeedKind) => {
    const next = feedKinds.includes(kind)
      ? feedKinds.filter((k) => k !== kind)
      : [...feedKinds, kind];
    setSavingFeedVis(true);
    setError(null);
    setSavedNotice(null);
    try {
      const saved = await api.updateActivityFeedKinds(player.id, next);
      setFeedKinds(saved);
      setSavedNotice('Highlights-Einstellungen gespeichert.');
    } catch (err) {
      setError(
        err instanceof Error ? err.message : 'Einstellung konnte nicht gespeichert werden.'
      );
    } finally {
      setSavingFeedVis(false);
    }
  };

  const handleCopy = async () => {
    try {
      await navigator.clipboard.writeText(player.recovery_code);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {
      // Fallback ignored
    }
  };

  const handleSaveName = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setSavedNotice(null);

    const trimmed = nameInput.trim();
    if (trimmed.length < 2 || trimmed.length > 28) {
      setError('Der Spielername muss zwischen 2 und 28 Zeichen lang sein.');
      return;
    }
    if (trimmed === player.name) {
      setEditingName(false);
      return;
    }

    setSaving(true);
    try {
      const updated = await api.updatePlayerName(player.id, player.recovery_code, trimmed);
      saveStoredPlayer(updated);
      onPlayerUpdated(updated);
      setEditingName(false);
      setSavedNotice('Dein Spielername wurde geändert.');
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Name konnte nicht geändert werden.');
    } finally {
      setSaving(false);
    }
  };

  const handleSaveEmail = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setSavedNotice(null);

    const trimmed = emailInput.trim();
    if (trimmed && !/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(trimmed)) {
      setError('Bitte gib eine gültige E-Mail-Adresse ein.');
      return;
    }

    setSaving(true);
    try {
      const updated = await api.updatePlayerEmail(
        player.id,
        player.recovery_code,
        trimmed || null,
        Boolean(trimmed && emailOptInInput)
      );
      saveStoredPlayer(updated);
      onPlayerUpdated(updated);
      setEditingEmail(false);
      setSavedNotice(
        trimmed
          ? 'Deine E-Mail-Adresse wurde gespeichert.'
          : 'Deine E-Mail-Adresse wurde gelöscht.'
      );
    } catch (err) {
      setError(
        err instanceof Error
          ? err.message
          : 'E-Mail-Adresse konnte nicht aktualisiert werden.'
      );
    } finally {
      setSaving(false);
    }
  };

  const handleDeleteEmail = async () => {
    if (!window.confirm('Möchtest du deine hinterlegte E-Mail-Adresse wirklich löschen?')) {
      return;
    }
    setError(null);
    setSavedNotice(null);
    setSaving(true);
    try {
      const updated = await api.updatePlayerEmail(
        player.id,
        player.recovery_code,
        null,
        false
      );
      saveStoredPlayer(updated);
      onPlayerUpdated(updated);
      setEmailInput('');
      setEmailOptInInput(false);
      setEditingEmail(false);
      setSavedNotice('Deine E-Mail-Adresse wurde gelöscht.');
    } catch (err) {
      setError(
        err instanceof Error ? err.message : 'E-Mail-Adresse konnte nicht gelöscht werden.'
      );
    } finally {
      setSaving(false);
    }
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-slate-900/40 p-4 backdrop-blur-[2px]"
      role="dialog"
      aria-modal="true"
      aria-labelledby="profile-modal-title"
    >
      <div className="card max-h-[90vh] w-full max-w-md overflow-y-auto p-6 shadow-xl animate-fade-in">
        <div className="flex items-start justify-between gap-4">
          <div className="flex min-w-0 flex-1 items-start gap-3.5">
            <button
              type="button"
              onClick={() => {
                setError(null);
                setSavedNotice(null);
                setEditingAvatar((prev) => !prev);
              }}
              className="group relative shrink-0 rounded-full focus:outline-none focus:ring-2 focus:ring-brand/40"
              title="Avatar gestalten oder ändern"
              aria-label="Avatar ändern"
            >
              <PlayerAvatar
                avatarKey={currentAvatarKey}
                seed={player.id || player.name}
                name={player.name}
                size={56}
                className="shadow-sm ring-2 ring-white transition-transform group-hover:scale-105 dark:ring-slate-800"
              />
              <span className="absolute -bottom-0.5 -right-0.5 flex h-5 w-5 items-center justify-center rounded-full border-2 border-white bg-brand text-white shadow-sm dark:border-slate-900">
                <Pencil className="h-2.5 w-2.5" />
              </span>
            </button>

            <div className="min-w-0 flex-1">
              <h2 id="profile-modal-title" className="text-lg font-bold text-ink">
                Dein Spielerprofil
              </h2>

              {!editingName ? (
                <>
                  <div className="mt-1 flex flex-wrap items-center gap-x-2 gap-y-1">
                    <span className="inline-flex items-center gap-1 truncate text-sm font-medium text-ink-muted">
                      {player.name}
                      <ChampionCrown userId={player.id} name={player.name} />
                    </span>
                    <button
                      type="button"
                      onClick={() => {
                        setNameInput(player.name);
                        setError(null);
                        setSavedNotice(null);
                        setEditingName(true);
                      }}
                      className="inline-flex items-center gap-1 rounded-lg px-2 py-0.5 text-xs font-semibold text-brand hover:bg-brand-soft/60"
                    >
                      <Pencil className="h-3 w-3" />
                      <span>Name ändern</span>
                    </button>
                    <button
                      type="button"
                      onClick={() => {
                        setError(null);
                        setSavedNotice(null);
                        setEditingAvatar((prev) => !prev);
                      }}
                      className="inline-flex items-center gap-1 rounded-lg px-2 py-0.5 text-xs font-semibold text-brand hover:bg-brand-soft/60"
                    >
                      <Sparkles className="h-3 w-3" />
                      <span>{editingAvatar ? 'Editor schließen' : 'Avatar ändern'}</span>
                    </button>
                  </div>
                  {player.last_active_at && (
                    <div className="mt-1 text-[11px] text-ink-subtle">
                      Zuletzt aktiv: {formatGermanDate(player.last_active_at)}
                    </div>
                  )}
                </>
              ) : (
              <form onSubmit={(e) => void handleSaveName(e)} className="mt-2.5 space-y-2">
                <div className="flex gap-2">
                  <input
                    type="text"
                    required
                    minLength={2}
                    maxLength={28}
                    value={nameInput}
                    onChange={(e) => setNameInput(e.target.value)}
                    placeholder="Neuer Spielername"
                    className="input-field py-2 text-sm"
                    autoFocus
                  />
                  <button
                    type="submit"
                    disabled={saving}
                    className="btn-primary shrink-0 px-3 py-2 text-xs"
                  >
                    {saving ? '…' : 'Speichern'}
                  </button>
                  <button
                    type="button"
                    disabled={saving}
                    onClick={() => {
                      setEditingName(false);
                      setError(null);
                    }}
                    className="btn-secondary shrink-0 px-2.5 py-2 text-xs"
                    aria-label="Abbrechen"
                  >
                    <X className="h-4 w-4" />
                  </button>
                </div>
              </form>
            )}
            </div>
          </div>

          <button
            type="button"
            onClick={onClose}
            className="rounded-lg p-1.5 text-ink-subtle hover:bg-slate-100 hover:text-ink"
            aria-label="Schließen"
          >
            <X className="h-5 w-5" />
          </button>
        </div>

        {editingAvatar && (
          <AvatarEditor
            currentAvatarKey={currentAvatarKey}
            playerName={player.name}
            playerId={player.id}
            saving={saving}
            onSave={handleSaveAvatar}
            onCancel={() => {
              setEditingAvatar(false);
              setError(null);
            }}
          />
        )}

        {error && (
          <div className="mt-3 rounded-xl border border-red-200 bg-wrong-soft px-3.5 py-2 text-xs font-medium text-wrong">
            {error}
          </div>
        )}

        {savedNotice && (
          <div className="mt-3 flex items-center gap-2 rounded-xl border border-emerald-200 bg-correct-soft px-3.5 py-2 text-xs font-semibold text-correct">
            <Check className="h-4 w-4 shrink-0" />
            <span>{savedNotice}</span>
          </div>
        )}

        {/* Recovery Code */}
        <div className="mt-5 rounded-xl border border-slate-200 bg-slate-50 p-4">
          <button
            type="button"
            onClick={() => setRecoveryOpen((prev) => !prev)}
            aria-expanded={recoveryOpen}
            className="flex w-full items-center justify-between gap-2 text-left"
          >
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-ink-subtle">
              <KeyRound className="h-3.5 w-3.5 text-brand" />
              <span>Persönlicher Wiederherstellungscode</span>
            </div>
            {recoveryOpen ? (
              <ChevronUp className="h-4 w-4 shrink-0 text-ink-subtle" />
            ) : (
              <ChevronDown className="h-4 w-4 shrink-0 text-ink-subtle" />
            )}
          </button>
          {recoveryOpen && (
            <>
              <div className="mt-3 flex items-center justify-between gap-2">
                <code className="font-mono text-xl font-bold tracking-widest text-ink">
                  {showRecoveryCode
                    ? player.recovery_code
                    : player.recovery_code.replace(/[^-]/g, '•')}
                </code>
                <div className="flex shrink-0 items-center gap-1.5">
                  <button
                    type="button"
                    onClick={() => setShowRecoveryCode((prev) => !prev)}
                    className="btn-secondary px-2.5 py-2 text-xs"
                    aria-label={showRecoveryCode ? 'Code verbergen' : 'Code anzeigen'}
                    title={showRecoveryCode ? 'Code verbergen' : 'Code anzeigen'}
                  >
                    {showRecoveryCode ? (
                      <EyeOff className="h-3.5 w-3.5" />
                    ) : (
                      <Eye className="h-3.5 w-3.5" />
                    )}
                  </button>
                  <button
                    type="button"
                    onClick={() => void handleCopy()}
                    className="btn-secondary px-3 py-2 text-xs"
                  >
                    {copied ? (
                      <>
                        <Check className="h-3.5 w-3.5 text-correct" />
                        <span>Kopiert</span>
                      </>
                    ) : (
                      <>
                        <Copy className="h-3.5 w-3.5" />
                        <span>Kopieren</span>
                      </>
                    )}
                  </button>
                </div>
              </div>
              <p className="mt-2 text-xs leading-relaxed text-ink-muted">
                Bewahre diesen Code gut auf. Damit kannst du deinen Spielstand jederzeit auf
                einem anderen Smartphone oder Computer wiederherstellen.
              </p>
            </>
          )}
        </div>

        {/* Email Add / Edit / Delete */}
        <div className="mt-3 rounded-xl border border-slate-200 bg-white p-4">
          <button
            type="button"
            onClick={() => setEmailOpen((prev) => !prev)}
            aria-expanded={emailOpen}
            className="flex w-full items-center justify-between gap-2 text-left"
          >
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-ink-subtle">
              <Mail className="h-3.5 w-3.5 text-brand" />
              <span>E-Mail-Adresse (optional)</span>
            </div>
            <div className="flex items-center gap-2">
              {player.email && (
                <span
                  className={`rounded-full px-2 py-0.5 text-[10px] font-semibold ${
                    player.email_opt_in
                      ? 'bg-brand-soft text-brand-dark'
                      : 'bg-slate-100 text-ink-subtle'
                  }`}
                >
                  {player.email_opt_in ? 'Updates aktiv' : 'Hinterlegt'}
                </span>
              )}
              {emailOpen ? (
                <ChevronUp className="h-4 w-4 shrink-0 text-ink-subtle" />
              ) : (
                <ChevronDown className="h-4 w-4 shrink-0 text-ink-subtle" />
              )}
            </div>
          </button>

          {emailOpen && (
            !editingEmail ? (
              <div className="mt-3 flex flex-wrap items-center justify-between gap-2 text-xs">
                <div className="min-w-0 flex-1">
                  {player.email ? (
                    <span className="truncate font-medium text-ink">{player.email}</span>
                  ) : (
                    <span className="text-ink-subtle">
                      Noch keine E-Mail-Adresse hinterlegt.
                    </span>
                  )}
                </div>
                <div className="flex shrink-0 items-center gap-1">
                  <button
                    type="button"
                    onClick={() => {
                      setEmailInput(player.email ?? '');
                      setEmailOptInInput(Boolean(player.email_opt_in));
                      setError(null);
                      setSavedNotice(null);
                      setEditingEmail(true);
                    }}
                    className="inline-flex items-center gap-1 rounded-lg px-2 py-0.5 text-xs font-semibold text-brand hover:bg-brand-soft/60"
                  >
                    <Pencil className="h-3 w-3" />
                    <span>{player.email ? 'Ändern' : 'Hinzufügen'}</span>
                  </button>
                  {player.email && (
                    <button
                      type="button"
                      disabled={saving}
                      onClick={() => void handleDeleteEmail()}
                      className="inline-flex items-center gap-1 rounded-lg px-2 py-0.5 text-xs font-semibold text-wrong hover:bg-red-50"
                      title="E-Mail löschen"
                    >
                      <Trash2 className="h-3 w-3" />
                      <span>Löschen</span>
                    </button>
                  )}
                </div>
              </div>
            ) : (
              <form onSubmit={(e) => void handleSaveEmail(e)} className="mt-3 space-y-3">
                <input
                  type="email"
                  value={emailInput}
                  onChange={(e) => setEmailInput(e.target.value)}
                  placeholder="name@beispiel.de"
                  className="input-field py-2 text-sm"
                  autoFocus
                />
                <label className="flex cursor-pointer items-start gap-2.5 text-xs leading-relaxed text-ink-muted">
                  <input
                    type="checkbox"
                    checked={emailOptInInput}
                    onChange={(e) => setEmailOptInInput(e.target.checked)}
                    className="mt-0.5 h-4 w-4 rounded border-slate-300 text-brand focus:ring-brand/30"
                  />
                  <span>
                    Ich möchte per E-Mail über neue Fragen und Funktionen informiert werden
                  </span>
                </label>
                <div className="flex items-center justify-end gap-2">
                  <button
                    type="button"
                    disabled={saving}
                    onClick={() => {
                      setEditingEmail(false);
                      setError(null);
                    }}
                    className="btn-secondary px-3 py-1.5 text-xs"
                  >
                    Abbrechen
                  </button>
                  <button
                    type="submit"
                    disabled={saving}
                    className="btn-primary px-3.5 py-1.5 text-xs"
                  >
                    {saving ? 'Speichere…' : 'Speichern'}
                  </button>
                </div>
              </form>
            )
          )}
        </div>

        {/* Highlights teilen (Privat/Öffentlich + einzeln je Art) */}
        <div className="mt-3 rounded-xl border border-slate-200 bg-slate-50 p-4 dark:border-slate-700/70 dark:bg-slate-900/40">
          <button
            type="button"
            onClick={() => setFeedOpen((prev) => !prev)}
            aria-expanded={feedOpen}
            className="flex w-full items-center justify-between gap-2 text-left"
          >
            <div className="flex items-center gap-1.5 text-xs font-semibold uppercase tracking-wide text-ink-subtle">
              <Sparkles className="h-3.5 w-3.5 text-brand" />
              <span>Highlights teilen</span>
            </div>
            <div className="flex items-center gap-2">
              {feedKinds.length > 0 ? (
                <span className="inline-flex items-center gap-1 rounded-full bg-brand-soft/70 px-2 py-0.5 text-[10px] font-bold text-brand-dark">
                  <Eye className="h-2.5 w-2.5" />
                  <span>Öffentlich ({feedKinds.length}/{PLAYER_ACTIVITY_FEED_KINDS.length})</span>
                </span>
              ) : (
                <span className="inline-flex items-center gap-1 rounded-full bg-white px-2 py-0.5 text-[10px] font-bold text-ink-muted shadow-sm dark:bg-slate-800 dark:text-slate-300">
                  <EyeOff className="h-2.5 w-2.5" />
                  <span>Privat</span>
                </span>
              )}
              {feedOpen ? (
                <ChevronUp className="h-4 w-4 shrink-0 text-ink-subtle" />
              ) : (
                <ChevronDown className="h-4 w-4 shrink-0 text-ink-subtle" />
              )}
            </div>
          </button>
          {feedOpen && (
            <>
              {/* Master Privat / Öffentlich Schalter */}
              <div className="mt-3 grid grid-cols-2 gap-1 rounded-xl border border-slate-200 bg-white p-1 dark:border-slate-700 dark:bg-slate-800">
                <button
                  type="button"
                  disabled={savingFeedVis}
                  onClick={() => void handleSetFeedPublic(false)}
                  className={`inline-flex items-center justify-center gap-1.5 rounded-lg py-1.5 text-xs font-semibold transition-colors disabled:opacity-50 ${
                    feedKinds.length === 0
                      ? 'bg-slate-700 text-white shadow-sm dark:bg-slate-600'
                      : 'text-ink-muted hover:text-ink'
                  }`}
                >
                  <EyeOff className="h-3.5 w-3.5" />
                  <span>Privat</span>
                </button>
                <button
                  type="button"
                  disabled={savingFeedVis}
                  onClick={() => void handleSetFeedPublic(true)}
                  className={`inline-flex items-center justify-center gap-1.5 rounded-lg py-1.5 text-xs font-semibold transition-colors disabled:opacity-50 ${
                    feedKinds.length > 0
                      ? 'bg-brand text-white shadow-sm'
                      : 'text-ink-muted hover:text-ink'
                  }`}
                >
                  <Eye className="h-3.5 w-3.5" />
                  <span>Öffentlich</span>
                </button>
              </div>

              <p className="mt-2.5 text-xs leading-relaxed text-ink-muted">
                Wähle einzeln aus, welche deiner Highlights unter{' '}
                <strong>„Highlights in der Runde“</strong> erscheinen. Bot-Spiele und
                Tageschallenges unter 4/5 bleiben immer privat.
              </p>
              <div className="mt-3 space-y-2">
                {PLAYER_ACTIVITY_FEED_KINDS.map((opt) => {
                  const enabled = feedKinds.includes(opt.key);
                  return (
                    <div
                      key={opt.key}
                      className="flex items-center justify-between gap-3 rounded-lg border border-slate-200/80 bg-white px-3 py-2 dark:border-slate-700/70 dark:bg-slate-800/70"
                    >
                      <span className="text-xs font-semibold text-ink">{opt.label}</span>
                      <button
                        type="button"
                        role="switch"
                        aria-checked={enabled}
                        aria-label={`${opt.label} unter Highlights teilen`}
                        disabled={savingFeedVis}
                        onClick={() => void handleToggleFeedKind(opt.key)}
                        className={`relative inline-flex h-5 w-9 shrink-0 cursor-pointer items-center rounded-full border-2 border-transparent transition-colors focus:outline-none focus:ring-2 focus:ring-brand/30 disabled:opacity-50 ${
                          enabled ? 'bg-brand' : 'bg-slate-300 dark:bg-slate-600'
                        }`}
                      >
                        <span
                          className={`pointer-events-none inline-block h-4 w-4 transform rounded-full bg-white shadow transition-transform ${
                            enabled ? 'translate-x-4' : 'translate-x-0'
                          }`}
                        />
                      </button>
                    </div>
                  );
                })}
              </div>
            </>
          )}
        </div>

        {/* Deine Joker */}
        <div className="mt-3 rounded-xl border border-teal-200 bg-teal-50/70 p-4 dark:border-teal-500/40 dark:bg-teal-950/35">
          <button
            type="button"
            onClick={() => setJokerOpen((prev) => !prev)}
            aria-expanded={jokerOpen}
            className="flex w-full items-center justify-between gap-2 text-left"
          >
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-teal-800 dark:text-teal-200">
              <Sparkles className="h-3.5 w-3.5 text-brand" />
              <span>Deine Joker</span>
            </div>
            <div className="flex items-center gap-2">
              <span className="rounded-full bg-white/90 px-2.5 py-0.5 text-xs font-extrabold tabular-nums text-brand-dark shadow-sm dark:bg-slate-900/70 dark:text-teal-300">
                {(timeJokerInfo?.time_jokers ?? 0) +
                  (timeJokerInfo?.swap_jokers ?? 0) +
                  (timeJokerInfo?.double_jokers ?? 0) +
                  (timeJokerInfo?.eliminate_jokers ?? 0)}{' '}
                verfügbar
              </span>
              {jokerOpen ? (
                <ChevronUp className="h-4 w-4 shrink-0 text-teal-700 dark:text-teal-300" />
              ) : (
                <ChevronDown className="h-4 w-4 shrink-0 text-teal-700 dark:text-teal-300" />
              )}
            </div>
          </button>
          {jokerOpen && (
            <div className="mt-3 space-y-2">
              {/* ⏱️ Zeitjoker (Tagessieg) */}
              <div className="rounded-lg border border-teal-200/80 bg-white/90 p-2.5 dark:border-teal-500/30 dark:bg-slate-900/60">
                <div className="flex items-center justify-between gap-2">
                  <div className="flex items-center gap-2 text-xs font-semibold text-teal-900 dark:text-teal-200">
                    <Timer className="h-3.5 w-3.5 text-brand" />
                    <span>Zeitjoker</span>
                  </div>
                  <span className="rounded-full bg-teal-50 px-2 py-0.5 text-[11px] font-bold tabular-nums text-brand-dark dark:bg-teal-950/60 dark:text-teal-300">
                    {timeJokerInfo?.time_jokers ?? 0} / {timeJokerInfo?.max_time_jokers ?? timeJokerInfo?.max_jokers ?? 5}
                  </span>
                </div>
                <p className="mt-1 text-[10.5px] text-teal-900/70 dark:text-teal-100/70">
                  Tagessieg · +20 Sek. Bedenkzeit
                </p>
              </div>

              {/* 🔁 Tauschjoker (Wochensieg) */}
              <div className="rounded-lg border border-sky-200/80 bg-white/90 p-2.5 dark:border-sky-500/30 dark:bg-slate-900/60">
                <div className="flex items-center justify-between gap-2">
                  <div className="flex items-center gap-2 text-xs font-semibold text-sky-900 dark:text-sky-200">
                    <RefreshCw className="h-3.5 w-3.5 text-sky-600 dark:text-sky-400" />
                    <span>Tauschjoker</span>
                  </div>
                  <span className="rounded-full bg-sky-50 px-2 py-0.5 text-[11px] font-bold tabular-nums text-sky-800 dark:bg-sky-950/60 dark:text-sky-300">
                    {timeJokerInfo?.swap_jokers ?? 0} / {timeJokerInfo?.max_swap_jokers ?? 3}
                  </span>
                </div>
                <p className="mt-1 text-[10.5px] text-sky-900/70 dark:text-sky-100/70">
                  Wochensieg · Neue Frage (Standardthemen, gl. Schwierigkeit)
                </p>
              </div>

              {/* ✨ Doppelnjoker (Monatssieg) */}
              <div className="rounded-lg border border-purple-200/80 bg-white/90 p-2.5 dark:border-purple-500/30 dark:bg-slate-900/60">
                <div className="flex items-center justify-between gap-2">
                  <div className="flex items-center gap-2 text-xs font-semibold text-purple-900 dark:text-purple-200">
                    <Sparkles className="h-3.5 w-3.5 text-purple-600 dark:text-purple-400" />
                    <span>Doppelnjoker</span>
                  </div>
                  <span className="rounded-full bg-purple-50 px-2 py-0.5 text-[11px] font-bold tabular-nums text-purple-800 dark:bg-purple-950/60 dark:text-purple-300">
                    {timeJokerInfo?.double_jokers ?? 0} / {timeJokerInfo?.max_double_jokers ?? 2}
                  </span>
                </div>
                <p className="mt-1 text-[10.5px] text-purple-900/70 dark:text-purple-100/70">
                  Monatssieg · 2× Punkte bei richtiger Antwort
                </p>
              </div>

              {/* 🏆 Ausschlussjoker / Jahresjoker (Champion-Bonus) */}
              <div className="rounded-lg border border-amber-200/90 bg-amber-50/70 p-2.5 dark:border-amber-500/40 dark:bg-amber-950/35">
                <div className="flex items-center justify-between gap-2">
                  <div className="flex items-center gap-2 text-xs font-semibold text-amber-900 dark:text-amber-200">
                    <Ban className="h-3.5 w-3.5 text-amber-600 dark:text-amber-400" />
                    <span>Ausschlussjoker (Jahresjoker)</span>
                  </div>
                  <span className="rounded-full bg-white/90 px-2 py-0.5 text-[11px] font-bold tabular-nums text-amber-800 dark:bg-slate-900/70 dark:text-amber-300">
                    {timeJokerInfo?.is_yearly_champion
                      ? `${timeJokerInfo.eliminate_jokers} / ${timeJokerInfo.max_eliminate_jokers ?? 1}`
                      : '0 / 1'}
                  </span>
                </div>
                <p className="mt-1 text-[10.5px] text-amber-900/75 dark:text-amber-100/75">
                  {timeJokerInfo?.is_yearly_champion
                    ? timeJokerInfo.eliminate_used_this_week
                      ? `Champion ${timeJokerInfo.champion_year ?? ''} · diese Woche genutzt (Reset Mo. 00:00)`
                      : `Champion ${timeJokerInfo.champion_year ?? ''} · 1×/Woche kombinierbar (Reset Mo. 00:00)`
                    : 'Jahressieg (Champion-Bonus) · 1×/Woche, blendet 1 falsche Antwort aus'}
                </p>
              </div>

              <p className="px-0.5 pt-0.5 text-[10px] leading-snug text-teal-900/65 dark:text-teal-100/60">
                Regulär 1 Joker pro Quiz (Ausnahme: Jahresjoker ist kombinierbar). Beim Kombinieren
                mit Tausch: <strong>erst tauschen, dann ausschließen</strong>.
              </p>
            </div>
          )}
        </div>

        {/* 📊 Deine Statistik (zusammen zuklappbar) */}
        <div className="mt-3 rounded-xl border border-slate-200 bg-slate-50/70 p-4 dark:border-slate-700 dark:bg-slate-800/40">
          <button
            type="button"
            onClick={() => setStatsOpen((prev) => !prev)}
            aria-expanded={statsOpen}
            className="flex w-full items-center justify-between gap-2 text-left"
          >
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-ink-subtle">
              <BarChart3 className="h-3.5 w-3.5 text-brand" />
              <span>Deine Statistik</span>
            </div>
            {statsOpen ? (
              <ChevronUp className="h-4 w-4 text-ink-subtle" />
            ) : (
              <ChevronDown className="h-4 w-4 text-ink-subtle" />
            )}
          </button>

          {statsOpen && (
            <div className="mt-3 space-y-3">
        {/* 🏆 Siege (Tag / Monat / Jahr) */}
        <div className="rounded-xl border border-amber-200 bg-amber-50/70 p-4 dark:border-amber-500/40 dark:bg-amber-950/40">
          <div className="flex items-center justify-between gap-2">
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-amber-800 dark:text-amber-300">
              <Trophy className="h-3.5 w-3.5 text-amber-500" />
              <span>Siege</span>
            </div>
            {(periodWins?.total_wins ?? timeJokerInfo?.total_daily_wins ?? 0) > 0 && (
              <span className="text-[11px] font-semibold text-amber-800/80 dark:text-amber-200/80 tabular-nums">
                {periodWins?.total_wins ?? timeJokerInfo?.total_daily_wins ?? 0} gesamt
              </span>
            )}
          </div>
          <div className="mt-2.5 grid grid-cols-2 gap-2 text-center sm:grid-cols-4">
            <div className="min-w-0 rounded-lg border border-amber-200/80 bg-white/90 px-2 py-2 dark:border-amber-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-amber-600 dark:text-amber-300">
                {periodWins?.daily_wins ?? timeJokerInfo?.total_daily_wins ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Tag</div>
            </div>
            <div className="min-w-0 rounded-lg border border-sky-200/80 bg-white/90 px-2 py-2 dark:border-sky-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-sky-700 dark:text-sky-300">
                {periodWins?.weekly_wins ?? timeJokerInfo?.total_weekly_wins ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Woche</div>
            </div>
            <div className="min-w-0 rounded-lg border border-purple-200/80 bg-white/90 px-2 py-2 dark:border-purple-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-purple-700 dark:text-purple-300">
                {periodWins?.monthly_wins ?? timeJokerInfo?.total_monthly_wins ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Monat</div>
            </div>
            <div className="min-w-0 rounded-lg border border-amber-300/80 bg-white/90 px-2 py-2 dark:border-amber-500/40 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-brand">
                {periodWins?.yearly_wins ?? timeJokerInfo?.total_yearly_wins ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Jahr</div>
            </div>
          </div>
        </div>

        {/* 🔥 Mixed-Streak */}
        <div className="rounded-xl border border-amber-200 bg-amber-50/70 p-4 dark:border-amber-500/40 dark:bg-amber-950/40">
          <div className="flex items-center justify-between gap-2">
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-amber-800 dark:text-amber-300">
              <Flame className="h-3.5 w-3.5 text-amber-500" />
              <span>Mixed-Streak (Solo &amp; Duell)</span>
            </div>
            <span className="text-[11px] font-semibold text-amber-800/80 dark:text-amber-200/80 tabular-nums">
              {streakInfo?.progress_in_block ?? 0}/5 zum Bonus
            </span>
          </div>
          <div className="mt-2.5 grid grid-cols-3 gap-2 text-center">
            <div className="rounded-lg border border-amber-200/80 bg-white/90 px-2 py-2 dark:border-amber-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-amber-600 dark:text-amber-300">
                {streakInfo?.current_streak ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Aktuell</div>
            </div>
            <div className="rounded-lg border border-amber-200/80 bg-white/90 px-2 py-2 dark:border-amber-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-ink">
                {streakInfo?.best_streak ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Bestwert</div>
            </div>
            <div className="rounded-lg border border-amber-200/80 bg-white/90 px-2 py-2 dark:border-amber-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-brand">
                {streakInfo?.total_streaks ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">5er-Streaks</div>
            </div>
          </div>
        </div>

        {/* ⭐ Bonus-Frage */}
        <div className="mt-3 rounded-xl border border-amber-300/70 bg-amber-50/50 p-4 dark:border-amber-500/35 dark:bg-amber-950/30">
          <div className="flex items-center justify-between gap-2">
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-amber-800 dark:text-amber-300">
              <Sparkles className="h-3.5 w-3.5 text-amber-500" />
              <span>Bonus-Frage</span>
            </div>
            <span className="text-[11px] font-semibold text-amber-800/80 dark:text-amber-200/80">
              {bonusStats?.played_today ? 'Heute gespielt' : 'Heute verfügbar'}
            </span>
          </div>
          <div className="mt-2.5 grid grid-cols-3 gap-2 text-center">
            <div className="rounded-lg border border-amber-200/80 bg-white/90 px-2 py-2 dark:border-amber-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-ink">
                {bonusStats?.total ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Gesamt</div>
            </div>
            <div className="rounded-lg border border-amber-200/80 bg-white/90 px-2 py-2 dark:border-amber-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-correct">
                {bonusStats?.correct ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Richtig</div>
            </div>
            <div className="rounded-lg border border-amber-200/80 bg-white/90 px-2 py-2 dark:border-amber-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-wrong">
                {bonusStats?.wrong ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Falsch</div>
            </div>
          </div>
        </div>

        {/* ⚔️ Duell-Bilanz */}
        <div className="mt-3 rounded-xl border border-brand/25 bg-brand-soft/40 p-4 dark:border-brand/35 dark:bg-slate-800/50">
          <div className="flex items-center justify-between gap-2">
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-brand-dark dark:text-brand">
              <Swords className="h-3.5 w-3.5 text-brand" />
              <span>Duell-Bilanz</span>
            </div>
            {(duelStats?.played ?? 0) > 0 && (
              <span className="text-[11px] font-semibold text-brand-dark/80 dark:text-brand/90 tabular-nums">
                {duelStats?.win_rate ?? 0} % Siege
              </span>
            )}
          </div>
          <div className="mt-2.5 grid grid-cols-2 gap-2 text-center sm:grid-cols-4">
            <div className="min-w-0 rounded-lg border border-brand/20 bg-white/90 px-2 py-2 dark:border-slate-700 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-ink">
                {duelStats?.played ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Gespielt</div>
            </div>
            <div className="min-w-0 rounded-lg border border-emerald-200/80 bg-white/90 px-2 py-2 dark:border-emerald-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-correct">
                {duelStats?.won ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Gewonnen</div>
            </div>
            <div className="min-w-0 rounded-lg border border-slate-200/80 bg-white/90 px-2 py-2 dark:border-slate-700 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-ink-muted">
                {duelStats?.drawn ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Unentschieden</div>
            </div>
            <div className="min-w-0 rounded-lg border border-rose-200/80 bg-white/90 px-2 py-2 dark:border-rose-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-wrong">
                {duelStats?.lost ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Verloren</div>
            </div>
          </div>
        </div>

        {/* 🎯 Fragen nach Schwierigkeit */}
        <div className="mt-3 rounded-xl border border-slate-200 bg-slate-50/80 p-4 dark:border-slate-700 dark:bg-slate-800/40">
          <div className="flex items-center justify-between gap-2">
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-ink-subtle">
              <Target className="h-3.5 w-3.5 text-brand" />
              <span>Fragen nach Schwierigkeit</span>
            </div>
            {(difficultyStats?.total_answered ?? 0) > 0 && (
              <span className="shrink-0 whitespace-nowrap text-[11px] font-semibold text-ink-muted tabular-nums">
                {difficultyStats?.total_correct ?? 0}/{difficultyStats?.total_answered ?? 0} ({difficultyStats?.total_accuracy ?? 0}%)
              </span>
            )}
          </div>
          <div className="mt-2.5 grid grid-cols-3 gap-2 text-center">
            <div className="min-w-0 rounded-lg border border-emerald-200/80 bg-white/90 px-1.5 py-2 dark:border-emerald-500/30 dark:bg-slate-900/60">
              <div className="text-base font-extrabold tabular-nums text-correct">
                {difficultyStats?.easy.answered ?? 0}
              </div>
              <div className="text-[10px] font-semibold text-emerald-700 dark:text-emerald-300">Leicht</div>
              <div className="text-[10px] text-ink-subtle tabular-nums">
                {difficultyStats && difficultyStats.easy.answered > 0 ? (
                  <>
                    {difficultyStats.easy.correct} richtig{' '}
                    <span className="whitespace-nowrap">({difficultyStats.easy.accuracy}%)</span>
                  </>
                ) : (
                  '–'
                )}
              </div>
            </div>
            <div className="min-w-0 rounded-lg border border-amber-200/80 bg-white/90 px-1.5 py-2 dark:border-amber-500/30 dark:bg-slate-900/60">
              <div className="text-base font-extrabold tabular-nums text-amber-600 dark:text-amber-300">
                {difficultyStats?.medium.answered ?? 0}
              </div>
              <div className="text-[10px] font-semibold text-amber-700 dark:text-amber-300">Mittel</div>
              <div className="text-[10px] text-ink-subtle tabular-nums">
                {difficultyStats && difficultyStats.medium.answered > 0 ? (
                  <>
                    {difficultyStats.medium.correct} richtig{' '}
                    <span className="whitespace-nowrap">({difficultyStats.medium.accuracy}%)</span>
                  </>
                ) : (
                  '–'
                )}
              </div>
            </div>
            <div className="min-w-0 rounded-lg border border-rose-200/80 bg-white/90 px-1.5 py-2 dark:border-rose-500/30 dark:bg-slate-900/60">
              <div className="text-base font-extrabold tabular-nums text-wrong">
                {difficultyStats?.hard.answered ?? 0}
              </div>
              <div className="text-[10px] font-semibold text-rose-700 dark:text-rose-300">Schwer</div>
              <div className="text-[10px] text-ink-subtle tabular-nums">
                {difficultyStats && difficultyStats.hard.answered > 0 ? (
                  <>
                    {difficultyStats.hard.correct} richtig{' '}
                    <span className="whitespace-nowrap">({difficultyStats.hard.accuracy}%)</span>
                  </>
                ) : (
                  '–'
                )}
              </div>
            </div>
          </div>
          {difficultyStats &&
            difficultyStats.easy.answered +
              difficultyStats.medium.answered +
              difficultyStats.hard.answered <
              difficultyStats.total_answered && (
              <p className="mt-2 text-[10px] leading-snug text-ink-subtle">
                Gesamtwert entspricht dem Highscore. Ältere, vor der Umstellung überschriebene oder gelöschte Einzelfragen sind ohne Schwierigkeitsstufe nicht mehr eindeutig zuordenbar.
              </p>
            )}
        </div>

        {/* ⏱️ Antworten (Tempo) */}
        <div className="mt-3 rounded-xl border border-slate-200 bg-slate-50/80 p-4 dark:border-slate-700 dark:bg-slate-800/40">
          <div className="flex items-center justify-between gap-2">
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-ink-subtle">
              <Clock className="h-3.5 w-3.5 text-brand" />
              <span>Antworten</span>
            </div>
            {(insights?.timed_answers_count ?? 0) > 0 && (
              <span className="text-[11px] font-semibold text-ink-muted tabular-nums">
                {insights?.timed_answers_count} gemessen
              </span>
            )}
          </div>
          <div className="mt-2.5 grid grid-cols-2 gap-2 text-center">
            <div className="rounded-lg border border-emerald-200/80 bg-white/90 px-2 py-2 dark:border-emerald-500/30 dark:bg-slate-900/60">
              <div className="text-base font-extrabold tabular-nums text-correct">
                {formatSeconds(insights?.fastest_correct_ms)}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">
                Schnellste richtige Antwort
              </div>
            </div>
            <div className="rounded-lg border border-slate-200/80 bg-white/90 px-2 py-2 dark:border-slate-700 dark:bg-slate-900/60">
              <div className="text-base font-extrabold tabular-nums text-ink">
                {formatSeconds(insights?.avg_response_ms)}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">
                Durchschnittszeit
              </div>
            </div>
          </div>
        </div>

        {/* ⭐ Top 3 Lieblingsthemen */}
        {insights && insights.favorite_topics.length > 0 && (
          <div className="mt-3 rounded-xl border border-slate-200 bg-slate-50/80 p-4 dark:border-slate-700 dark:bg-slate-800/40">
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-ink-subtle">
              <Sparkles className="h-3.5 w-3.5 text-brand" />
              <span>Top 3 Lieblingsthemen</span>
            </div>
            <ul className="mt-2.5 space-y-1.5">
              {insights.favorite_topics.map((item, idx) => (
                <li
                  key={item.topic_id}
                  className="flex items-center justify-between gap-2 rounded-lg border border-slate-200/80 bg-white/90 px-2.5 py-1.5 text-[11px] dark:border-slate-700 dark:bg-slate-900/60"
                >
                  <div className="flex min-w-0 items-center gap-2">
                    <span className="inline-flex h-4 w-4 shrink-0 items-center justify-center rounded-full bg-brand-soft text-[10px] font-bold text-brand-dark dark:bg-brand/20 dark:text-brand">
                      {idx + 1}
                    </span>
                    <span className="truncate font-semibold text-ink">{item.topic_name}</span>
                  </div>
                  <span className="shrink-0 whitespace-nowrap font-medium tabular-nums text-ink-muted">
                    {item.answered} Fragen · <strong className="text-ink">{item.accuracy} %</strong>
                  </span>
                </li>
              ))}
            </ul>
          </div>
        )}

        {/* 📊 Themen: Stärken & Schwächen */}
        {insights && (insights.strengths.length > 0 || insights.weaknesses.length > 0) && (
          <div className="mt-3 rounded-xl border border-slate-200 bg-slate-50/80 p-4 dark:border-slate-700 dark:bg-slate-800/40">
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-ink-subtle">
              <TrendingUp className="h-3.5 w-3.5 text-brand" />
              <span>Themen – Stärken &amp; Schwächen</span>
            </div>
            <div className="mt-2.5 grid grid-cols-1 gap-2.5 sm:grid-cols-2">
              <div className="rounded-lg border border-emerald-200/80 bg-white/90 p-2.5 dark:border-emerald-500/30 dark:bg-slate-900/60">
                <div className="mb-1.5 flex items-center gap-1.5 text-[11px] font-bold text-emerald-700 dark:text-emerald-300">
                  <TrendingUp className="h-3.5 w-3.5" />
                  <span>Stärken</span>
                </div>
                {insights.strengths.length === 0 ? (
                  <p className="text-[11px] text-ink-subtle">Noch keine Daten</p>
                ) : (
                  <ul className="space-y-1">
                    {insights.strengths.map((item) => (
                      <li
                        key={item.topic_id}
                        className="flex items-center justify-between gap-2 text-[11px]"
                      >
                        <span className="truncate font-medium text-ink">{item.topic_name}</span>
                        <span className="shrink-0 font-bold tabular-nums text-correct">
                          {item.accuracy} %
                        </span>
                      </li>
                    ))}
                  </ul>
                )}
              </div>
              <div className="rounded-lg border border-rose-200/80 bg-white/90 p-2.5 dark:border-rose-500/30 dark:bg-slate-900/60">
                <div className="mb-1.5 flex items-center gap-1.5 text-[11px] font-bold text-rose-700 dark:text-rose-300">
                  <TrendingDown className="h-3.5 w-3.5" />
                  <span>Schwächen</span>
                </div>
                {insights.weaknesses.length === 0 ? (
                  <p className="text-[11px] text-ink-subtle">Spiele mehr Themen!</p>
                ) : (
                  <ul className="space-y-1">
                    {insights.weaknesses.map((item) => (
                      <li
                        key={item.topic_id}
                        className="flex items-center justify-between gap-2 text-[11px]"
                      >
                        <span className="truncate font-medium text-ink">{item.topic_name}</span>
                        <span className="shrink-0 font-bold tabular-nums text-wrong">
                          {item.accuracy} %
                        </span>
                      </li>
                    ))}
                  </ul>
                )}
              </div>
            </div>
          </div>
        )}

        {/* 📅 Tägliche Challenge */}
        <div className="rounded-xl border border-amber-200/80 bg-amber-50/60 p-4 dark:border-amber-500/35 dark:bg-amber-950/30">
          <div className="flex items-center justify-between gap-2">
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-amber-800 dark:text-amber-300">
              <CalendarCheck2 className="h-3.5 w-3.5 text-amber-600 dark:text-amber-400" />
              <span>Tägliche Challenge</span>
            </div>
            <span className="text-[11px] font-semibold text-amber-800/80 dark:text-amber-200/80 tabular-nums">
              Tag {dailyStats?.current_streak ?? 0}/3
            </span>
          </div>
          <div className="mt-2.5 grid grid-cols-3 gap-2 text-center">
            <div className="rounded-lg border border-amber-200/80 bg-white/90 px-2 py-2 dark:border-amber-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-ink">
                {dailyStats?.participations ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">Teilnahmen</div>
            </div>
            <div className="rounded-lg border border-amber-200/80 bg-white/90 px-2 py-2 dark:border-amber-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-amber-600 dark:text-amber-300">
                {dailyStats?.completed_streaks ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">
                3er-Serien
              </div>
            </div>
            <div className="rounded-lg border border-amber-200/80 bg-white/90 px-2 py-2 dark:border-amber-500/30 dark:bg-slate-900/60">
              <div className="text-lg font-extrabold tabular-nums text-correct">
                {dailyStats?.total_correct ?? 0}
              </div>
              <div className="text-[10px] font-medium text-ink-subtle">
                Richtig
              </div>
            </div>
          </div>
        </div>
            </div>
          )}
        </div>

        {/* 📈 Punkte-Verlauf (letzte 7 Tage, zuklappbar) */}
        <div className="mt-3 rounded-xl border border-teal-200/80 bg-teal-50/40 p-4 dark:border-teal-500/30 dark:bg-teal-950/20">
          <button
            type="button"
            onClick={() => setPointsHistoryOpen((prev) => !prev)}
            aria-expanded={pointsHistoryOpen}
            className="flex w-full items-center justify-between gap-2 text-left"
          >
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-teal-800 dark:text-teal-300">
              <History className="h-3.5 w-3.5 text-brand" />
              <span>Punkte-History (7 Tage)</span>
            </div>
            <div className="flex items-center gap-2">
              <span className="inline-flex items-center gap-1 rounded-full bg-teal-100 px-2.5 py-0.5 text-xs font-bold text-teal-800 tabular-nums dark:bg-teal-900/50 dark:text-teal-200">
                +{formatGermanNumber(pointsHistory?.total_points ?? 0)}
              </span>
              {pointsHistoryOpen ? (
                <ChevronUp className="h-4 w-4 text-teal-700 dark:text-teal-300" />
              ) : (
                <ChevronDown className="h-4 w-4 text-teal-700 dark:text-teal-300" />
              )}
            </div>
          </button>

          {pointsHistoryOpen && (
            !pointsHistory || pointsHistory.items.length === 0 ? (
              <p className="mt-2.5 text-xs text-ink-muted">
                In den letzten 7 Tagen wurden noch keine Punkte gesammelt.
              </p>
            ) : (
              <div className="mt-3 max-h-60 space-y-3 overflow-y-auto pr-1">
                {Array.from(
                  pointsHistory.items.reduce((acc, item) => {
                    const list = acc.get(item.day) ?? [];
                    list.push(item);
                    acc.set(item.day, list);
                    return acc;
                  }, new Map<string, PointsHistoryItem[]>())
                ).map(([day, dayItems]) => {
                  const dayTotal = dayItems.reduce((sum, item) => sum + item.points, 0);
                  return (
                    <div key={day} className="space-y-1.5">
                      <div className="flex items-center justify-between px-0.5 text-[10px] font-bold uppercase tracking-wide text-ink-subtle">
                        <span>{formatPointsDayLabel(day)}</span>
                        <span className="tabular-nums text-teal-700 dark:text-teal-300">
                          +{formatGermanNumber(dayTotal)} Pkt.
                        </span>
                      </div>
                      <div className="space-y-1.5">
                        {dayItems.map((item, idx) => {
                          const { title, detail } = describePointsItem(item);
                          const Icon =
                            item.kind === 'duel' || item.kind === 'duel_bonus'
                              ? Swords
                              : item.kind === 'daily' || item.kind === 'daily_bonus'
                              ? Trophy
                              : item.kind === 'streak_bonus'
                              ? Flame
                              : item.kind === 'bonus_question'
                              ? Sparkles
                              : Zap;
                          const iconTint =
                            item.kind === 'duel_bonus' || item.kind === 'daily_bonus' || item.kind === 'bonus_question'
                              ? 'bg-amber-100 text-amber-700 dark:bg-amber-900/40 dark:text-amber-300'
                              : item.kind === 'streak_bonus'
                              ? 'bg-orange-100 text-orange-700 dark:bg-orange-900/40 dark:text-orange-300'
                              : item.kind === 'duel'
                              ? 'bg-indigo-100 text-indigo-700 dark:bg-indigo-900/40 dark:text-indigo-300'
                              : item.kind === 'daily'
                              ? 'bg-sky-100 text-sky-700 dark:bg-sky-900/40 dark:text-sky-300'
                              : 'bg-teal-100 text-teal-700 dark:bg-teal-900/40 dark:text-teal-300';
                          return (
                            <div
                              key={`${day}-${item.kind}-${idx}-${item.last_earned_at}`}
                              className="flex items-center justify-between gap-2.5 rounded-lg border border-teal-100 bg-white px-2.5 py-2 text-xs dark:border-teal-500/20 dark:bg-slate-900/60"
                            >
                              <div className="flex min-w-0 items-center gap-2.5">
                                <span
                                  className={`inline-flex h-7 w-7 shrink-0 items-center justify-center rounded-lg ${iconTint}`}
                                >
                                  <Icon className="h-3.5 w-3.5" />
                                </span>
                                <div className="min-w-0">
                                  <div className="truncate font-semibold text-ink">
                                    {title}
                                  </div>
                                  {detail && (
                                    <div className="truncate text-[10px] text-ink-subtle">
                                      {detail}
                                    </div>
                                  )}
                                </div>
                              </div>
                              <span className="shrink-0 font-bold tabular-nums text-teal-700 dark:text-teal-300">
                                +{formatGermanNumber(item.points)}
                              </span>
                            </div>
                          );
                        })}
                      </div>
                    </div>
                  );
                })}
              </div>
            )
          )}
        </div>

        {/* ❤️ Herzen-History (zuklappbar) */}
        <div className="mt-3 rounded-xl border border-rose-200/80 bg-rose-50/40 p-4 dark:border-rose-500/30 dark:bg-rose-950/20">
          <button
            type="button"
            onClick={() => setHeartsOpen((prev) => !prev)}
            aria-expanded={heartsOpen}
            className="flex w-full items-center justify-between gap-2 text-left"
          >
            <div className="flex items-center gap-2 text-xs font-semibold uppercase tracking-wide text-rose-700 dark:text-rose-300">
              <Heart className="h-3.5 w-3.5 fill-rose-500 text-rose-500" />
              <span>Erhaltene Herzen</span>
            </div>
            <div className="flex items-center gap-2">
              <span className="inline-flex items-center gap-1 rounded-full bg-rose-100 px-2.5 py-0.5 text-xs font-bold text-rose-700 tabular-nums dark:bg-rose-900/50 dark:text-rose-200">
                <Heart className="h-3 w-3 fill-rose-500 text-rose-500" />
                {localHearts?.total_received ?? 0}
              </span>
              {heartsOpen ? (
                <ChevronUp className="h-4 w-4 text-rose-600 dark:text-rose-300" />
              ) : (
                <ChevronDown className="h-4 w-4 text-rose-600 dark:text-rose-300" />
              )}
            </div>
          </button>

          {heartsOpen && (
            !localHearts || localHearts.items.length === 0 ? (
              <p className="mt-2.5 text-xs text-ink-muted">
                Noch keine Herzen erhalten. Sende anderen Spielern nach einem Duell oder in den
                Highscores ein Herz als Anerkennung!
              </p>
            ) : (
              <div className="mt-2.5 max-h-44 space-y-2 overflow-y-auto pr-1">
                {localHearts.items.map((item) => (
                  <div
                    key={item.id}
                    className="rounded-lg border border-rose-100 bg-white px-3 py-2 text-xs dark:border-rose-500/20 dark:bg-slate-900/60"
                  >
                    <div className="flex items-center justify-between gap-2">
                      <span className="inline-flex items-center gap-1.5 font-semibold text-ink">
                        <span>{item.sender_name}</span>
                        <ChampionCrown name={item.sender_name} compact />
                        {isBotName(item.sender_name) && <BotBadge />}
                        <span aria-hidden="true">❤️</span>
                      </span>
                      <span className="shrink-0 text-[10px] text-ink-subtle">
                        {formatGermanDate(item.created_at)}
                      </span>
                    </div>
                    {item.message && (
                      <p className="mt-1 italic text-ink-muted">„{item.message}“</p>
                    )}
                  </div>
                ))}
              </div>
            )
          )}
        </div>

        {onOpenInvite && (
          <button
            type="button"
            onClick={onOpenInvite}
            className="btn-secondary mt-3 w-full py-2.5 text-xs"
          >
            <UserPlus className="h-4 w-4 text-brand" />
            <span>Freunde per WhatsApp / E-Mail einladen</span>
          </button>
        )}

        {onOpenFeedback && (
          <button
            type="button"
            onClick={onOpenFeedback}
            className="btn-secondary mt-2 w-full flex-col gap-0.5 py-2.5 text-xs"
          >
            <span className="inline-flex items-center gap-2">
              <MessageSquarePlus className="h-4 w-4 text-brand" />
              <span>Kontakt, Wunsch &amp; Verbesserung</span>
            </span>
            <span className="text-[10px] font-normal text-ink-subtle">
              Kontakt: max. 3 Anfragen / 60 Min. · 10–900 Zeichen · Spam-geschützt
            </span>
          </button>
        )}

        {/* Gefahrbereich: Account löschen */}
        <div className="mt-4 border-t border-slate-200 pt-4">
          {!deleteConfirmOpen ? (
            <button
              type="button"
              onClick={() => {
                setError(null);
                setSavedNotice(null);
                setDeleteConfirmText('');
                setDeleteConfirmOpen(true);
              }}
              className="inline-flex w-full items-center justify-center gap-2 rounded-xl border border-red-200 bg-white px-4 py-2 text-xs font-semibold text-wrong transition-colors hover:bg-red-50"
            >
              <Trash2 className="h-3.5 w-3.5" />
              <span>Account löschen</span>
            </button>
          ) : (
            <div className="space-y-3 rounded-xl border border-red-300 bg-wrong-soft/70 p-4">
              <div className="flex items-start gap-2.5">
                <AlertTriangle className="mt-0.5 h-4 w-4 shrink-0 text-wrong" />
                <div className="text-xs leading-relaxed text-ink">
                  <div className="font-bold text-wrong">
                    Account unwiderruflich löschen?
                  </div>
                  <p className="mt-1 text-ink-muted">
                    Alle deine <strong className="text-ink">Punkte</strong>, dein
                    Fragen-Verlauf, offene Duell-Anfragen und dein Wiederherstellungscode
                    gehen <strong className="text-wrong">endgültig verloren</strong>.
                    {(localHearts?.total_received ?? 0) > 0 && (
                      <>
                        {' '}
                        Außerdem gehen deine{' '}
                        <strong className="text-wrong">
                          {localHearts?.total_received}{' '}
                          {localHearts?.total_received === 1
                            ? 'erhaltenes Herz'
                            : 'erhaltenen Herzen'}
                        </strong>{' '}
                        unwiderruflich verloren.
                      </>
                    )}
                  </p>
                  <p className="mt-1.5 text-ink-muted">
                    Die Punkte deiner Mitspieler bleiben bestehen. In abgeschlossenen
                    Duellen wird statt deines Namens{' '}
                    <strong className="text-ink">„Spieler ausgetreten“</strong> angezeigt.
                  </p>
                </div>
              </div>

              <div>
                <label
                  htmlFor="delete-account-confirm"
                  className="block text-[11px] font-semibold text-ink-muted"
                >
                  Zur Bestätigung <span className="font-mono font-bold text-wrong">LÖSCHEN</span> eintippen:
                </label>
                <input
                  id="delete-account-confirm"
                  type="text"
                  value={deleteConfirmText}
                  onChange={(e) => setDeleteConfirmText(e.target.value)}
                  placeholder="LÖSCHEN"
                  className="input-field mt-1 border-red-200 bg-white py-2 text-sm"
                  autoComplete="off"
                />
              </div>

              <div className="flex items-center justify-end gap-2">
                <button
                  type="button"
                  disabled={deletingAccount}
                  onClick={() => {
                    setDeleteConfirmOpen(false);
                    setDeleteConfirmText('');
                    setError(null);
                  }}
                  className="btn-secondary px-3 py-2 text-xs"
                >
                  Abbrechen
                </button>
                <button
                  type="button"
                  disabled={
                    deletingAccount ||
                    deleteConfirmText.trim().toUpperCase() !== 'LÖSCHEN'
                  }
                  onClick={async () => {
                    setError(null);
                    setDeletingAccount(true);
                    try {
                      await api.deleteMyAccount(player.id, player.recovery_code);
                      onLogout();
                    } catch (err) {
                      setError(
                        err instanceof Error
                          ? err.message
                          : 'Account konnte nicht gelöscht werden.'
                      );
                      setDeletingAccount(false);
                    }
                  }}
                  className="btn-danger px-3.5 py-2 text-xs disabled:opacity-50"
                >
                  <Trash2 className="h-3.5 w-3.5" />
                  <span>{deletingAccount ? 'Lösche…' : 'Endgültig löschen'}</span>
                </button>
              </div>
            </div>
          )}
        </div>

        <div className="mt-4 flex items-center justify-between gap-3">
          <button
            type="button"
            onClick={onLogout}
            className="btn-secondary text-ink-muted"
          >
            <LogOut className="h-4 w-4" />
            <span>Abmelden</span>
          </button>
          <button type="button" onClick={onClose} className="btn-primary px-5">
            Fertig
          </button>
        </div>
      </div>
    </div>
  );
};
