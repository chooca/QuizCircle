export type DifficultyKey = 'easy' | 'medium' | 'hard';
export type AnswerOption = 'A' | 'B' | 'C' | 'D';
export type QuizMode = 'single' | 'mixed' | 'mixed_8';
export type LeaderboardPeriod = 'daily' | 'weekly' | 'monthly' | 'yearly' | 'all_time';
export type LeaderboardRpcPeriod = LeaderboardPeriod | 'prev_monthly' | 'prev_yearly';

export interface PlayerProfile {
  id: string;
  name: string;
  email?: string | null;
  email_opt_in?: boolean;
  avatar_key?: string | null;
  recovery_code: string;
  created_at?: string;
  last_active_at?: string | null;
}

export interface PublicPlayer {
  id: string;
  name: string;
  created_at: string;
  last_active_at?: string | null;
  is_online?: boolean;
}

export interface Topic {
  id: string;
  name: string;
  is_active: boolean;
  question_count: number;
}

export interface QuizQuestion {
  id: string;
  topic_id: string;
  topic_name: string;
  question_text: string;
  option_a: string;
  option_b: string;
  option_c: string;
  option_d: string;
  difficulty: DifficultyKey;
}

export interface AdminQuestion extends QuizQuestion {
  correct_option: AnswerOption;
  explanation?: string | null;
  created_at?: string;
}

export interface AnswerSubmissionResult {
  is_correct: boolean;
  correct_option: AnswerOption;
  explanation?: string | null;
  base_points: number;
  multiplier: number;
  speed_bonus: number;
  points_earned: number;
  double_joker_used?: boolean;
  is_bonus_question?: boolean;
  bonus_question_points?: number;
  streak_current?: number;
  streak_progress?: number;
  streak_bonus?: number;
  streak_triggered?: boolean;
  streak_best?: number;
  streak_count?: number;
}

export interface BonusQuestionStats {
  total: number;
  correct: number;
  wrong: number;
  swapped: number;
  played_today: boolean;
}

export interface StreakInfo {
  current_streak: number;
  progress_in_block: number;
  block_points: number;
  best_streak: number;
  total_streaks: number;
}

export interface DuelStats {
  played: number;
  won: number;
  lost: number;
  drawn: number;
  win_rate: number;
}

export interface DifficultyBucketStats {
  answered: number;
  correct: number;
  accuracy: number;
}

export interface PlayerDifficultyStats {
  easy: DifficultyBucketStats;
  medium: DifficultyBucketStats;
  hard: DifficultyBucketStats;
  total_answered: number;
  total_correct: number;
  total_accuracy: number;
}

export interface TopicStatItem {
  topic_id: string;
  topic_name: string;
  answered: number;
  correct: number;
  accuracy: number;
}

export interface PlayerProfileInsights {
  favorite_topics: TopicStatItem[];
  strengths: TopicStatItem[];
  weaknesses: TopicStatItem[];
  timed_answers_count: number;
  avg_response_ms: number | null;
  fastest_correct_ms: number | null;
}

export interface DailyChallengeStatus {
  challenge_date: string;
  completed_today: boolean;
  current_streak: number;
  participants_count: number;
  today_correct: number | null;
  today_points: number | null;
  today_bonus: number | null;
  today_streak_day: number | null;
}

export interface DailyChallengeStartPayload {
  challenge_date: string;
  participants_count: number;
  questions: QuizQuestion[];
}

export interface DailyChallengeAnswerResult {
  question_id: string;
  selected_option: AnswerOption | '' | null;
  is_correct: boolean;
  correct_option: AnswerOption;
  explanation: string | null;
  base_points: number;
  multiplier: number;
  speed_bonus: number;
  points_earned: number;
}

export interface DailyChallengeSubmitResult {
  challenge_date: string;
  correct_count: number;
  total_questions: number;
  points_earned: number;
  bonus_awarded: number;
  streak_day: number;
  participants_count: number;
  results: DailyChallengeAnswerResult[];
}

export interface DailyChallengeStats {
  participations: number;
  completed_streaks: number;
  total_bonus_points: number;
  total_correct: number;
  current_streak: number;
}

export interface RecordedAnswer {
  question_id: string;
  selected_option: AnswerOption | null;
  elapsed_ms: number;
  result?: AnswerSubmissionResult;
}

export interface LeaderboardEntry {
  rank: number;
  user_id: string;
  player_name: string;
  total_points: number;
  answered_count: number;
  correct_count: number;
  accuracy: number;
  hearts_count?: number;
}

export interface PlayerHeart {
  id: string;
  sender_id: string | null;
  sender_name: string;
  recipient_id: string;
  message: string | null;
  duel_id: string | null;
  is_read: boolean;
  created_at: string;
}

export interface HeartsSummary {
  total_received: number;
  unread_count: number;
  items: PlayerHeart[];
}

export interface SeasonInfo {
  season_started_at: string | null;
  season_name: string | null;
}

export interface DuelRoundAnswer {
  question_id: string;
  selected_option: AnswerOption | null;
  is_correct: boolean;
  correct_option: AnswerOption;
  explanation?: string | null;
  points_earned: number;
  speed_bonus: number;
  streak_bonus?: number;
  streak_triggered?: boolean;
}

export interface DuelFullReviewItem {
  index: number;
  question_id: string;
  question_text: string;
  difficulty?: DifficultyKey | null;
  option_a: string;
  option_b: string;
  option_c: string;
  option_d: string;
  selected_option: AnswerOption | null;
  correct_option: AnswerOption;
  is_correct: boolean;
  points_earned: number;
  explanation?: string | null;
}

export interface DuelFullReviewRound {
  round_number: number;
  topic_name: string;
  items: DuelFullReviewItem[];
}

export interface DuelFullReview {
  duel_id: string;
  challenger_name: string;
  opponent_name: string;
  challenger_score: number;
  opponent_score: number;
  duel_mode?: DuelModeKey;
  difficulty?: DifficultyKey | null;
  total_rounds: number;
  rounds: DuelFullReviewRound[];
}

export interface DuelRound {
  round_number: number;
  picker_id: string;
  topic_id: string | null;
  topic_name: string;
  mode: QuizMode;
  question_ids: string[];
  challenger_answers: DuelRoundAnswer[] | null;
  opponent_answers: DuelRoundAnswer[] | null;
  challenger_points: number;
  opponent_points: number;
}

export type DuelModeKey = 'classic' | 'custom' | 'random' | 'blitz';

export interface Duel {
  id: string;
  challenger_id: string | null;
  challenger_name: string;
  opponent_id: string | null;
  opponent_name: string;
  status: 'pending' | 'active' | 'completed' | 'aborted';
  duel_mode?: DuelModeKey;
  difficulty?: DifficultyKey | null;
  total_rounds?: number;
  questions_per_round?: number;
  current_round: number;
  current_turn_user_id: string | null;
  challenger_score: number;
  opponent_score: number;
  challenger_completed_at?: string | null;
  opponent_completed_at?: string | null;
  last_activity_at?: string | null;
  close_announced_at?: string | null;
  close_announced_by?: string | null;
  close_announced_by_name?: string | null;
  close_deadline_at?: string | null;
  forfeited_by?: string | null;
  forfeited_by_name?: string | null;
  my_next_round?: number | null;
  opponent_next_round?: number | null;
  rounds_json: DuelRound[];
  created_at: string;
  updated_at: string;
}

export interface DuelRoundStartPayload {
  duel_id: string;
  round_number: number;
  topic_id: string | null;
  topic_name: string;
  mode: QuizMode;
  difficulty?: DifficultyKey | null;
  pool_reset: boolean;
  questions: QuizQuestion[];
}

export interface AdminSettings {
  group_access_code: string;
  has_group_code?: boolean;
  bot_enabled?: boolean;
  user_count: number;
  opt_in_count: number;
  question_count: number;
  topics: Topic[];
}

export interface OptInUser {
  id: string;
  name: string;
  email: string | null;
  email_opt_in: boolean;
  created_at: string;
}

export interface AdminUser extends OptInUser {
  recovery_code: string;
  has_recovery_code?: boolean;
  total_points: number;
  answered_count: number;
  last_active_at?: string | null;
  invited_by?: string | null;
  invited_by_name?: string | null;
  invited_count?: number;
}

export interface ReferralPlayer {
  id: string;
  name: string;
  created_at: string;
}

export interface InviteInfo {
  inviter_id: string;
  inviter_name: string;
}

export interface ImportQuestionDraft {
  topic_name: string;
  question_text: string;
  option_a: string;
  option_b: string;
  option_c: string;
  option_d: string;
  correct_option: AnswerOption;
  difficulty: DifficultyKey;
  explanation?: string;
}

export type FeedbackCategory = 'wish' | 'improvement' | 'bug' | 'question';
export type FeedbackPriority = 'low' | 'medium' | 'high';
export type FeedbackStatus = 'open' | 'done';

export interface FeedbackItem {
  id: string;
  user_id: string | null;
  player_name: string;
  category: FeedbackCategory;
  message: string;
  status: FeedbackStatus;
  priority: FeedbackPriority;
  admin_note: string | null;
  created_at: string;
  updated_at: string;
}

export interface TimeJokerInfo {
  time_jokers: number;
  max_jokers: number;
  max_time_jokers?: number;
  bonus_seconds: number;
  swap_jokers: number;
  max_swap_jokers: number;
  double_jokers: number;
  max_double_jokers: number;
  is_yearly_champion: boolean;
  champion_year: number | null;
  eliminate_jokers: number;
  max_eliminate_jokers: number;
  eliminate_used_this_week: boolean;
  total_daily_wins: number;
  total_weekly_wins: number;
  total_monthly_wins: number;
  total_yearly_wins: number;
  recent_win_dates: string[];
}

export interface PeriodWinsStats {
  daily_wins: number;
  weekly_wins: number;
  monthly_wins: number;
  yearly_wins: number;
  total_wins: number;
}

export type WinnerBadgeKind = 'yearly' | 'monthly' | 'weekly' | 'daily';

export interface WinnerBadgeInfo {
  user_id: string;
  player_name: string;
  badge_kind: WinnerBadgeKind;
  period_label: string;
}

export interface UseTimeJokerResult {
  success: boolean;
  bonus_seconds: number;
  time_jokers_left: number;
  max_jokers: number;
}

export interface UseSwapJokerResult {
  success: boolean;
  swap_jokers_left: number;
  max_swap_jokers: number;
  bonus_forfeited?: boolean;
  question: QuizQuestion;
}

export interface UseDoubleJokerResult {
  success: boolean;
  double_jokers_left: number;
  max_double_jokers: number;
}

export interface UseEliminateJokerResult {
  success: boolean;
  eliminated_option: AnswerOption;
  eliminate_jokers_left: number;
  max_eliminate_jokers: number;
}

export interface AdminStatsOverview {
  total_players: number;
  active_players_7d: number;
  active_players_24h: number;
  total_answers: number;
  total_correct: number;
  total_duels: number;
  completed_duels: number;
  active_duels: number;
  quci_duels_total: number;
  daily_challenges_completed: number;
  total_hearts: number;
  jokers_in_circulation: number;
  jokers_used: number;
  time_jokers_in_circulation?: number;
  time_jokers_used?: number;
  swap_jokers_in_circulation?: number;
  swap_jokers_used?: number;
  double_jokers_in_circulation?: number;
  double_jokers_used?: number;
  eliminate_jokers_used?: number;
  yearly_champions_count?: number;
  bonus_questions_total?: number;
  bonus_questions_correct?: number;
  bonus_questions_wrong?: number;
  bonus_questions_swapped?: number;
}

export interface AdminStatsModeBreakdown {
  single: number;
  mixed: number;
  mixed_8: number;
  daily: number;
}

export interface AdminStatsActivePlayer {
  user_id: string;
  name: string;
  total_answers: number;
  total_points: number;
  duels_played: number;
  last_active_at: string | null;
}

export interface AdminStatsQuciChallenger {
  user_id: string;
  name: string;
  duels_count: number;
  completed_count: number;
  wins: number;
  losses: number;
  draws: number;
}

export interface AdminStatsTopic {
  topic_id: string;
  topic_name: string;
  is_special?: boolean;
  plays_count: number;
  unique_players: number;
}

export interface AdminStatsDuelTopic {
  topic_id: string;
  topic_name: string;
  picks_count: number;
}

export interface AdminStatsAccuracyPlayer {
  user_id: string;
  name: string;
  total_answers: number;
  correct_answers: number;
  accuracy_pct: number;
}

export interface AdminStatsHeartsPlayer {
  user_id: string;
  name: string;
  hearts_count: number;
}

export interface AdminStatsJokerWinner {
  user_id: string;
  name: string;
  jokers_won: number;
  weekly_wins?: number;
  monthly_wins?: number;
  yearly_wins?: number;
  current_jokers: number;
  swap_jokers?: number;
  double_jokers?: number;
}

export interface AdminStatsKidsPlayer {
  user_id: string;
  name: string;
  total_answers: number;
  correct_answers: number;
  total_points: number;
  accuracy_pct: number;
}

export interface AdminStats {
  generated_at: string;
  overview: AdminStatsOverview;
  mode_breakdown: AdminStatsModeBreakdown;
  top_active_players: AdminStatsActivePlayer[];
  top_quci_challengers: AdminStatsQuciChallenger[];
  top_topics: AdminStatsTopic[];
  top_kids_players?: AdminStatsKidsPlayer[];
  top_duel_topics: AdminStatsDuelTopic[];
  top_accuracy_players: AdminStatsAccuracyPlayer[];
  top_hearts_received: AdminStatsHeartsPlayer[];
  top_joker_winners: AdminStatsJokerWinner[];
}

export type DuelReactionKey = 'gg' | 'close' | 'rematch' | 'fairplay' | 'uff' | 'wow';

export interface DuelReaction {
  duel_id: string;
  sender_id: string | null;
  sender_name: string;
  reaction_key: DuelReactionKey;
  created_at: string;
}

export type ActivityFeedKind =
  | 'duel_completed'
  | 'daily_completed'
  | 'joker_won'
  | 'period_winner'
  | 'duel_reaction'
  | 'milestone'
  | 'new_topic'
  | 'topic_expanded';

export interface ActivityFeedItem {
  id: string;
  kind: ActivityFeedKind;
  created_at: string;
  actor_name: string;
  target_name: string | null;
  winner_name: string | null;
  loser_name: string | null;
  score_a: number | null;
  score_b: number | null;
  outcome: string | null;
  detail: string | null;
  value_int: number | null;
}

export interface ActivityFeedMeta {
  today_games_count: number;
  today_daily_solved_count: number;
  my_completed_games_count: number;
  my_is_public: boolean;
}

export type AppNewsSource = 'manual' | 'quizcircle' | 'feature' | 'new_topic' | 'topic_expanded';

export interface AppNewsItem {
  id: string;
  item_key: string;
  source: AppNewsSource;
  title: string;
  body: string | null;
  created_at: string;
  is_auto: boolean;
}

export interface PollItem {
  id: string;
  question: string;
  options: string[];
  allow_multiple: boolean;
  hide_results_until_voted: boolean;
  is_open: boolean;
  is_open_flag: boolean;
  ends_at: string | null;
  created_at: string;
  my_votes: number[];
  total_voters: number;
  total_votes: number;
  results_hidden: boolean;
  counts: number[];
}

export interface OpenChallengeItem {
  id: string;
  challenger_id: string;
  challenger_name: string;
  duel_mode: DuelModeKey;
  difficulty: DifficultyKey | null;
  total_rounds: number;
  questions_per_round: number;
  topic_id: string | null;
  topic_name: string;
  challenger_score: number;
  challenger_rounds_done: number;
  is_mine: boolean;
  expires_at: string | null;
  created_at: string;
}

export interface HeadToHeadStats {
  opponent_id: string;
  opponent_name: string;
  opponent_is_bot: boolean;
  total_duels: number;
  my_wins: number;
  opp_wins: number;
  draws: number;
  my_total_points: number;
  opp_total_points: number;
  active_duels_count: number;
  closest_match: {
    my_score: number;
    opp_score: number;
    diff: number;
    played_at: string;
    duel_mode: DuelModeKey;
  } | null;
  favorite_topic: {
    name: string;
    count: number;
  } | null;
}

export type PointsHistoryKind =
  | 'duel'
  | 'duel_bonus'
  | 'daily'
  | 'daily_bonus'
  | 'streak_bonus'
  | 'bonus_question'
  | 'solo_single'
  | 'solo_mixed'
  | 'solo_mixed_8'
  | 'other';

export interface PointsHistoryItem {
  day: string;
  kind: PointsHistoryKind;
  points: number;
  questions_count: number;
  correct_count: number;
  topic_name: string | null;
  opponent_name: string | null;
  last_earned_at: string;
}

export interface PointsHistorySummary {
  days: number;
  total_points: number;
  items: PointsHistoryItem[];
}

export type PeriodAwardKind = 'daily' | 'weekly' | 'monthly' | 'yearly';

export interface UnseenPeriodAward {
  kind: PeriodAwardKind;
  period_key: string;
  points: number;
  awarded_at: string;
}
