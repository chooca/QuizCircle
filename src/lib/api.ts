import { getSupabaseClient } from './supabase';
import { loadStoredPlayer } from './storage';
import type {
  ActivityFeedItem,
  ActivityFeedKind,
  ActivityFeedMeta,
  AppNewsItem,
  AppNewsSource,
  AdminQuestion,
  AdminSettings,
  AdminStats,
  AdminUser,
  AnswerOption,
  AnswerSubmissionResult,
  DifficultyKey,
  Duel,
  DuelFullReview,
  DuelModeKey,
  DuelReaction,
  DuelReactionKey,
  DuelRoundAnswer,
  DuelRoundStartPayload,
  FeedbackCategory,
  FeedbackItem,
  FeedbackPriority,
  FeedbackStatus,
  HeartsSummary,
  ImportQuestionDraft,
  InviteInfo,
  LeaderboardEntry,
  LeaderboardRpcPeriod,
  OpenChallengeItem,
  OptInUser,
  PeriodWinsStats,
  PlayerProfile,
  PointsHistoryItem,
  PointsHistorySummary,
  PollItem,
  PublicPlayer,
  QuizMode,
  QuizQuestion,
  ReferralPlayer,
  StreakInfo,
  BonusQuestionStats,
  UnseenPeriodAward,
  DuelStats,
  PlayerDifficultyStats,
  PlayerProfileInsights,
  DailyChallengeStatus,
  DailyChallengeStartPayload,
  DailyChallengeSubmitResult,
  DailyChallengeStats,
  TimeJokerInfo,
  UseSwapJokerResult,
  UseDoubleJokerResult,
  UseEliminateJokerResult,
  Topic,
} from '../types';

function notifyIfPlayerAuthInvalid(message?: string | null): void {
  if (!message) return;
  if (
    message.includes('Authentifizierung fehlgeschlagen') ||
    message.includes('Ungültiger Wiederherstellungscode')
  ) {
    window.dispatchEvent(new CustomEvent('qc:player-auth-invalid'));
  }
}

function handleError(error: { message: string } | null, fallback: string): never {
  notifyIfPlayerAuthInvalid(error?.message);
  throw new Error(error?.message || fallback);
}

function getAuthRecoveryCode(userId: string): string {
  const stored = loadStoredPlayer();
  if (!stored || stored.id !== userId) return '';
  return stored.recovery_code ?? '';
}

async function callAuthGateway<T>(body: Record<string, unknown>, fallbackMsg: string): Promise<T> {
  const { data, error } = await getSupabaseClient().functions.invoke('auth-gateway', {
    body,
  });
  if (error) {
    throw new Error(error.message || fallbackMsg);
  }
  return (data ?? {}) as T;
}

export const api = {
  // --- Zugang & Profil ---
  async verifyGroupCode(code: string): Promise<boolean> {
    const payload = await callAuthGateway<{ ok?: boolean; valid?: boolean; error?: string; locked?: boolean }>(
      { action: 'verify_group_code', code },
      'Zugangscode konnte nicht geprüft werden.'
    );
    if (payload.locked) {
      throw new Error(payload.error || 'Zu viele Fehlversuche. Bitte warte einen Moment.');
    }
    return Boolean(payload.valid);
  },

  async registerPlayer(
    groupCode: string,
    name: string,
    email?: string,
    emailOptIn?: boolean,
    invitedBy?: string | null
  ): Promise<PlayerProfile> {
    const payload = await callAuthGateway<PlayerProfile & { ok?: boolean; error?: string }>(
      {
        action: 'register_player',
        group_code: groupCode,
        name,
        email: email || null,
        email_opt_in: Boolean(emailOptIn),
        invited_by: invitedBy || null,
      },
      'Registrierung fehlgeschlagen.'
    );
    if (!payload || payload.ok === false) {
      throw new Error(payload?.error || 'Registrierung fehlgeschlagen.');
    }
    return payload as PlayerProfile;
  },

  async getInviteInfo(refUserId: string): Promise<InviteInfo | null> {
    const { data, error } = await getSupabaseClient().rpc('get_invite_info', {
      p_ref_user_id: refUserId,
    });
    if (error || !data) return null;
    return data as InviteInfo;
  },

  async getGroupCodeForInvite(userId: string, recoveryCode: string): Promise<string> {
    const { data, error } = await getSupabaseClient().rpc('get_group_code_for_invite', {
      p_user_id: userId,
      p_recovery_code: recoveryCode,
    });
    if (error) handleError(error, 'Gruppen-Zugangscode konnte nicht geladen werden.');
    return String(data ?? '');
  },

  async getMyReferrals(userId: string, recoveryCode: string): Promise<ReferralPlayer[]> {
    const { data, error } = await getSupabaseClient().rpc('get_my_referrals', {
      p_user_id: userId,
      p_recovery_code: recoveryCode,
    });
    if (error) handleError(error, 'Eingeladene Spieler konnten nicht geladen werden.');
    return (data ?? []) as ReferralPlayer[];
  },

  async touchPlayerActivity(userId: string): Promise<string | null> {
    const recoveryCode = loadStoredPlayer()?.id === userId ? loadStoredPlayer()?.recovery_code ?? '' : '';
    const { data, error } = await getSupabaseClient().rpc('touch_player_activity', {
      p_user_id: userId,
      p_recovery_code: recoveryCode,
    });
    if (error) {
      notifyIfPlayerAuthInvalid(error.message);
      return null;
    }
    if (!data) return null;
    return String(data);
  },

  async recoverPlayer(recoveryCode: string): Promise<PlayerProfile> {
    const payload = await callAuthGateway<PlayerProfile & { ok?: boolean; error?: string }>(
      { action: 'recover_player', recovery_code: recoveryCode },
      'Wiederherstellung fehlgeschlagen.'
    );
    if (!payload || payload.ok === false) {
      throw new Error(payload?.error || 'Wiederherstellung fehlgeschlagen.');
    }
    return payload as PlayerProfile;
  },

  async updatePlayerName(
    userId: string,
    recoveryCode: string,
    newName: string
  ): Promise<PlayerProfile> {
    const { data, error } = await getSupabaseClient().rpc('update_player_name', {
      p_user_id: userId,
      p_recovery_code: recoveryCode,
      p_new_name: newName,
    });
    if (error) handleError(error, 'Name konnte nicht geändert werden.');
    return data as PlayerProfile;
  },

  async getPlayerAvatars(): Promise<
    { user_id: string; player_name: string; avatar_key: string }[]
  > {
    const { data, error } = await getSupabaseClient().rpc('get_player_avatars');
    if (error) {
      return [];
    }
    return (data ?? []) as { user_id: string; player_name: string; avatar_key: string }[];
  },

  async getYearlyChampions(): Promise<
    { user_id: string; player_name: string; award_year: number }[]
  > {
    const { data, error } = await getSupabaseClient().rpc('get_yearly_champions');
    if (error) {
      return [];
    }
    return ((data ?? []) as { user_id: string; player_name: string; award_year: number }[]).map(
      (row) => ({
        user_id: row.user_id,
        player_name: row.player_name,
        award_year: Number(row.award_year),
      })
    );
  },

  async getCurrentWinnerBadges(): Promise<
    {
      user_id: string;
      player_name: string;
      badge_kind: 'yearly' | 'monthly' | 'weekly' | 'daily';
      period_label: string;
    }[]
  > {
    const { data, error } = await getSupabaseClient().rpc('get_current_winner_badges');
    if (error) {
      return [];
    }
    return (data ?? []) as {
      user_id: string;
      player_name: string;
      badge_kind: 'yearly' | 'monthly' | 'weekly' | 'daily';
      period_label: string;
    }[];
  },

  async updatePlayerAvatar(
    userId: string,
    recoveryCode: string,
    avatarKey: string | null
  ): Promise<PlayerProfile> {
    const { data, error } = await getSupabaseClient().rpc('update_player_avatar', {
      p_user_id: userId,
      p_recovery_code: recoveryCode,
      p_avatar_key: avatarKey,
    });
    if (error) handleError(error, 'Avatar konnte nicht gespeichert werden.');
    return data as PlayerProfile;
  },

  async updatePlayerEmail(
    userId: string,
    recoveryCode: string,
    email: string | null,
    emailOptIn: boolean
  ): Promise<PlayerProfile> {
    const { data, error } = await getSupabaseClient().rpc('update_player_email', {
      p_user_id: userId,
      p_recovery_code: recoveryCode,
      p_email: email && email.trim() ? email.trim() : null,
      p_email_opt_in: Boolean(email && email.trim() && emailOptIn),
    });
    if (error) handleError(error, 'E-Mail-Adresse konnte nicht aktualisiert werden.');
    return data as PlayerProfile;
  },

  async deleteMyAccount(
    userId: string,
    recoveryCode: string
  ): Promise<{
    deleted_points: number;
    deleted_hearts: number;
    deleted_pending_duels: number;
    aborted_active_duels: number;
  }> {
    const { data, error } = await getSupabaseClient().rpc('delete_my_account', {
      p_user_id: userId,
      p_recovery_code: recoveryCode,
    });
    if (error) handleError(error, 'Account konnte nicht gelöscht werden.');
    return data as {
      deleted_points: number;
      deleted_hearts: number;
      deleted_pending_duels: number;
      aborted_active_duels: number;
    };
  },

  async listPlayersPublic(): Promise<PublicPlayer[]> {
    const { data, error } = await getSupabaseClient().rpc('list_players_public');
    if (error) handleError(error, 'Spielerliste konnte nicht geladen werden.');
    return (data ?? []) as PublicPlayer[];
  },

  async getTopics(): Promise<Topic[]> {
    const { data, error } = await getSupabaseClient().rpc('get_topics');
    if (error) handleError(error, 'Themen konnten nicht geladen werden.');
    return ((data ?? []) as Topic[]).map((t) => ({
      ...t,
      question_count: Number(t.question_count ?? 0),
    }));
  },

  // --- Solo & Anti-Wiederholung ---
  async getUnplayedQuestions(
    userId: string,
    topicId: string | null,
    limit: number,
    difficulty: DifficultyKey | null = null,
    topicIds: string[] | null = null
  ): Promise<{ questions: QuizQuestion[]; pool_reset: boolean }> {
    const { data, error } = await getSupabaseClient().rpc('get_unplayed_questions', {
      p_user_id: userId,
      p_topic_id: topicId,
      p_limit: limit,
      p_difficulty: difficulty,
      p_topic_ids: topicIds && topicIds.length > 0 ? topicIds : null,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Fragen konnten nicht geladen werden.');
    const payload = data as { questions?: QuizQuestion[]; pool_reset?: boolean };
    return {
      questions: payload?.questions ?? [],
      pool_reset: Boolean(payload?.pool_reset),
    };
  },

  async submitAnswer(
    userId: string,
    questionId: string,
    selectedOption: AnswerOption | null,
    elapsedMs: number,
    mode: QuizMode,
    topicId: string | null,
    mixedDifficulty = false
  ): Promise<AnswerSubmissionResult> {
    const { data, error } = await getSupabaseClient().rpc('submit_answer', {
      p_user_id: userId,
      p_question_id: questionId,
      p_selected_option: selectedOption ?? '',
      p_elapsed_ms: elapsedMs,
      p_mode: mode,
      p_topic_id: topicId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_mixed_difficulty: mixedDifficulty,
    });
    if (error) handleError(error, 'Antwort konnte nicht gewertet werden.');
    return data as AnswerSubmissionResult;
  },

  async getMyStreak(userId: string): Promise<StreakInfo> {
    const { data, error } = await getSupabaseClient().rpc('get_my_streak', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Streak-Status konnte nicht geladen werden.');
    const payload = (data ?? {}) as Partial<StreakInfo>;
    return {
      current_streak: Number(payload.current_streak ?? 0),
      progress_in_block: Number(payload.progress_in_block ?? 0),
      block_points: Number(payload.block_points ?? 0),
      best_streak: Number(payload.best_streak ?? 0),
      total_streaks: Number(payload.total_streaks ?? 0),
    };
  },

  async getMyDuelStats(userId: string): Promise<DuelStats> {
    const { data, error } = await getSupabaseClient().rpc('get_my_duel_stats', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Duell-Statistik konnte nicht geladen werden.');
    const payload = (data ?? {}) as Partial<DuelStats>;
    return {
      played: Number(payload.played ?? 0),
      won: Number(payload.won ?? 0),
      lost: Number(payload.lost ?? 0),
      drawn: Number(payload.drawn ?? 0),
      win_rate: Number(payload.win_rate ?? 0),
    };
  },

  async getMyDifficultyStats(userId: string): Promise<PlayerDifficultyStats> {
    const { data, error } = await getSupabaseClient().rpc('get_my_difficulty_stats', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Fragen-Statistik konnte nicht geladen werden.');
    const payload = (data ?? {}) as Partial<PlayerDifficultyStats>;
    const toBucket = (b?: Partial<{ answered: number; correct: number; accuracy: number }>) => ({
      answered: Number(b?.answered ?? 0),
      correct: Number(b?.correct ?? 0),
      accuracy: Number(b?.accuracy ?? 0),
    });
    return {
      easy: toBucket(payload.easy),
      medium: toBucket(payload.medium),
      hard: toBucket(payload.hard),
      total_answered: Number(payload.total_answered ?? 0),
      total_correct: Number(payload.total_correct ?? 0),
      total_accuracy: Number(payload.total_accuracy ?? 0),
    };
  },

  async getMyProfileInsights(userId: string): Promise<PlayerProfileInsights> {
    const { data, error } = await getSupabaseClient().rpc('get_my_profile_insights', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Profil-Insights konnten nicht geladen werden.');
    const payload = (data ?? {}) as Partial<PlayerProfileInsights>;
    return {
      favorite_topics: Array.isArray(payload.favorite_topics) ? payload.favorite_topics : [],
      strengths: Array.isArray(payload.strengths) ? payload.strengths : [],
      weaknesses: Array.isArray(payload.weaknesses) ? payload.weaknesses : [],
      timed_answers_count: Number(payload.timed_answers_count ?? 0),
      avg_response_ms:
        payload.avg_response_ms === null || payload.avg_response_ms === undefined
          ? null
          : Number(payload.avg_response_ms),
      fastest_correct_ms:
        payload.fastest_correct_ms === null || payload.fastest_correct_ms === undefined
          ? null
          : Number(payload.fastest_correct_ms),
    };
  },

  async lockQuestionAnswer(
    userId: string,
    questionId: string,
    selectedOption: AnswerOption | null,
    duelId: string | null = null
  ): Promise<{ locked: boolean; already_locked: boolean; selected_option: string; elapsed_ms: number }> {
    const { data, error } = await getSupabaseClient().rpc('lock_question_answer', {
      p_user_id: userId,
      p_question_id: questionId,
      p_selected_option: selectedOption ?? '',
      p_recovery_code: getAuthRecoveryCode(userId),
      p_duel_id: duelId,
    });
    if (error) handleError(error, 'Antwort konnte nicht serverseitig gespeichert werden.');
    const payload = (data ?? {}) as {
      locked?: boolean;
      already_locked?: boolean;
      selected_option?: string;
      elapsed_ms?: number;
    };
    return {
      locked: Boolean(payload.locked),
      already_locked: Boolean(payload.already_locked),
      selected_option: String(payload.selected_option ?? ''),
      elapsed_ms: Number(payload.elapsed_ms ?? 45000),
    };
  },

  // --- Tägliche Quiz-Challenge ---
  async getDailyChallengeStatus(userId: string): Promise<DailyChallengeStatus> {
    const { data, error } = await getSupabaseClient().rpc('get_daily_challenge_status', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Status der täglichen Challenge konnte nicht geladen werden.');
    const payload = (data ?? {}) as Partial<DailyChallengeStatus>;
    return {
      challenge_date: String(payload.challenge_date ?? ''),
      completed_today: Boolean(payload.completed_today),
      current_streak: Number(payload.current_streak ?? 0),
      participants_count: Number(payload.participants_count ?? 0),
      today_correct:
        payload.today_correct === null || payload.today_correct === undefined
          ? null
          : Number(payload.today_correct),
      today_points:
        payload.today_points === null || payload.today_points === undefined
          ? null
          : Number(payload.today_points),
      today_bonus:
        payload.today_bonus === null || payload.today_bonus === undefined
          ? null
          : Number(payload.today_bonus),
      today_streak_day:
        payload.today_streak_day === null || payload.today_streak_day === undefined
          ? null
          : Number(payload.today_streak_day),
    };
  },

  async startDailyChallenge(userId: string): Promise<DailyChallengeStartPayload> {
    const { data, error } = await getSupabaseClient().rpc('start_daily_challenge', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Tägliche Challenge konnte nicht gestartet werden.');
    return data as DailyChallengeStartPayload;
  },

  async submitDailyChallenge(
    userId: string,
    answers: { question_id: string; selected_option: AnswerOption | null; elapsed_ms: number }[]
  ): Promise<DailyChallengeSubmitResult> {
    const { data, error } = await getSupabaseClient().rpc('submit_daily_challenge', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_answers: answers,
    });
    if (error) handleError(error, 'Tägliche Challenge konnte nicht gespeichert werden.');
    return data as DailyChallengeSubmitResult;
  },

  async getMyDailyChallengeStats(userId: string): Promise<DailyChallengeStats> {
    const { data, error } = await getSupabaseClient().rpc('get_my_daily_challenge_stats', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Challenge-Statistik konnte nicht geladen werden.');
    const payload = (data ?? {}) as Partial<DailyChallengeStats>;
    return {
      participations: Number(payload.participations ?? 0),
      completed_streaks: Number(payload.completed_streaks ?? 0),
      total_bonus_points: Number(payload.total_bonus_points ?? 0),
      total_correct: Number(payload.total_correct ?? 0),
      current_streak: Number(payload.current_streak ?? 0),
    };
  },

  // --- Highscores & Saisons ---
  async getSeasonInfo(): Promise<{ season_started_at: string | null; season_name: string | null }> {
    const { data, error } = await getSupabaseClient().rpc('get_season_info');
    if (error) handleError(error, 'Saison-Informationen konnten nicht geladen werden.');
    const payload = (data ?? {}) as { season_started_at?: string | null; season_name?: string | null };
    return {
      season_started_at: payload.season_started_at ?? null,
      season_name: payload.season_name ?? null,
    };
  },

  async getLeaderboard(period: LeaderboardRpcPeriod, allSeasons = false): Promise<LeaderboardEntry[]> {
    const { data, error } = await getSupabaseClient().rpc('get_leaderboard', {
      p_period: period,
      p_all_seasons: allSeasons,
    });
    if (error) handleError(error, 'Highscore-Liste konnte nicht geladen werden.');
    return ((data ?? []) as LeaderboardEntry[]).map((row) => ({
      ...row,
      rank: Number(row.rank),
      total_points: Number(row.total_points),
      answered_count: Number(row.answered_count),
      correct_count: Number(row.correct_count),
      accuracy: Number(row.accuracy),
      hearts_count: Number(row.hearts_count ?? 0),
    }));
  },

  async adminStartNewSeason(
    adminPassword: string,
    seasonName?: string
  ): Promise<{ season_started_at: string; season_name: string }> {
    const { data, error } = await getSupabaseClient().rpc('admin_start_new_season', {
      p_admin_password: adminPassword,
      p_season_name: seasonName?.trim() || null,
    });
    if (error) handleError(error, 'Neue Saison konnte nicht gestartet werden.');
    return data as { season_started_at: string; season_name: string };
  },

  async adminResetSeasonFilter(adminPassword: string): Promise<void> {
    const { error } = await getSupabaseClient().rpc('admin_reset_season_filter', {
      p_admin_password: adminPassword,
    });
    if (error) handleError(error, 'Saison-Filter konnte nicht aufgehoben werden.');
  },

  async adminHardReset(
    adminPassword: string,
    deleteActiveDuels = false,
    resetQuestionHistory = false
  ): Promise<{ deleted_scores: number; deleted_duels: number; deleted_history: number }> {
    const { data, error } = await getSupabaseClient().rpc('admin_hard_reset', {
      p_admin_password: adminPassword,
      p_delete_active_duels: deleteActiveDuels,
      p_reset_question_history: resetQuestionHistory,
    });
    if (error) handleError(error, 'Punkte-Reset konnte nicht durchgeführt werden.');
    return data as { deleted_scores: number; deleted_duels: number; deleted_history: number };
  },

  // --- Duelle (1 vs. 1) ---
  async createDuel(
    challengerId: string,
    opponentId: string,
    duelMode: DuelModeKey = 'custom',
    totalRounds = 3,
    questionsPerRound = 5,
    difficulty: DifficultyKey | null = null
  ): Promise<void> {
    const { error } = await getSupabaseClient().rpc('create_duel', {
      p_challenger_id: challengerId,
      p_opponent_id: opponentId,
      p_duel_mode: duelMode,
      p_total_rounds: totalRounds,
      p_questions_per_round: questionsPerRound,
      p_difficulty: difficulty,
      p_recovery_code: getAuthRecoveryCode(challengerId),
    });
    if (error) handleError(error, 'Duell konnte nicht gestartet werden.');
  },

  async acceptDuel(duelId: string, userId: string): Promise<void> {
    const { error } = await getSupabaseClient().rpc('accept_duel', {
      p_duel_id: duelId,
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Duell konnte nicht angenommen werden.');
  },

  async withdrawDuel(duelId: string, userId: string): Promise<void> {
    const { error } = await getSupabaseClient().rpc('withdraw_duel', {
      p_duel_id: duelId,
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Herausforderung konnte nicht zurückgezogen werden.');
  },

  async forfeitDuel(
    duelId: string,
    userId: string
  ): Promise<{ duel_id: string; status: string; forfeited_by: string; lost_points: number }> {
    const { data, error } = await getSupabaseClient().rpc('forfeit_duel', {
      p_duel_id: duelId,
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Duell konnte nicht aufgegeben werden.');
    return data as { duel_id: string; status: string; forfeited_by: string; lost_points: number };
  },

  async announceDuelClose(
    duelId: string,
    userId: string
  ): Promise<{
    duel_id: string;
    close_announced_at: string;
    close_announced_by: string;
    close_deadline_at: string;
  }> {
    const { data, error } = await getSupabaseClient().rpc('announce_duel_close', {
      p_duel_id: duelId,
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Abschluss konnte nicht angekündigt werden.');
    return data as {
      duel_id: string;
      close_announced_at: string;
      close_announced_by: string;
      close_deadline_at: string;
    };
  },

  async listUserDuels(userId: string): Promise<Duel[]> {
    const { data, error } = await getSupabaseClient().rpc('list_user_duels', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Duelle konnten nicht geladen werden.');
    return (data ?? []) as Duel[];
  },

  async startDuelRound(
    duelId: string,
    userId: string,
    topicId: string | null,
    topicIds: string[] | null = null
  ): Promise<DuelRoundStartPayload> {
    const { data, error } = await getSupabaseClient().rpc('start_duel_round', {
      p_duel_id: duelId,
      p_user_id: userId,
      p_topic_id: topicId,
      p_topic_ids: topicIds && topicIds.length > 0 ? topicIds : null,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Duellrunde konnte nicht gestartet werden.');
    return data as DuelRoundStartPayload;
  },

  async getDuelFullReview(duelId: string, userId: string): Promise<DuelFullReview> {
    const { data, error } = await getSupabaseClient().rpc('get_duel_full_review', {
      p_duel_id: duelId,
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Gesamt-Review des Duells konnte nicht geladen werden.');
    return data as DuelFullReview;
  },

  async submitDuelRound(
    duelId: string,
    userId: string,
    roundNumber: number,
    answers: { question_id: string; selected_option: AnswerOption | null; elapsed_ms: number }[]
  ): Promise<{
    round_points: number;
    results: DuelRoundAnswer[];
    status: 'active' | 'completed';
    winner_id: string | null;
    challenger_score: number;
    opponent_score: number;
    next_round: number | null;
    opponent_done: boolean;
    streak_eligible?: boolean;
    streak_bonus_total?: number;
    streak_current?: number;
    streak_progress?: number;
    streak_best?: number;
    streak_count?: number;
  }> {
    const { data, error } = await getSupabaseClient().rpc('submit_duel_round', {
      p_duel_id: duelId,
      p_user_id: userId,
      p_round_number: roundNumber,
      p_answers: answers,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Duellrunde konnte nicht gespeichert werden.');
    return data as {
      round_points: number;
      results: DuelRoundAnswer[];
      status: 'active' | 'completed';
      winner_id: string | null;
      challenger_score: number;
      opponent_score: number;
      next_round: number | null;
      opponent_done: boolean;
      streak_eligible?: boolean;
      streak_bonus_total?: number;
      streak_current?: number;
      streak_progress?: number;
      streak_best?: number;
      streak_count?: number;
    };
  },

  async markQuestionIssued(
    userId: string,
    questionId: string,
    duelId: string | null,
    mode: QuizMode
  ): Promise<void> {
    await getSupabaseClient().rpc('mark_question_issued', {
      p_user_id: userId,
      p_question_id: questionId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_duel_id: duelId,
      p_mode: mode,
    });
  },

  async getMyJokers(userId: string): Promise<TimeJokerInfo> {
    const { data, error } = await getSupabaseClient().rpc('get_my_jokers', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Joker konnten nicht geladen werden.');
    const payload = (data ?? {}) as Partial<TimeJokerInfo>;
    return {
      time_jokers: Number(payload.time_jokers ?? 0),
      max_jokers: Number(payload.max_jokers ?? payload.max_time_jokers ?? 5),
      max_time_jokers: Number(payload.max_time_jokers ?? payload.max_jokers ?? 5),
      bonus_seconds: Number(payload.bonus_seconds ?? 20),
      swap_jokers: Number(payload.swap_jokers ?? 0),
      max_swap_jokers: Number(payload.max_swap_jokers ?? 3),
      double_jokers: Number(payload.double_jokers ?? 0),
      max_double_jokers: Number(payload.max_double_jokers ?? 2),
      is_yearly_champion: Boolean(payload.is_yearly_champion),
      champion_year:
        payload.champion_year === null || payload.champion_year === undefined
          ? null
          : Number(payload.champion_year),
      eliminate_jokers: Number(payload.eliminate_jokers ?? 0),
      max_eliminate_jokers: Number(payload.max_eliminate_jokers ?? 1),
      eliminate_used_this_week: Boolean(payload.eliminate_used_this_week),
      total_daily_wins: Number(payload.total_daily_wins ?? 0),
      total_weekly_wins: Number(payload.total_weekly_wins ?? 0),
      total_monthly_wins: Number(payload.total_monthly_wins ?? 0),
      total_yearly_wins: Number(payload.total_yearly_wins ?? 0),
      recent_win_dates: Array.isArray(payload.recent_win_dates) ? payload.recent_win_dates : [],
    };
  },

  async getMyTimeJokers(userId: string): Promise<TimeJokerInfo> {
    return this.getMyJokers(userId);
  },

  async getMyPeriodWins(userId: string): Promise<PeriodWinsStats> {
    const { data, error } = await getSupabaseClient().rpc('get_my_period_wins', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Siege konnten nicht geladen werden.');
    const payload = (data ?? {}) as Partial<PeriodWinsStats>;
    const dailyWins = Number(payload.daily_wins ?? 0);
    const weeklyWins = Number(payload.weekly_wins ?? 0);
    const monthlyWins = Number(payload.monthly_wins ?? 0);
    const yearlyWins = Number(payload.yearly_wins ?? 0);
    return {
      daily_wins: dailyWins,
      weekly_wins: weeklyWins,
      monthly_wins: monthlyWins,
      yearly_wins: yearlyWins,
      total_wins: Number(payload.total_wins ?? dailyWins + weeklyWins + monthlyWins + yearlyWins),
    };
  },

  async getUnseenPeriodAwards(userId: string): Promise<UnseenPeriodAward[]> {
    const { data, error } = await getSupabaseClient().rpc('get_unseen_period_awards', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Auszeichnungen konnten nicht geladen werden.');
    return Array.isArray(data) ? (data as UnseenPeriodAward[]) : [];
  },

  async markPeriodAwardsSeen(
    userId: string,
    awards: Pick<UnseenPeriodAward, 'kind' | 'period_key'>[]
  ): Promise<void> {
    if (awards.length === 0) return;
    const { error } = await getSupabaseClient().rpc('mark_period_awards_seen', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_awards: awards.map((a) => ({ kind: a.kind, period_key: a.period_key })),
    });
    if (error) handleError(error, 'Auszeichnung konnte nicht bestätigt werden.');
  },

  async getMyPointsHistory(userId: string, days = 7): Promise<PointsHistorySummary> {
    const { data, error } = await getSupabaseClient().rpc('get_my_points_history', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_days: days,
    });
    if (error) handleError(error, 'Punkte-Verlauf konnte nicht geladen werden.');
    const payload = (data ?? {}) as Partial<PointsHistorySummary>;
    const rawItems = Array.isArray(payload.items) ? (payload.items as PointsHistoryItem[]) : [];
    return {
      days: Number(payload.days ?? days),
      total_points: Number(payload.total_points ?? 0),
      items: rawItems.map((item) => ({
        day: String(item.day),
        kind: item.kind,
        points: Number(item.points ?? 0),
        questions_count: Number(item.questions_count ?? 0),
        correct_count: Number(item.correct_count ?? 0),
        topic_name: item.topic_name ?? null,
        opponent_name: item.opponent_name ?? null,
        last_earned_at: String(item.last_earned_at),
      })),
    };
  },

  async useTimeJoker(
    userId: string,
    questionId: string,
    duelId: string | null,
    mode: QuizMode
  ): Promise<{
    success: boolean;
    bonus_seconds: number;
    time_jokers_left: number;
    max_jokers: number;
  }> {
    const { data, error } = await getSupabaseClient().rpc('use_time_joker', {
      p_user_id: userId,
      p_question_id: questionId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_duel_id: duelId,
      p_mode: mode,
    });
    if (error) handleError(error, 'Zeitjoker konnte nicht eingesetzt werden.');
    const payload = (data ?? {}) as {
      success?: boolean;
      bonus_seconds?: number;
      time_jokers_left?: number;
      max_jokers?: number;
    };
    return {
      success: Boolean(payload.success),
      bonus_seconds: Number(payload.bonus_seconds ?? 20),
      time_jokers_left: Number(payload.time_jokers_left ?? 0),
      max_jokers: Number(payload.max_jokers ?? 5),
    };
  },

  async useSwapJoker(
    userId: string,
    questionId: string,
    duelId: string | null,
    mode: QuizMode,
    excludeIds: string[] = []
  ): Promise<UseSwapJokerResult> {
    const { data, error } = await getSupabaseClient().rpc('use_swap_joker', {
      p_user_id: userId,
      p_question_id: questionId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_duel_id: duelId,
      p_mode: mode,
      p_exclude_ids: excludeIds,
    });
    if (error) handleError(error, 'Tauschjoker konnte nicht eingesetzt werden.');
    const payload = (data ?? {}) as Partial<UseSwapJokerResult>;
    if (!payload.question) {
      throw new Error('Ersatzfrage konnte nicht geladen werden.');
    }
    return {
      success: Boolean(payload.success),
      swap_jokers_left: Number(payload.swap_jokers_left ?? 0),
      max_swap_jokers: Number(payload.max_swap_jokers ?? 3),
      bonus_forfeited: Boolean(payload.bonus_forfeited),
      question: payload.question,
    };
  },

  async getDailyBonusCandidate(
    userId: string,
    excludeIds: string[] = []
  ): Promise<{ available: boolean; question: QuizQuestion | null }> {
    const { data, error } = await getSupabaseClient().rpc('get_daily_bonus_candidate', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_exclude_ids: excludeIds,
    });
    if (error) handleError(error, 'Bonus-Frage konnte nicht geladen werden.');
    const payload = (data ?? {}) as { available?: boolean; question?: QuizQuestion | null };
    return {
      available: Boolean(payload.available),
      question: payload.question ?? null,
    };
  },

  async claimDailyBonusQuestion(
    userId: string,
    questionId: string
  ): Promise<{ claimed: boolean; already_claimed: boolean; status: string }> {
    const { data, error } = await getSupabaseClient().rpc('claim_daily_bonus_question', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_question_id: questionId,
    });
    if (error) handleError(error, 'Bonus-Frage konnte nicht registriert werden.');
    const payload = (data ?? {}) as {
      claimed?: boolean;
      already_claimed?: boolean;
      status?: string;
    };
    return {
      claimed: Boolean(payload.claimed),
      already_claimed: Boolean(payload.already_claimed),
      status: payload.status ?? 'shown',
    };
  },

  async getMyBonusQuestionStats(userId: string): Promise<BonusQuestionStats> {
    const { data, error } = await getSupabaseClient().rpc('get_my_bonus_question_stats', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Bonus-Statistik konnte nicht geladen werden.');
    const payload = (data ?? {}) as Partial<BonusQuestionStats>;
    return {
      total: Number(payload.total ?? 0),
      correct: Number(payload.correct ?? 0),
      wrong: Number(payload.wrong ?? 0),
      swapped: Number(payload.swapped ?? 0),
      played_today: Boolean(payload.played_today),
    };
  },

  async useDoubleJoker(
    userId: string,
    questionId: string,
    duelId: string | null,
    mode: QuizMode
  ): Promise<UseDoubleJokerResult> {
    const { data, error } = await getSupabaseClient().rpc('use_double_joker', {
      p_user_id: userId,
      p_question_id: questionId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_duel_id: duelId,
      p_mode: mode,
    });
    if (error) handleError(error, 'Doppelnjoker konnte nicht eingesetzt werden.');
    const payload = (data ?? {}) as Partial<UseDoubleJokerResult>;
    return {
      success: Boolean(payload.success),
      double_jokers_left: Number(payload.double_jokers_left ?? 0),
      max_double_jokers: Number(payload.max_double_jokers ?? 2),
    };
  },

  async useEliminateJoker(
    userId: string,
    questionId: string,
    duelId: string | null,
    mode: QuizMode
  ): Promise<UseEliminateJokerResult> {
    const { data, error } = await getSupabaseClient().rpc('use_eliminate_joker', {
      p_user_id: userId,
      p_question_id: questionId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_duel_id: duelId,
      p_mode: mode,
    });
    if (error) handleError(error, 'Ausschlussjoker konnte nicht eingesetzt werden.');
    const payload = (data ?? {}) as Partial<UseEliminateJokerResult>;
    return {
      success: Boolean(payload.success),
      eliminated_option: (payload.eliminated_option ?? 'A') as AnswerOption,
      eliminate_jokers_left: Number(payload.eliminate_jokers_left ?? 0),
      max_eliminate_jokers: Number(payload.max_eliminate_jokers ?? 1),
    };
  },

  // --- Admin ---
  async adminLogin(password: string): Promise<string> {
    const payload = await callAuthGateway<{ ok?: boolean; session_token?: string; error?: string }>(
      { action: 'admin_login', password },
      'Admin-Anmeldung fehlgeschlagen.'
    );
    if (!payload || payload.ok !== true || !payload.session_token) {
      throw new Error(payload?.error || 'Das Admin-Passwort ist nicht korrekt.');
    }
    return payload.session_token;
  },

  async adminLogout(sessionToken: string): Promise<void> {
    if (!sessionToken) return;
    await getSupabaseClient().rpc('admin_logout', {
      p_session_token: sessionToken,
    });
  },

  async verifyAdminPassword(password: string): Promise<boolean> {
    const { data, error } = await getSupabaseClient().rpc('verify_admin_password', {
      p_password: password,
    });
    if (error) handleError(error, 'Admin-Prüfung fehlgeschlagen.');
    return Boolean(data);
  },

  async adminGetSettings(password: string): Promise<AdminSettings> {
    const { data, error } = await getSupabaseClient().rpc('admin_get_settings', {
      p_admin_password: password,
    });
    if (error) handleError(error, 'Admin-Einstellungen konnten nicht geladen werden.');
    const payload = data as AdminSettings;
    return {
      ...payload,
      bot_enabled: payload.bot_enabled ?? true,
      topics: (payload.topics ?? []).map((t) => ({
        ...t,
        question_count: Number(t.question_count ?? 0),
      })),
    };
  },

  async adminSetBotEnabled(password: string, enabled: boolean): Promise<boolean> {
    const { data, error } = await getSupabaseClient().rpc('admin_set_bot_enabled', {
      p_admin_password: password,
      p_enabled: enabled,
    });
    if (error) handleError(error, 'Bot-Status konnte nicht aktualisiert werden.');
    return Boolean(data);
  },

  async adminGetStats(password: string): Promise<AdminStats> {
    const { data, error } = await getSupabaseClient().rpc('admin_get_stats', {
      p_admin_password: password,
    });
    if (error) handleError(error, 'Statistiken konnten nicht geladen werden.');
    return data as AdminStats;
  },

  async adminUpdateGroupCode(password: string, newCode: string): Promise<boolean> {
    const { data, error } = await getSupabaseClient().rpc('admin_update_group_code', {
      p_admin_password: password,
      p_new_code: newCode,
    });
    if (error) handleError(error, 'Zugangscode konnte nicht aktualisiert werden.');
    return Boolean(data);
  },

  async adminListQuestions(password: string): Promise<AdminQuestion[]> {
    const { data, error } = await getSupabaseClient().rpc('admin_list_questions', {
      p_admin_password: password,
    });
    if (error) handleError(error, 'Fragen konnten nicht geladen werden.');
    return (data ?? []) as AdminQuestion[];
  },

  async adminUpsertQuestion(
    password: string,
    payload: {
      id?: string;
      topic_id?: string | null;
      topic_name?: string;
      question_text: string;
      option_a: string;
      option_b: string;
      option_c: string;
      option_d: string;
      correct_option: AnswerOption;
      difficulty: 'easy' | 'medium' | 'hard';
      explanation?: string;
    }
  ): Promise<void> {
    const { error } = await getSupabaseClient().rpc('admin_upsert_question', {
      p_admin_password: password,
      p_payload: payload,
    });
    if (error) handleError(error, 'Frage konnte nicht gespeichert werden.');
  },

  async adminDeleteQuestion(password: string, questionId: string): Promise<void> {
    const { error } = await getSupabaseClient().rpc('admin_delete_question', {
      p_admin_password: password,
      p_question_id: questionId,
    });
    if (error) handleError(error, 'Frage konnte nicht gelöscht werden.');
  },

  async adminToggleTopic(password: string, topicId: string, isActive: boolean): Promise<void> {
    const { error } = await getSupabaseClient().rpc('admin_toggle_topic', {
      p_admin_password: password,
      p_topic_id: topicId,
      p_is_active: isActive,
    });
    if (error) handleError(error, 'Thema konnte nicht aktualisiert werden.');
  },

  async adminBulkImportQuestions(
    password: string,
    items: ImportQuestionDraft[]
  ): Promise<{ inserted: number; skipped: number }> {
    const { data, error } = await getSupabaseClient().rpc('admin_bulk_import_questions', {
      p_admin_password: password,
      p_items: items,
    });
    if (error) handleError(error, 'Bulk-Import fehlgeschlagen.');
    return data as { inserted: number; skipped: number };
  },

  async adminListOptInUsers(password: string): Promise<OptInUser[]> {
    const { data, error } = await getSupabaseClient().rpc('admin_list_opt_in_users', {
      p_admin_password: password,
    });
    if (error) handleError(error, 'Spielerliste konnte nicht geladen werden.');
    return (data ?? []) as OptInUser[];
  },

  async adminListUsers(password: string): Promise<AdminUser[]> {
    const { data, error } = await getSupabaseClient().rpc('admin_list_users', {
      p_admin_password: password,
    });
    if (error) handleError(error, 'Spielerzugänge konnten nicht geladen werden.');
    return ((data ?? []) as AdminUser[]).map((u) => ({
      ...u,
      total_points: Number(u.total_points ?? 0),
      answered_count: Number(u.answered_count ?? 0),
      invited_count: Number(u.invited_count ?? 0),
    }));
  },

  async adminRegenerateRecoveryCode(password: string, userId: string): Promise<AdminUser> {
    const { data, error } = await getSupabaseClient().rpc('admin_regenerate_recovery_code', {
      p_admin_password: password,
      p_user_id: userId,
    });
    if (error) handleError(error, 'Wiederherstellungscode konnte nicht neu erzeugt werden.');
    return data as AdminUser;
  },

  async adminUpdateUserAccess(
    password: string,
    userId: string,
    payload: { name: string; email?: string; email_opt_in: boolean }
  ): Promise<AdminUser> {
    const { data, error } = await getSupabaseClient().rpc('admin_update_user_access', {
      p_admin_password: password,
      p_user_id: userId,
      p_name: payload.name,
      p_email: payload.email?.trim() || null,
      p_email_opt_in: payload.email_opt_in,
    });
    if (error) handleError(error, 'Spielerzugang konnte nicht aktualisiert werden.');
    return data as AdminUser;
  },

  async adminDeleteUser(password: string, userId: string): Promise<void> {
    const { error } = await getSupabaseClient().rpc('admin_delete_user', {
      p_admin_password: password,
      p_user_id: userId,
    });
    if (error) handleError(error, 'Spieler konnte nicht gelöscht werden.');
  },

  async adminUpdatePassword(currentPassword: string, newPassword: string): Promise<boolean> {
    const { data, error } = await getSupabaseClient().rpc('admin_update_password', {
      p_admin_password: currentPassword,
      p_new_password: newPassword,
    });
    if (error) handleError(error, 'Admin-Passwort konnte nicht geändert werden.');
    return Boolean(data);
  },

  // --- Wünsche & Verbesserungen ---
  async submitFeedback(
    userId: string,
    category: FeedbackCategory,
    message: string
  ): Promise<FeedbackItem> {
    const { data, error } = await getSupabaseClient().rpc('submit_feedback', {
      p_user_id: userId,
      p_category: category,
      p_message: message,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Einreichung konnte nicht gesendet werden.');
    return data as FeedbackItem;
  },

  async submitPrivacyInquiry(payload: {
    name?: string;
    reply_contact?: string;
    message: string;
    website?: string;
  }): Promise<void> {
    const res = await callAuthGateway<{ ok?: boolean; error?: string }>(
      {
        action: 'privacy_inquiry',
        name: payload.name ?? '',
        reply_contact: payload.reply_contact ?? '',
        message: payload.message,
        website: payload.website ?? '',
      },
      'Datenschutzanfrage konnte nicht gesendet werden.'
    );
    if (!res?.ok) {
      throw new Error(res?.error || 'Datenschutzanfrage konnte nicht gesendet werden.');
    }
  },

  async getMyFeedback(userId: string): Promise<FeedbackItem[]> {
    const { data, error } = await getSupabaseClient().rpc('get_my_feedback', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Eigene Einreichungen konnten nicht geladen werden.');
    return (data ?? []) as FeedbackItem[];
  },

  async adminListFeedback(password: string): Promise<FeedbackItem[]> {
    const { data, error } = await getSupabaseClient().rpc('admin_list_feedback', {
      p_admin_password: password,
    });
    if (error) handleError(error, 'Wünsche konnten nicht geladen werden.');
    return (data ?? []) as FeedbackItem[];
  },

  async adminUpdateFeedback(
    password: string,
    id: string,
    payload: {
      priority?: FeedbackPriority;
      status?: FeedbackStatus;
      admin_note?: string;
    }
  ): Promise<FeedbackItem> {
    const { data, error } = await getSupabaseClient().rpc('admin_update_feedback', {
      p_admin_password: password,
      p_id: id,
      p_priority: payload.priority ?? null,
      p_status: payload.status ?? null,
      p_admin_note: payload.admin_note === undefined ? null : payload.admin_note,
    });
    if (error) handleError(error, 'Einreichung konnte nicht aktualisiert werden.');
    return data as FeedbackItem;
  },

  async adminDeleteFeedback(password: string, id: string): Promise<void> {
    const { error } = await getSupabaseClient().rpc('admin_delete_feedback', {
      p_admin_password: password,
      p_id: id,
    });
    if (error) handleError(error, 'Einreichung konnte nicht gelöscht werden.');
  },

  // --- ❤️ Herzen ---
  async sendHeart(
    senderId: string,
    recipientId: string,
    message?: string,
    duelId?: string | null
  ): Promise<void> {
    const { error } = await getSupabaseClient().rpc('send_heart', {
      p_sender_id: senderId,
      p_recipient_id: recipientId,
      p_message: message?.trim() || null,
      p_duel_id: duelId || null,
      p_recovery_code: getAuthRecoveryCode(senderId),
    });
    if (error) handleError(error, 'Herz konnte nicht gesendet werden.');
  },

  async getMyHearts(userId: string): Promise<HeartsSummary> {
    const { data, error } = await getSupabaseClient().rpc('get_my_hearts', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Herzen konnten nicht geladen werden.');
    const payload = (data ?? {}) as Partial<HeartsSummary>;
    return {
      total_received: Number(payload.total_received ?? 0),
      unread_count: Number(payload.unread_count ?? 0),
      items: payload.items ?? [],
    };
  },

  async markHeartsRead(userId: string): Promise<number> {
    const { data, error } = await getSupabaseClient().rpc('mark_hearts_read', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Herzen konnten nicht als gelesen markiert werden.');
    return Number(data ?? 0);
  },

  // --- 💬 Aktivitätsfeed & Duell-Reaktionen ---
  async getActivityFeed(userId: string, limit = 10): Promise<ActivityFeedItem[]> {
    const { data, error } = await getSupabaseClient().rpc('get_activity_feed', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_limit: limit,
    });
    if (error) handleError(error, 'Aktivitätsfeed konnte nicht geladen werden.');
    return (data ?? []) as ActivityFeedItem[];
  },

  async getActivityFeedMeta(userId: string): Promise<ActivityFeedMeta> {
    const { data, error } = await getSupabaseClient().rpc('get_activity_feed_meta', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Runden-Statistik konnte nicht geladen werden.');
    const payload = (data ?? {}) as Partial<ActivityFeedMeta>;
    return {
      today_games_count: Number(payload.today_games_count ?? 0),
      today_daily_solved_count: Number(payload.today_daily_solved_count ?? 0),
      my_completed_games_count: Number(payload.my_completed_games_count ?? 0),
      my_is_public: Boolean(payload.my_is_public ?? false),
    };
  },

  async getDuelReactionsForUser(
    userId: string,
    duelIds: string[]
  ): Promise<DuelReaction[]> {
    if (duelIds.length === 0) return [];
    const { data, error } = await getSupabaseClient().rpc('get_duel_reactions_for_user', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_duel_ids: duelIds,
    });
    if (error) handleError(error, 'Reaktionen konnten nicht geladen werden.');
    return (data ?? []) as DuelReaction[];
  },

  async setDuelReaction(
    userId: string,
    duelId: string,
    reactionKey: DuelReactionKey | ''
  ): Promise<DuelReaction[]> {
    const { data, error } = await getSupabaseClient().rpc('set_duel_reaction', {
      p_user_id: userId,
      p_duel_id: duelId,
      p_reaction_key: reactionKey,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Reaktion konnte nicht gespeichert werden.');
    return (data ?? []) as DuelReaction[];
  },

  async getMyActivityFeedVisibility(userId: string): Promise<boolean> {
    const { data, error } = await getSupabaseClient().rpc('get_my_activity_feed_visibility', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Einstellung konnte nicht geladen werden.');
    return data !== false;
  },

  async updateActivityFeedVisibility(userId: string, show: boolean): Promise<boolean> {
    const { data, error } = await getSupabaseClient().rpc('update_activity_feed_visibility', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_show: show,
    });
    if (error) handleError(error, 'Einstellung konnte nicht gespeichert werden.');
    return data !== false;
  },

  async getMyActivityFeedKinds(userId: string): Promise<ActivityFeedKind[]> {
    const { data, error } = await getSupabaseClient().rpc('get_my_activity_feed_kinds', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Aktivitätsfeed-Einstellungen konnten nicht geladen werden.');
    return (data ?? []) as ActivityFeedKind[];
  },

  async updateActivityFeedKinds(
    userId: string,
    kinds: ActivityFeedKind[]
  ): Promise<ActivityFeedKind[]> {
    const { data, error } = await getSupabaseClient().rpc('update_activity_feed_kinds', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_kinds: kinds,
    });
    if (error) handleError(error, 'Aktivitätsfeed-Einstellungen konnten nicht gespeichert werden.');
    return (data ?? []) as ActivityFeedKind[];
  },

  async adminGetActivityFeedConfig(password: string): Promise<ActivityFeedKind[]> {
    const { data, error } = await getSupabaseClient().rpc('admin_get_activity_feed_config', {
      p_admin_password: password,
    });
    if (error) handleError(error, 'Aktivitätsfeed-Einstellungen konnten nicht geladen werden.');
    return (data ?? []) as ActivityFeedKind[];
  },

  async adminSetActivityFeedConfig(
    password: string,
    enabledKinds: ActivityFeedKind[]
  ): Promise<ActivityFeedKind[]> {
    const { data, error } = await getSupabaseClient().rpc('admin_set_activity_feed_config', {
      p_admin_password: password,
      p_enabled_kinds: enabledKinds,
    });
    if (error) handleError(error, 'Aktivitätsfeed-Einstellungen konnten nicht gespeichert werden.');
    return (data ?? []) as ActivityFeedKind[];
  },

  // --- 📰 QuizCircle News ---
  async getAppNews(limit = 15): Promise<AppNewsItem[]> {
    const { data, error } = await getSupabaseClient().rpc('get_app_news', {
      p_limit: limit,
    });
    if (error) handleError(error, 'QuizCircle News konnten nicht geladen werden.');
    return (data ?? []) as AppNewsItem[];
  },

  async getAppNewsArchive(limit = 200): Promise<AppNewsItem[]> {
    const { data, error } = await getSupabaseClient().rpc('get_app_news_archive', {
      p_limit: limit,
    });
    if (error) handleError(error, 'News-Archiv konnte nicht geladen werden.');
    return (data ?? []) as AppNewsItem[];
  },

  async adminListAppNews(password: string): Promise<AppNewsItem[]> {
    const { data, error } = await getSupabaseClient().rpc('admin_list_app_news', {
      p_admin_password: password,
    });
    if (error) handleError(error, 'QuizCircle News konnten nicht geladen werden.');
    return (data ?? []) as AppNewsItem[];
  },

  async adminCreateAppNews(
    password: string,
    title: string,
    body: string | null,
    source: Extract<AppNewsSource, 'manual' | 'quizcircle' | 'feature'> = 'manual'
  ): Promise<AppNewsItem> {
    const { data, error } = await getSupabaseClient().rpc('admin_create_app_news', {
      p_admin_password: password,
      p_title: title,
      p_body: body,
      p_source: source,
    });
    if (error) handleError(error, 'News-Eintrag konnte nicht angelegt werden.');
    return data as AppNewsItem;
  },

  async adminUpdateAppNews(
    password: string,
    itemKey: string,
    title: string,
    body: string | null,
    source?: Extract<AppNewsSource, 'manual' | 'quizcircle' | 'feature'> | null
  ): Promise<AppNewsItem> {
    const { data, error } = await getSupabaseClient().rpc('admin_update_app_news', {
      p_admin_password: password,
      p_item_key: itemKey,
      p_title: title,
      p_body: body,
      p_source: source ?? null,
    });
    if (error) handleError(error, 'News-Eintrag konnte nicht aktualisiert werden.');
    return data as AppNewsItem;
  },

  async adminDeleteAppNews(password: string, itemKey: string): Promise<boolean> {
    const { data, error } = await getSupabaseClient().rpc('admin_delete_app_news', {
      p_admin_password: password,
      p_item_key: itemKey,
    });
    if (error) handleError(error, 'News-Eintrag konnte nicht gelöscht werden.');
    return Boolean(data);
  },

  // --- 📊 Umfragen / Voting ---
  async getActivePolls(userId: string): Promise<PollItem[]> {
    const { data, error } = await getSupabaseClient().rpc('get_active_polls', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Umfragen konnten nicht geladen werden.');
    return (data ?? []) as PollItem[];
  },

  async castPollVote(
    userId: string,
    pollId: string,
    optionIndices: number[]
  ): Promise<PollItem> {
    const { data, error } = await getSupabaseClient().rpc('cast_poll_vote', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
      p_poll_id: pollId,
      p_option_indices: optionIndices,
    });
    if (error) handleError(error, 'Stimme konnte nicht gespeichert werden.');
    return data as PollItem;
  },

  async adminListPolls(password: string): Promise<PollItem[]> {
    const { data, error } = await getSupabaseClient().rpc('admin_list_polls', {
      p_admin_password: password,
    });
    if (error) handleError(error, 'Umfragen konnten nicht geladen werden.');
    return (data ?? []) as PollItem[];
  },

  async adminCreatePoll(
    password: string,
    payload: {
      question: string;
      options: string[];
      allow_multiple: boolean;
      hide_results_until_voted: boolean;
      ends_at?: string | null;
    }
  ): Promise<PollItem> {
    const { data, error } = await getSupabaseClient().rpc('admin_create_poll', {
      p_admin_password: password,
      p_question: payload.question,
      p_options: payload.options,
      p_allow_multiple: payload.allow_multiple,
      p_hide_results_until_voted: payload.hide_results_until_voted,
      p_ends_at: payload.ends_at ?? null,
    });
    if (error) handleError(error, 'Umfrage konnte nicht erstellt werden.');
    return data as PollItem;
  },

  async adminUpdatePoll(
    password: string,
    pollId: string,
    payload: {
      question: string;
      options: string[];
      allow_multiple: boolean;
      hide_results_until_voted: boolean;
      ends_at?: string | null;
    }
  ): Promise<PollItem> {
    const { data, error } = await getSupabaseClient().rpc('admin_update_poll', {
      p_admin_password: password,
      p_poll_id: pollId,
      p_question: payload.question,
      p_options: payload.options,
      p_allow_multiple: payload.allow_multiple,
      p_hide_results_until_voted: payload.hide_results_until_voted,
      p_ends_at: payload.ends_at ?? null,
    });
    if (error) handleError(error, 'Umfrage konnte nicht aktualisiert werden.');
    return data as PollItem;
  },

  async adminSetPollOpen(password: string, pollId: string, isOpen: boolean): Promise<boolean> {
    const { data, error } = await getSupabaseClient().rpc('admin_set_poll_open', {
      p_admin_password: password,
      p_poll_id: pollId,
      p_is_open: isOpen,
    });
    if (error) handleError(error, 'Umfrage-Status konnte nicht geändert werden.');
    return Boolean(data);
  },

  async adminDeletePoll(password: string, pollId: string): Promise<void> {
    const { error } = await getSupabaseClient().rpc('admin_delete_poll', {
      p_admin_password: password,
      p_poll_id: pollId,
    });
    if (error) handleError(error, 'Umfrage konnte nicht gelöscht werden.');
  },

  // --- ⚔️ Offene Herausforderungen an alle ---
  async createOpenChallenge(
    challengerId: string,
    duelMode: Exclude<DuelModeKey, 'classic'> = 'blitz',
    difficulty: DifficultyKey | null = null,
    topicId: string | null = null
  ): Promise<Duel> {
    const { data, error } = await getSupabaseClient().rpc('create_open_challenge', {
      p_challenger_id: challengerId,
      p_duel_mode: duelMode,
      p_difficulty: difficulty,
      p_topic_id: topicId,
      p_recovery_code: getAuthRecoveryCode(challengerId),
    });
    if (error) handleError(error, 'Offene Herausforderung konnte nicht erstellt werden.');
    return data as Duel;
  },

  async listOpenChallenges(userId: string): Promise<OpenChallengeItem[]> {
    const { data, error } = await getSupabaseClient().rpc('list_open_challenges', {
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Offene Herausforderungen konnten nicht geladen werden.');
    return (data ?? []) as OpenChallengeItem[];
  },

  async acceptOpenChallenge(duelId: string, userId: string): Promise<Duel> {
    const { data, error } = await getSupabaseClient().rpc('accept_open_challenge', {
      p_duel_id: duelId,
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Herausforderung konnte nicht angenommen werden.');
    return data as Duel;
  },

  async cancelOpenChallenge(duelId: string, userId: string): Promise<boolean> {
    const { data, error } = await getSupabaseClient().rpc('cancel_open_challenge', {
      p_duel_id: duelId,
      p_user_id: userId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Herausforderung konnte nicht zurückgezogen werden.');
    return Boolean(data);
  },

  async getHeadToHead(userId: string, opponentId: string): Promise<import('../types').HeadToHeadStats> {
    const { data, error } = await getSupabaseClient().rpc('get_head_to_head', {
      p_user_id: userId,
      p_opponent_id: opponentId,
      p_recovery_code: getAuthRecoveryCode(userId),
    });
    if (error) handleError(error, 'Direktbilanz konnte nicht geladen werden.');
    return data as import('../types').HeadToHeadStats;
  },
};
