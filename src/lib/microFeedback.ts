export interface PersonalBestResult {
  isNewBest: boolean;
  previousBest: number | null;
  bestScore: number;
}

export interface RoundFeedback {
  headline: string;
  message: string;
}

function getStorageKey(userId: string, scope: string): string {
  return `qc_pb_${userId}_${scope}`;
}

/**
 * Compares the given round score with the player's locally stored personal best
 * for this mode/scope and updates it if beaten.
 * Never celebrates the very first recorded score (baseline run).
 */
export function evaluatePersonalBest(
  userId: string | undefined,
  scope: string,
  score: number
): PersonalBestResult {
  if (!userId || !Number.isFinite(score) || score <= 0) {
    return { isNewBest: false, previousBest: null, bestScore: Math.max(0, score || 0) };
  }

  const key = getStorageKey(userId, scope);
  let previousBest: number | null = null;
  try {
    const raw = window.localStorage.getItem(key);
    if (raw !== null) {
      const parsed = Number(raw);
      if (Number.isFinite(parsed) && parsed >= 0) {
        previousBest = parsed;
      }
    }
  } catch {
    return { isNewBest: false, previousBest: null, bestScore: score };
  }

  if (previousBest === null) {
    try {
      window.localStorage.setItem(key, String(score));
    } catch {
      // Ignore storage errors
    }
    return { isNewBest: false, previousBest: null, bestScore: score };
  }

  if (score > previousBest) {
    try {
      window.localStorage.setItem(key, String(score));
    } catch {
      // Ignore storage errors
    }
    return { isNewBest: true, previousBest, bestScore: score };
  }

  return { isNewBest: false, previousBest, bestScore: previousBest };
}

function pickVariant<T>(list: T[], seed: number): T {
  const idx = Math.abs(Math.floor(seed)) % list.length;
  return list[idx];
}

const PERFECT_LINES: RoundFeedback[] = [
  { headline: 'Fehlerfreie Runde!', message: 'Besser geht’s wirklich nicht – souverän abgeräumt! ✨' },
  { headline: 'Volltreffer!', message: '100 % Trefferquote – da hat einfach alles gesessen. 🏆' },
  { headline: 'Chapeau!', message: 'Alle Fragen geknackt – richtig stark gespielt! 🔥' },
  { headline: 'Makellos!', message: 'Glatte Meisterleistung. Lust auf noch eine Runde? 🎯' },
];

const STRONG_LINES: RoundFeedback[] = [
  { headline: 'Richtig stark!', message: 'Nur ein kleiner Hauch von 100 % entfernt. ⚡' },
  { headline: 'Beeindruckend!', message: 'Starkes Tempo, starkes Wissen – weiter so! 💪' },
  { headline: 'Top-Runde!', message: 'Da kann sich die Konkurrenz warm anziehen. 😎' },
  { headline: 'Klasse gespielt!', message: 'Fast fehlerfrei durchgezogen. Respekt! 🎯' },
];

const SOLID_LINES: RoundFeedback[] = [
  { headline: 'Gute Runde!', message: 'Da war ordentlich Zug drin – sauber gepunktet. 👍' },
  { headline: 'Solide Vorstellung!', message: 'Ein paar Knackpunkte sitzen beim nächsten Mal garantiert. 🧠' },
  { headline: 'Schön gespielt!', message: 'Gute Mischung aus Wissen und Bauchgefühl. ✨' },
  { headline: 'Läuft!', message: 'Nächstes Mal knackst du die nächste Bestmarke. 🚀' },
];

const MIXED_LINES: RoundFeedback[] = [
  { headline: 'Ordentlich gekämpft!', message: 'Ein paar echte Stolperfallen waren diesmal dabei. 💡' },
  { headline: 'Gutes Training!', message: 'Mit jedem Versuch bleibt noch ein Stück mehr hängen. 📚' },
  { headline: 'Knappe Kiste!', message: 'Die nächsten Fragen liegen dir bestimmt noch besser. 🌱' },
  { headline: 'Drangeblieben!', message: 'Aufgeben gilt nicht – die nächste Runde gehört dir. 🤝' },
];

const ENCOURAGING_LINES: RoundFeedback[] = [
  { headline: 'Knifflige Mischung!', message: 'Kopf hoch – manchmal erwischt man einfach fiese Fragen. 🍀' },
  { headline: 'Lernkurve aktiviert!', message: 'Jetzt kennst du die Antworten fürs nächste Mal. 🎯' },
  { headline: 'Weiter geht’s!', message: 'Jeder Champion hatte mal so eine Runde. 💪' },
  { headline: 'Nächster Anlauf!', message: 'Kurz durchatmen und beim nächsten Mal drehst du das Ding. ✨' },
];

export function getRoundFeedback(params: {
  correct: number;
  total: number;
  seed?: number;
}): RoundFeedback {
  const { correct, total, seed = 0 } = params;
  const safeTotal = Math.max(1, total);
  const ratio = correct / safeTotal;
  const deterministicSeed = seed + correct * 7 + safeTotal * 3;

  if (ratio >= 1) return pickVariant(PERFECT_LINES, deterministicSeed);
  if (ratio >= 0.8) return pickVariant(STRONG_LINES, deterministicSeed);
  if (ratio >= 0.6) return pickVariant(SOLID_LINES, deterministicSeed);
  if (ratio >= 0.4) return pickVariant(MIXED_LINES, deterministicSeed);
  return pickVariant(ENCOURAGING_LINES, deterministicSeed);
}
