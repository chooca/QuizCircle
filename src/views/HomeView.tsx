import React, { useEffect, useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import {
  Zap,
  Swords,
  Trophy,
  ArrowRight,
  Clock,
  BellRing,
  MessageSquarePlus,
  Heart,
  Library,
  CalendarCheck2,
  Flame,
  Users,
  Timer,
} from 'lucide-react';
import { APP_CONFIG } from '../config';
import { api } from '../lib/api';
import { formatGermanDate, formatGermanNumber } from '../lib/scoring';
import { isKidsTopic, isSpecialTopic } from '../components/TopicPicker';
import { BotBadge, isBotName } from '../components/BotBadge';
import { PlayerAvatar } from '../components/PlayerAvatar';
import { ChampionCrown } from '../components/ChampionCrown';
import { useAvatars } from '../lib/avatarStore';
import { ActivityFeedCard } from '../components/ActivityFeedCard';
import { AppNewsCard } from '../components/AppNewsCard';
import { QuciDailyReminder } from '../components/QuciDailyReminder';
import { PollListCard } from '../components/PollCard';
import { OpenChallengesCard } from '../components/OpenChallengesCard';
import { CreateOpenChallengeModal } from '../components/CreateOpenChallengeModal';
import type {
  ActivityFeedItem,
  ActivityFeedMeta,
  AppNewsItem,
  DailyChallengeStatus,
  DifficultyKey,
  Duel,
  DuelModeKey,
  HeartsSummary,
  LeaderboardEntry,
  OpenChallengeItem,
  PlayerProfile,
  PollItem,
  Topic,
} from '../types';

interface HomeViewProps {
  player: PlayerProfile;
  heartsSummary?: HeartsSummary | null;
  onDuelsChanged?: (turnCount: number) => void;
  onOpenFeedback?: () => void;
  onOpenProfile?: () => void;
}

export const HomeView: React.FC<HomeViewProps> = ({
  player,
  heartsSummary,
  onDuelsChanged,
  onOpenFeedback,
  onOpenProfile,
}) => {
  const navigate = useNavigate();
  const { getAvatarKey } = useAvatars();
  const [duels, setDuels] = useState<Duel[]>([]);
  const [dailyTop, setDailyTop] = useState<LeaderboardEntry[]>([]);
  const [topics, setTopics] = useState<Topic[]>([]);
  const [dailyStatus, setDailyStatus] = useState<DailyChallengeStatus | null>(null);
  const [feedItems, setFeedItems] = useState<ActivityFeedItem[]>([]);
  const [feedMeta, setFeedMeta] = useState<ActivityFeedMeta | null>(null);
  const [newsItems, setNewsItems] = useState<AppNewsItem[]>([]);
  const [polls, setPolls] = useState<PollItem[]>([]);
  const [busyPollId, setBusyPollId] = useState<string | null>(null);
  const [openChallenges, setOpenChallenges] = useState<OpenChallengeItem[]>([]);
  const [openBusyId, setOpenBusyId] = useState<string | null>(null);
  const [openError, setOpenError] = useState<string | null>(null);
  const [createOpenModal, setCreateOpenModal] = useState(false);
  const [createOpenBusy, setCreateOpenBusy] = useState(false);
  const [createOpenError, setCreateOpenError] = useState<string | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let active = true;
    const load = async () => {
      try {
        const [duelList, board, topicList, daily, feed, meta, appNews, activePolls, openList] = await Promise.all([
          api.listUserDuels(player.id),
          api.getLeaderboard('daily'),
          api.getTopics().catch(() => null),
          api.getDailyChallengeStatus(player.id).catch(() => null),
          api.getActivityFeed(player.id, 10).catch(() => []),
          api.getActivityFeedMeta(player.id).catch(() => null),
          api.getAppNews(15).catch(() => [] as AppNewsItem[]),
          api.getActivePolls(player.id).catch(() => [] as PollItem[]),
          api.listOpenChallenges(player.id).catch(() => [] as OpenChallengeItem[]),
        ]);
        if (!active) return;
        setDuels(duelList);
        setDailyTop(board.slice(0, 3));
        if (topicList) setTopics(topicList);
        if (daily) setDailyStatus(daily);
        setFeedItems(feed);
        if (meta) setFeedMeta(meta);
        setNewsItems(appNews);
        setPolls(activePolls);
        setOpenChallenges(openList);
        const turns = duelList.filter((d) => {
          if (d.status === 'pending' && d.opponent_id === player.id) return true;
          if (d.status === 'active') {
            if (d.my_next_round !== null && d.my_next_round !== undefined) return true;
            if (d.close_deadline_at && d.close_announced_by !== player.id) return true;
          }
          return false;
        }).length;
        onDuelsChanged?.(turns);
      } catch {
        // Silent dashboard fallback
      } finally {
        if (active) setLoading(false);
      }
    };
    void load();

    const onVisible = () => {
      if (document.visibilityState === 'visible') {
        void load();
      }
    };
    const onFocus = () => {
      void load();
    };
    const interval = window.setInterval(() => {
      if (document.visibilityState === 'visible') {
        void load();
      }
    }, 25_000);

    document.addEventListener('visibilitychange', onVisible);
    window.addEventListener('focus', onFocus);

    return () => {
      active = false;
      window.clearInterval(interval);
      document.removeEventListener('visibilitychange', onVisible);
      window.removeEventListener('focus', onFocus);
    };
  }, [player.id, onDuelsChanged]);

  const urgentWarnings = duels.filter(
    (d) => d.status === 'active' && d.close_deadline_at && d.close_announced_by !== player.id
  );
  const pendingInvites = duels.filter(
    (d) => d.status === 'pending' && d.opponent_id === player.id
  );
  const myTurns = duels.filter(
    (d) => d.status === 'active' && d.my_next_round !== null && d.my_next_round !== undefined
  );

  const kidsTopics = topics.filter((t) => isKidsTopic(t.name));
  const specialOnlyTopics = topics.filter(
    (t) => isSpecialTopic(t.name) && !isKidsTopic(t.name)
  );
  const standardTopics = topics.filter((t) => !isSpecialTopic(t.name));

  const sumQuestions = (list: Topic[]) => list.reduce((sum, t) => sum + t.question_count, 0);
  const totalQuestionCount = sumQuestions(topics);
  const kidsQuestionCount = sumQuestions(kidsTopics);
  const specialQuestionCount = sumQuestions(specialOnlyTopics);
  const standardQuestionCount = sumQuestions(standardTopics);

  const unreadHearts = (heartsSummary?.items ?? []).filter((h) => !h.is_read);
  const unreadHeartsCount = heartsSummary?.unread_count ?? unreadHearts.length;
  const latestUnreadHeart = unreadHearts[0] ?? null;

  const handlePollVote = async (pollId: string, optionIndices: number[]) => {
    setBusyPollId(pollId);
    try {
      const updated = await api.castPollVote(player.id, pollId, optionIndices);
      setPolls((prev) => prev.map((p) => (p.id === pollId ? updated : p)));
    } finally {
      setBusyPollId(null);
    }
  };

  const handleCreateOpenChallenge = async (payload: {
    duelMode: Exclude<DuelModeKey, 'classic'>;
    difficulty: DifficultyKey | null;
    topicId: string | null;
    startNow: boolean;
  }) => {
    setCreateOpenBusy(true);
    setCreateOpenError(null);
    try {
      const created = await api.createOpenChallenge(
        player.id,
        payload.duelMode,
        payload.difficulty,
        payload.topicId
      );
      setCreateOpenModal(false);
      if (payload.startNow) {
        navigate('/duels', {
          state: {
            autoStartDuelId: created.id,
            autoTopicId: payload.topicId,
          },
        });
        return;
      }
      const [refreshedOpen, refreshedDuels] = await Promise.all([
        api.listOpenChallenges(player.id).catch(() => null),
        api.listUserDuels(player.id).catch(() => null),
      ]);
      if (refreshedOpen) setOpenChallenges(refreshedOpen);
      if (refreshedDuels) {
        setDuels(refreshedDuels);
        const turns = refreshedDuels.filter((d) => {
          if (d.status === 'pending' && d.opponent_id === player.id) return true;
          if (d.status === 'active') {
            if (d.my_next_round !== null && d.my_next_round !== undefined) return true;
            if (d.close_deadline_at && d.close_announced_by !== player.id) return true;
          }
          return false;
        }).length;
        onDuelsChanged?.(turns);
      }
    } catch (err) {
      setCreateOpenError(
        err instanceof Error ? err.message : 'Offene Herausforderung konnte nicht erstellt werden.'
      );
    } finally {
      setCreateOpenBusy(false);
    }
  };

  const handleAcceptOpenChallenge = async (duelId: string) => {
    setOpenBusyId(duelId);
    setOpenError(null);
    try {
      await api.acceptOpenChallenge(duelId, player.id);
      navigate('/duels', {
        state: {
          autoStartDuelId: duelId,
        },
      });
    } catch (err) {
      setOpenError(
        err instanceof Error ? err.message : 'Herausforderung konnte nicht angenommen werden.'
      );
      const refreshed = await api.listOpenChallenges(player.id).catch(() => null);
      if (refreshed) setOpenChallenges(refreshed);
    } finally {
      setOpenBusyId(null);
    }
  };

  const handleCancelOpenChallenge = async (duelId: string) => {
    setOpenBusyId(duelId);
    setOpenError(null);
    try {
      await api.cancelOpenChallenge(duelId, player.id);
      setOpenChallenges((prev) => prev.filter((c) => c.id !== duelId));
    } catch (err) {
      setOpenError(
        err instanceof Error ? err.message : 'Herausforderung konnte nicht zurückgezogen werden.'
      );
    } finally {
      setOpenBusyId(null);
    }
  };

  return (
    <div className="space-y-6 animate-fade-in">
      {/* Greeting */}
      <div>
        <h1 className="inline-flex items-center gap-1.5 text-2xl font-extrabold tracking-tight text-ink">
          <span>Hallo {player.name}</span>
          <ChampionCrown userId={player.id} name={player.name} />
        </h1>
        <p className="mt-1 text-sm text-ink-muted">
          Bereit für eine schnelle Solo-Runde oder ein neues Duell?
        </p>
      </div>

      {/* QuizCircle News */}
      <AppNewsCard
        playerId={player.id}
        items={newsItems}
        loading={loading}
      />

      {/* Highlights-Pinnwand */}
      <ActivityFeedCard
        playerId={player.id}
        items={feedItems}
        meta={feedMeta}
        loading={loading}
        onToggleVisibility={async (nextPublic) => {
          const updated = await api.updateActivityFeedVisibility(player.id, nextPublic);
          setFeedMeta((prev) => (prev ? { ...prev, my_is_public: updated } : prev));
          const refreshed = await api.getActivityFeed(player.id, 10).catch(() => null);
          if (refreshed) setFeedItems(refreshed);
        }}
      />

      {/* Aktive Umfragen / Voting */}
      <PollListCard polls={polls} busyPollId={busyPollId} onVote={handlePollVote} />

      {/* Offene Herausforderungen an alle */}
      <OpenChallengesCard
        challenges={openChallenges}
        busyId={openBusyId}
        error={openError}
        onCreateClick={() => {
          setCreateOpenError(null);
          setCreateOpenModal(true);
        }}
        onAccept={handleAcceptOpenChallenge}
        onCancel={handleCancelOpenChallenge}
      />

      {createOpenModal && (
        <CreateOpenChallengeModal
          topics={topics}
          busy={createOpenBusy}
          error={createOpenError}
          onClose={() => setCreateOpenModal(false)}
          onSubmit={handleCreateOpenChallenge}
        />
      )}

      {/* Unread Hearts Notification */}
      {unreadHeartsCount > 0 && latestUnreadHeart && (
        <button
          type="button"
          onClick={onOpenProfile}
          className="flex w-full items-start gap-3 rounded-2xl border border-rose-200 bg-rose-50 p-4 text-left text-xs text-rose-800 transition-colors hover:bg-rose-100/80"
        >
          <div className="mt-0.5 flex h-8 w-8 shrink-0 items-center justify-center rounded-xl bg-rose-500 text-white">
            <Heart className="h-4 w-4 fill-white" />
          </div>
          <div className="min-w-0 flex-1">
            <div className="flex flex-wrap items-center gap-1.5 text-sm font-bold text-rose-900">
              {unreadHeartsCount === 1 ? (
                <>
                  <span>{latestUnreadHeart.sender_name}</span>
                  <ChampionCrown name={latestUnreadHeart.sender_name} compact />
                  {isBotName(latestUnreadHeart.sender_name) && <BotBadge />}
                  <span>hat dir ein Herz geschickt ❤️</span>
                </>
              ) : (
                `Du hast ${unreadHeartsCount} neue Herzen erhalten ❤️`
              )}
            </div>
            <p className="mt-0.5 truncate leading-relaxed text-rose-700">
              {latestUnreadHeart.message
                ? `„${latestUnreadHeart.message}“`
                : unreadHeartsCount > 1
                ? `Zuletzt von ${latestUnreadHeart.sender_name} – tippe, um deine Herzen zu öffnen.`
                : 'Tippe hier, um deine Herzen-History anzusehen.'}
            </p>
          </div>
          <ArrowRight className="mt-2 h-4 w-4 shrink-0 text-rose-500" />
        </button>
      )}

      {/* Urgent 24h Duel Close Warnings */}
      {urgentWarnings.map((duel) => {
        const oppName =
          duel.close_announced_by_name ??
          (duel.challenger_id === player.id ? duel.opponent_name : duel.challenger_name);
        return (
          <Link
            key={duel.id}
            to="/duels"
            className="flex items-start gap-3 rounded-2xl border border-red-300 bg-wrong-soft p-4 text-xs text-wrong transition-colors hover:bg-red-100/80"
          >
            <BellRing className="mt-0.5 h-5 w-5 shrink-0" />
            <div className="flex-1">
              <div className="flex flex-wrap items-center gap-1.5 text-sm font-bold">
                <span>{oppName}</span>
                <ChampionCrown name={oppName} compact />
                {isBotName(oppName) && <BotBadge />}
                <span>hat den Abschluss eines Duells angekündigt!</span>
              </div>
              <p className="mt-0.5 leading-relaxed">
                Du hast bis <strong>{formatGermanDate(duel.close_deadline_at)}</strong> Zeit,
                deine Runden abzuschließen – sonst wird das Duell beendet und du verlierst
                deine in diesem Duell erspielten Punkte.
              </p>
            </div>
            <ArrowRight className="mt-1 h-4 w-4 shrink-0" />
          </Link>
        );
      })}

      {/* Pending Duel Invites */}
      {pendingInvites.length > 0 && (
        <Link
          to="/duels"
          className="flex items-start gap-3 rounded-2xl border border-amber-300/80 bg-amber-50 p-4 text-xs text-amber-900 transition-colors hover:bg-amber-100/80 dark:border-amber-500/45 dark:bg-amber-950/45 dark:text-amber-100 dark:hover:bg-amber-900/50"
        >
          <div className="mt-0.5 flex h-8 w-8 shrink-0 items-center justify-center rounded-xl bg-amber-500 text-white">
            <Swords className="h-4 w-4" />
          </div>
          <div className="min-w-0 flex-1">
            <div className="flex flex-wrap items-center gap-1.5 text-sm font-bold text-amber-900 dark:text-amber-100">
              {pendingInvites.length === 1 ? (
                <>
                  <span>{pendingInvites[0].challenger_name}</span>
                  <ChampionCrown
                    userId={pendingInvites[0].challenger_id}
                    name={pendingInvites[0].challenger_name}
                    compact
                  />
                  {isBotName(pendingInvites[0].challenger_name) && <BotBadge />}
                  <span>fordert dich zum Duell heraus!</span>
                </>
              ) : (
                `${pendingInvites.length} neue Duell-Herausforderungen`
              )}
            </div>
            <p className="mt-0.5 leading-relaxed text-amber-800 dark:text-amber-200/90">
              Tippe hier, um die Einladung anzunehmen oder abzulehnen.
            </p>
          </div>
          <ArrowRight className="mt-2 h-4 w-4 shrink-0 text-amber-700 dark:text-amber-300" />
        </Link>
      )}

      {/* Freundlicher Qu·Ci Hinweis ab 17:00 Uhr (wenn Tageschallenge noch offen) */}
      <QuciDailyReminder playerId={player.id} dailyStatus={dailyStatus} />

      {/* Tägliche Quiz-Challenge */}
      <Link
        to="/daily"
        className={`group flex items-start gap-3.5 rounded-2xl border p-4 shadow-sm transition-all sm:p-5 ${
          dailyStatus?.completed_today
            ? 'border-amber-400 bg-gradient-to-br from-amber-200 via-orange-200 to-amber-100 shadow-md shadow-amber-300/35 ring-1 ring-amber-400/50 hover:border-orange-500 hover:shadow-lg dark:border-amber-400/80 dark:from-amber-600/65 dark:via-orange-600/55 dark:to-rose-700/45 dark:shadow-black/40 dark:ring-amber-400/35'
            : 'border-orange-500 bg-gradient-to-br from-amber-300 via-orange-300 to-rose-200 shadow-md shadow-orange-400/40 ring-2 ring-amber-400/60 hover:border-orange-600 hover:shadow-lg hover:shadow-orange-400/50 dark:border-orange-400 dark:from-amber-600/85 dark:via-orange-600/80 dark:to-rose-700/70 dark:shadow-black/40 dark:ring-orange-400/40'
        }`}
      >
        <div
          className={`flex h-11 w-11 shrink-0 items-center justify-center rounded-xl text-white shadow-sm ${
            dailyStatus?.completed_today
              ? 'bg-emerald-500 shadow-md shadow-emerald-600/35'
              : 'bg-gradient-to-br from-orange-500 via-orange-600 to-red-500 shadow-md shadow-orange-600/40'
          }`}
        >
          {dailyStatus?.completed_today ? (
            <CalendarCheck2 className="h-5 w-5" />
          ) : (
            <Flame className="h-5 w-5" />
          )}
        </div>
        <div className="min-w-0 flex-1">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <h2 className="text-base font-extrabold text-orange-950 dark:text-white">
              Tägliche Quiz-Challenge
            </h2>
            <span
              className={`rounded-full px-2.5 py-0.5 text-[11px] font-bold tabular-nums shadow-sm ${
                dailyStatus?.completed_today
                  ? 'bg-emerald-600 text-white dark:bg-emerald-400 dark:text-emerald-950'
                  : 'bg-orange-600 text-white dark:bg-amber-300 dark:text-orange-950'
              }`}
            >
              Tag {dailyStatus?.current_streak ?? 0}/3
            </span>
          </div>
          <p className="mt-0.5 text-xs font-medium text-orange-950/90 dark:text-amber-50">
            {dailyStatus?.completed_today
              ? `Heute erledigt (${dailyStatus.today_correct ?? 0}/5 richtig • +${formatGermanNumber(
                  (dailyStatus.today_points ?? 0) + (dailyStatus.today_bonus ?? 0)
                )} P.)${(dailyStatus.today_bonus ?? 0) > 0 ? ' – +200 Bonus gesichert!' : ''}`
              : '5 gleiche Fragen für alle • 1.5× Punkte • +200 Bonus bei 3 Tagen in Folge!'}
          </p>
          {dailyStatus && (
            <div className="mt-1.5 inline-flex items-center gap-1 text-[11px] font-medium text-orange-950/85 dark:text-amber-100/95">
              <Users className="h-3 w-3 text-red-600 dark:text-amber-200" />
              <span>
                Schon {dailyStatus.participants_count}{' '}
                {dailyStatus.participants_count === 1 ? 'Spieler hat' : 'Spieler haben'} heute teilgenommen
              </span>
            </div>
          )}
        </div>
        <ArrowRight className="mt-3 h-4 w-4 shrink-0 text-orange-700 transition-transform group-hover:translate-x-0.5 group-hover:text-orange-900 dark:text-amber-200" />
      </Link>

      {/* Primary Mode Cards */}
      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
        <Link
          to="/solo"
          className="card group flex flex-col justify-between border-brand/25 bg-white p-5 transition-colors hover:border-brand hover:bg-brand-soft/15"
        >
          <div>
            <div className="mb-2.5 flex items-center gap-3">
              <div className="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-brand text-white">
                <Zap className="h-5 w-5" strokeWidth={2.2} />
              </div>
              <h2 className="text-lg font-bold text-ink">Solo</h2>
            </div>
            <p className="text-sm text-ink-muted">
              6 Fragen sofort ohne Wartezeit spielen. Gemischte Themen bringen 1.2× bzw. 1.5× Punkte!
            </p>
          </div>
          <div className="mt-4 inline-flex items-center gap-1.5 text-sm font-semibold text-brand">
            <span>Jetzt spielen</span>
            <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-0.5" />
          </div>
        </Link>

        <Link
          to="/duels"
          className="card group flex flex-col justify-between p-5 transition-colors hover:border-brand/50 hover:bg-brand-soft/15"
        >
          <div>
            <div className="mb-2.5 flex items-center justify-between gap-2">
              <div className="flex items-center gap-3">
                <div className="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl bg-brand text-white">
                  <Swords className="h-5 w-5" strokeWidth={2.1} />
                </div>
                <h2 className="text-lg font-bold text-ink">Duell (1:1)</h2>
              </div>
              {myTurns.length > 0 && (
                <span className="shrink-0 rounded-full bg-accent px-2.5 py-0.5 text-xs font-bold text-white">
                  {myTurns.length} offen
                </span>
              )}
            </div>
            <p className="text-sm text-ink-muted">
              Individuell (3×5), Rundreise (3×5 Standardthemen) oder Blitz-Duell (1×8). +25 Bonus für den Sieg.
            </p>
          </div>
          <div className="mt-4 inline-flex items-center gap-1.5 text-sm font-semibold text-brand">
            <span>Zu den Duellen</span>
            <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-0.5" />
          </div>
        </Link>
      </div>

      {/* Pending Duel Turns */}
      {myTurns.length > 0 && (
        <section className="space-y-2.5">
          <div className="flex items-center justify-between">
            <h3 className="text-sm font-bold uppercase tracking-wide text-ink-subtle">
              Du bist am Zug
            </h3>
            <Link to="/duels" className="text-xs font-semibold text-brand hover:underline">
              Alle ansehen
            </Link>
          </div>
          <div className="grid grid-cols-1 gap-2.5">
            {myTurns.slice(0, 3).map((duel) => {
              const isChallenger = duel.challenger_id === player.id;
              const isOpenWaiting = isChallenger && !duel.opponent_id;
              const opponentName = isOpenWaiting
                ? 'Offen für alle'
                : isChallenger
                ? duel.opponent_name
                : duel.challenger_name;
              const myScore = isChallenger ? duel.challenger_score : duel.opponent_score;
              const oppScore = isChallenger ? duel.opponent_score : duel.challenger_score;

              return (
                <Link
                  key={duel.id}
                  to="/duels"
                  className="card flex items-center justify-between gap-3 p-4 transition-colors hover:border-brand/40"
                >
                  <div className="flex items-center gap-3">
                    <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-brand-soft text-brand-dark">
                      <Clock className="h-4 w-4" />
                    </div>
                    <div>
                      <div className="flex flex-wrap items-center gap-1.5 text-sm font-bold text-ink">
                        <span>
                          {isOpenWaiting ? 'Offene Herausforderung' : `gegen ${opponentName}`}
                        </span>
                        {!isOpenWaiting && (
                          <ChampionCrown
                            userId={isChallenger ? duel.opponent_id : duel.challenger_id}
                            name={opponentName}
                            compact
                          />
                        )}
                        {!isOpenWaiting && isBotName(opponentName) && <BotBadge />}
                      </div>
                      <div className="text-xs text-ink-muted">
                        Runde {duel.current_round} von {duel.total_rounds ?? 4} •{' '}
                        {isOpenWaiting
                          ? 'Wartet auf Gegner'
                          : `Stand ${myScore} : ${oppScore}`}
                      </div>
                    </div>
                  </div>
                  <span className="btn-primary px-3 py-1.5 text-xs">Spielen</span>
                </Link>
              );
            })}
          </div>
        </section>
      )}

      {/* Daily Leaderboard Preview */}
      <section className="card p-5">
        <div className="mb-2.5 flex items-center justify-between">
          <div className="flex items-center gap-2">
            <Trophy className="h-5 w-5 text-ink-muted" />
            <h3 className="text-base font-bold text-ink">Heute</h3>
          </div>
          <Link to="/highscores" className="text-xs font-semibold text-brand hover:underline">
            Gesamtliste
          </Link>
        </div>

        {loading ? (
          <p className="py-4 text-center text-sm text-ink-subtle">Lade Highscores…</p>
        ) : dailyTop.length === 0 ? (
          <p className="py-4 text-center text-sm text-ink-muted">
            Heute wurden noch keine Punkte gesammelt. Starte die erste Runde!
          </p>
        ) : (
          <div className="divide-y divide-slate-100">
            {dailyTop.map((entry) => {
              const isMe = entry.user_id === player.id;
              const isLeader =
                entry.total_points > 0 && entry.total_points === dailyTop[0]?.total_points;
              return (
                <div
                  key={entry.user_id}
                  className="flex items-center justify-between gap-2.5 py-2.5 text-sm"
                >
                  <div className="flex min-w-0 flex-1 items-center gap-2.5">
                    <span
                      className={`flex h-7 w-7 shrink-0 items-center justify-center rounded-lg text-xs font-bold ${
                        isLeader
                          ? 'bg-amber-100 text-amber-800'
                          : 'bg-slate-100 text-ink-muted'
                      }`}
                    >
                      {isLeader ? 1 : entry.rank}
                    </span>
                    <PlayerAvatar
                      avatarKey={
                        isMe
                          ? player.avatar_key ?? getAvatarKey(entry.user_id, entry.player_name)
                          : getAvatarKey(entry.user_id, entry.player_name)
                      }
                      seed={entry.user_id || entry.player_name}
                      name={entry.player_name}
                      size={28}
                    />
                    <div className="flex min-w-0 flex-1 flex-col gap-0.5 sm:flex-row sm:items-center sm:gap-1.5">
                      <span
                        className={`truncate font-semibold leading-tight ${
                          isMe ? 'text-brand-dark' : 'text-ink'
                        }`}
                      >
                        {entry.player_name}
                        <ChampionCrown userId={entry.user_id} name={entry.player_name} compact />
                      </span>
                      <div className="flex flex-wrap items-center gap-1.5">
                        {isMe && (
                          <span className="shrink-0 text-[11px] font-normal leading-none text-ink-subtle sm:text-xs">
                            (Du)
                          </span>
                        )}
                        {(entry.hearts_count ?? 0) > 0 && (
                          <span
                            className="inline-flex shrink-0 items-center gap-0.5 text-[10px] font-semibold leading-none text-rose-500 tabular-nums sm:text-[11px]"
                            title={`${entry.hearts_count} erhaltene Herzen`}
                          >
                            <Heart className="h-2.5 w-2.5 fill-rose-500 text-rose-500 sm:h-3 sm:w-3" />
                            {entry.hearts_count}
                          </span>
                        )}
                        {isLeader && (
                          <span
                            className="inline-flex shrink-0 items-center gap-0.5 rounded-full border border-teal-200 bg-teal-50 px-1.5 py-0.5 text-[9px] font-bold leading-none text-brand-dark dark:border-teal-500/40 dark:bg-teal-950/60 dark:text-teal-300 sm:text-[10px]"
                            title={`Tagessieger erhält 1 Zeitjoker (+${APP_CONFIG.timeJokerBonusSec} Sek.)`}
                          >
                            <Timer className="h-2.5 w-2.5" />
                            <span>+1</span>
                          </span>
                        )}
                      </div>
                    </div>
                  </div>
                  <span className="shrink-0 font-bold tabular-nums text-ink">
                    {formatGermanNumber(entry.total_points)} P.
                  </span>
                </div>
              );
            })}
          </div>
        )}
      </section>

      {/* Question Inventory Stats */}
      {topics.length > 0 && (
        <section className="card p-5">
          <div className="mb-3 flex items-center justify-between gap-2">
            <div className="flex items-center gap-2">
              <Library className="h-5 w-5 text-brand" />
              <h3 className="text-base font-bold text-ink">Aktueller Fragenbestand</h3>
            </div>
            <span className="text-xs font-semibold text-ink-subtle tabular-nums">
              {topics.length} Kategorien
            </span>
          </div>

          <div className="grid grid-cols-2 gap-2.5 sm:grid-cols-4">
            <div className="rounded-xl border border-brand/25 bg-brand-soft/35 p-3 text-center">
              <div className="text-xl font-extrabold tabular-nums text-brand-dark">
                {formatGermanNumber(totalQuestionCount)}
              </div>
              <div className="mt-0.5 text-[11px] font-semibold text-ink-muted">Gesamt</div>
            </div>
            <div className="rounded-xl border border-slate-200 bg-slate-50 p-3 text-center">
              <div className="text-xl font-extrabold tabular-nums text-ink">
                {formatGermanNumber(standardQuestionCount)}
              </div>
              <div className="mt-0.5 text-[11px] font-semibold text-ink-muted">
                Standard ({standardTopics.length})
              </div>
            </div>
            <div className="rounded-xl border border-amber-200/80 bg-amber-50/70 p-3 text-center">
              <div className="text-xl font-extrabold tabular-nums text-amber-800">
                {formatGermanNumber(specialQuestionCount)}
              </div>
              <div className="mt-0.5 text-[11px] font-semibold text-amber-900/80">
                Spezial ({specialOnlyTopics.length})
              </div>
            </div>
            <div className="rounded-xl border border-sky-200 bg-sky-50/80 p-3 text-center">
              <div className="text-xl font-extrabold tabular-nums text-sky-800">
                {formatGermanNumber(kidsQuestionCount)}
              </div>
              <div className="mt-0.5 text-[11px] font-semibold text-sky-900/80">
                Kinder ({kidsTopics.length})
              </div>
            </div>
          </div>

          <p className="mt-3 text-xs leading-relaxed text-ink-muted">
            Der Fragenbestand wird ständig erweitert. Dank der Anti-Wiederholungsfunktion bekommst
            du im besten Fall nie zweimal dieselbe Frage.
          </p>
        </section>
      )}

      {onOpenFeedback && (
        <button
          type="button"
          onClick={onOpenFeedback}
          className="card flex w-full items-center justify-between gap-3 p-4 text-left transition-colors hover:border-brand/50"
        >
          <div className="flex items-center gap-3">
            <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-brand-soft text-brand-dark">
              <MessageSquarePlus className="h-4 w-4" />
            </div>
            <div>
              <div className="text-sm font-bold text-ink">
                Kontakt, Wunsch &amp; Verbesserung
              </div>
              <div className="text-xs text-ink-muted">
                Ideen, Kategorien, Fehler oder Datenschutzanfragen senden.
              </div>
              <div className="mt-0.5 text-[11px] text-ink-subtle">
                Kontakt: max. 3 Anfragen / 60 Min. · 10–900 Zeichen · Spam-geschützt
              </div>
            </div>
          </div>
          <ArrowRight className="h-4 w-4 shrink-0 text-ink-subtle" />
        </button>
      )}
    </div>
  );
};
