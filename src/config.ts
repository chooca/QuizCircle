// Zentrale Konfiguration für Supabase-Verbindung und Spielkonstanten.
// Die Werte werden beim Build über .env oder GitHub Actions Secrets injiziert.

const rawUrl = (import.meta.env.VITE_SUPABASE_URL as string | undefined)?.trim() ?? '';
const rawAnonKey = (import.meta.env.VITE_SUPABASE_ANON_KEY as string | undefined)?.trim() ?? '';

export const APP_CONFIG = {
  appName: 'QuizCircle',
  appTagline: 'Das Gruppen-Quizduell',
  supabaseUrl: rawUrl,
  supabaseAnonKey: rawAnonKey,
  isConfigured: Boolean(rawUrl && rawAnonKey && !rawUrl.includes('dein-projekt')),
  questionTimeLimitSec: 20,
  speedBonusThresholdSec: 5,
  maxSpeedBonus: 5,
  soloQuestionCount: 6,
  duelRounds: 4,
  duelQuestionsPerRound: 3,
  duelWinnerBonus: 25,
  mixedMultiplier: 1.5,
  singleMultiplier: 1.0,
  timezone: 'Europe/Berlin',
} as const;
