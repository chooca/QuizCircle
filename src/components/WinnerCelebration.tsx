import React, { useEffect, useRef, useState } from 'react';
import { Award, Crown, Sparkles, Sun, X, Zap } from 'lucide-react';
import { api } from '../lib/api';
import { formatGermanNumber } from '../lib/scoring';
import type { PeriodAwardKind, UnseenPeriodAward } from '../types';

interface WinnerCelebrationProps {
  playerId: string;
  playerName: string;
}

interface ConfettiPiece {
  x: number;
  y: number;
  w: number;
  h: number;
  color: string;
  vx: number;
  vy: number;
  tilt: number;
  tiltSpeed: number;
  swayPhase: number;
  swaySpeed: number;
  opacity: number;
}

interface TierMeta {
  title: string;
  subtitle: string;
  jokerHint: string;
  badgeLabel: string;
  colors: string[];
  confettiCount: number;
  accentWrap: string;
  badgeClass: string;
  buttonClass: string;
  Icon: React.FC<{ className?: string }>;
}

const TIER_META: Record<PeriodAwardKind, TierMeta> = {
  yearly: {
    title: 'Jahreschampion!',
    subtitle: 'Du hast das gesamte Jahr auf Platz 1 abgeschlossen!',
    jokerHint: 'Ausschlussjoker (1× pro Woche, das ganze Jahr)',
    badgeLabel: 'Jahressieg',
    colors: ['#F59E0B', '#FCD34D', '#A78BFA', '#7C3AED', '#FFFFFF', '#FB7185'],
    confettiCount: 110,
    accentWrap: 'bg-amber-100 text-amber-600 ring-amber-300/80 dark:bg-amber-900/50 dark:text-amber-300 dark:ring-amber-500/50',
    badgeClass: 'border-amber-300/80 bg-amber-50 text-amber-800 dark:border-amber-500/45 dark:bg-amber-950/60 dark:text-amber-200',
    buttonClass: 'bg-amber-500 hover:bg-amber-600 text-white',
    Icon: Crown,
  },
  monthly: {
    title: 'Monatssieger!',
    subtitle: 'Starke Konstanz – du warst den ganzen Monat ganz vorne!',
    jokerHint: '+1 Doppelnjoker gutgeschrieben',
    badgeLabel: 'Monatssieg',
    colors: ['#3B82F6', '#38BDF8', '#F59E0B', '#FCD34D', '#FFFFFF', '#818CF8'],
    confettiCount: 85,
    accentWrap: 'bg-sky-100 text-sky-600 ring-sky-300/80 dark:bg-sky-900/50 dark:text-sky-300 dark:ring-sky-500/50',
    badgeClass: 'border-sky-300/80 bg-sky-50 text-sky-800 dark:border-sky-500/45 dark:bg-sky-950/60 dark:text-sky-200',
    buttonClass: 'bg-sky-600 hover:bg-sky-700 text-white',
    Icon: Award,
  },
  weekly: {
    title: 'Wochensieger!',
    subtitle: 'Klasse Woche – du stehst verdient ganz oben!',
    jokerHint: '+1 Tauschjoker gutgeschrieben',
    badgeLabel: 'Wochensieg',
    colors: ['#10B981', '#34D399', '#14B8A6', '#FCD34D', '#FFFFFF', '#38BDF8'],
    confettiCount: 70,
    accentWrap: 'bg-emerald-100 text-emerald-600 ring-emerald-300/80 dark:bg-emerald-900/50 dark:text-emerald-300 dark:ring-emerald-500/50',
    badgeClass: 'border-emerald-300/80 bg-emerald-50 text-emerald-800 dark:border-emerald-500/45 dark:bg-emerald-950/60 dark:text-emerald-200',
    buttonClass: 'bg-emerald-600 hover:bg-emerald-700 text-white',
    Icon: Zap,
  },
  daily: {
    title: 'Tagessieger!',
    subtitle: 'Glückwunsch – du hast dir gestern Platz 1 geholt!',
    jokerHint: '+1 Zeitjoker gutgeschrieben',
    badgeLabel: 'Tagessieg',
    colors: ['#F97316', '#F59E0B', '#FCD34D', '#FB7185', '#FFFFFF', '#14B8A6'],
    confettiCount: 60,
    accentWrap: 'bg-orange-100 text-orange-600 ring-orange-300/80 dark:bg-orange-900/50 dark:text-orange-300 dark:ring-orange-500/50',
    badgeClass: 'border-orange-300/80 bg-orange-50 text-orange-800 dark:border-orange-500/45 dark:bg-orange-950/60 dark:text-orange-200',
    buttonClass: 'bg-orange-500 hover:bg-orange-600 text-white',
    Icon: Sun,
  },
};

function formatPeriodLabel(kind: PeriodAwardKind, periodKey: string): string {
  if (!periodKey) return '';
  if (kind === 'yearly') {
    return periodKey.slice(0, 4);
  }
  const parsed = new Date(`${periodKey}T12:00:00Z`);
  if (Number.isNaN(parsed.getTime())) return periodKey;
  if (kind === 'monthly') {
    return new Intl.DateTimeFormat('de-DE', { month: 'long', year: 'numeric', timeZone: 'UTC' }).format(parsed);
  }
  return new Intl.DateTimeFormat('de-DE', { day: '2-digit', month: '2-digit', year: 'numeric', timeZone: 'UTC' }).format(parsed);
}

export const WinnerCelebration: React.FC<WinnerCelebrationProps> = ({
  playerId,
  playerName,
}) => {
  const canvasRef = useRef<HTMLCanvasElement | null>(null);
  const [awards, setAwards] = useState<UnseenPeriodAward[]>([]);
  const [visible, setVisible] = useState(false);

  useEffect(() => {
    let active = true;
    const load = async () => {
      try {
        const unseen = await api.getUnseenPeriodAwards(playerId);
        if (!active || unseen.length === 0) return;
        setAwards(unseen);
        setVisible(true);
      } catch {
        // Silent failure: celebration must never disrupt app startup
      }
    };
    void load();
    return () => {
      active = false;
    };
  }, [playerId]);

  const handleClose = () => {
    const toMark = awards;
    setVisible(false);
    setAwards([]);
    if (toMark.length > 0) {
      void api
        .markPeriodAwardsSeen(
          playerId,
          toMark.map((a) => ({ kind: a.kind, period_key: a.period_key }))
        )
        .catch(() => {});
    }
  };

  const primaryAward = awards[0];
  const primaryMeta = primaryAward ? TIER_META[primaryAward.kind] : null;

  useEffect(() => {
    if (!visible || !primaryMeta) return;
    if (window.matchMedia?.('(prefers-reduced-motion: reduce)').matches) return;

    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    let animId = 0;
    let width = (canvas.width = window.innerWidth);
    let height = (canvas.height = window.innerHeight);

    const handleResize = () => {
      width = canvas.width = window.innerWidth;
      height = canvas.height = window.innerHeight;
    };
    window.addEventListener('resize', handleResize);

    const createPiece = (initialSpread: boolean): ConfettiPiece => ({
      x: Math.random() * width,
      y: initialSpread ? Math.random() * height * 0.7 - height * 0.2 : -18 - Math.random() * 140,
      w: 6 + Math.random() * 6,
      h: 4 + Math.random() * 5,
      color: primaryMeta.colors[Math.floor(Math.random() * primaryMeta.colors.length)],
      vx: (Math.random() - 0.5) * 1.3,
      vy: 1.5 + Math.random() * 2.2,
      tilt: Math.random() * Math.PI * 2,
      tiltSpeed: (Math.random() - 0.5) * 0.14,
      swayPhase: Math.random() * Math.PI * 2,
      swaySpeed: 0.02 + Math.random() * 0.03,
      opacity: 0.8 + Math.random() * 0.2,
    });

    const isNarrow = width < 640;
    const count = isNarrow
      ? Math.max(36, Math.round(primaryMeta.confettiCount * 0.65))
      : primaryMeta.confettiCount;
    const pieces: ConfettiPiece[] = Array.from({ length: count }, () => createPiece(true));

    const draw = () => {
      ctx.clearRect(0, 0, width, height);
      for (let i = 0; i < pieces.length; i++) {
        const p = pieces[i];
        p.swayPhase += p.swaySpeed;
        p.x += p.vx + Math.sin(p.swayPhase) * 0.75;
        p.y += p.vy;
        p.tilt += p.tiltSpeed;

        if (p.y > height + 24 || p.x < -30 || p.x > width + 30) {
          pieces[i] = createPiece(false);
          continue;
        }

        ctx.save();
        ctx.translate(p.x, p.y);
        ctx.rotate(p.tilt);
        ctx.scale(Math.cos(p.tilt * 0.7), 1);
        ctx.globalAlpha = p.opacity;
        ctx.fillStyle = p.color;
        ctx.fillRect(-p.w / 2, -p.h / 2, p.w, p.h);
        ctx.restore();
      }
      animId = window.requestAnimationFrame(draw);
    };

    animId = window.requestAnimationFrame(draw);

    return () => {
      window.cancelAnimationFrame(animId);
      window.removeEventListener('resize', handleResize);
    };
  }, [visible, primaryMeta]);

  if (!visible || !primaryAward || !primaryMeta) return null;

  const PrimaryIcon = primaryMeta.Icon;

  return (
    <div
      className="fixed inset-0 z-[55] flex items-center justify-center bg-slate-900/55 p-4 backdrop-blur-[2px] animate-fade-in"
      role="dialog"
      aria-modal="true"
      aria-labelledby="winner-celebration-title"
    >
      <button
        type="button"
        onClick={handleClose}
        className="absolute inset-0 cursor-default"
        aria-label="Würdigung schließen"
      />

      <canvas
        ref={canvasRef}
        className="pointer-events-none fixed inset-0 z-0"
        aria-hidden="true"
      />

      <div className="relative z-10 w-full max-w-sm rounded-3xl border border-amber-200/80 bg-white/95 p-6 text-center shadow-2xl dark:border-amber-500/35 dark:bg-slate-900/95">
        <button
          type="button"
          onClick={handleClose}
          className="absolute right-3.5 top-3.5 inline-flex h-8 w-8 items-center justify-center rounded-full text-ink-subtle transition-colors hover:bg-slate-100 hover:text-ink dark:hover:bg-slate-800"
          aria-label="Schließen"
        >
          <X className="h-4 w-4" />
        </button>

        <div
          className={`mx-auto mb-3.5 flex h-16 w-16 items-center justify-center rounded-2xl ring-2 animate-pb-pop ${primaryMeta.accentWrap}`}
        >
          <PrimaryIcon className="h-8 w-8" />
        </div>

        <div
          className={`mb-2 inline-flex items-center gap-1 rounded-full border px-2.5 py-0.5 text-[11px] font-bold uppercase tracking-wide ${primaryMeta.badgeClass}`}
        >
          <Sparkles className="h-3 w-3" />
          <span>{primaryMeta.badgeLabel}</span>
        </div>

        <h2
          id="winner-celebration-title"
          className="text-2xl font-extrabold tracking-tight text-ink"
        >
          {primaryMeta.title}
        </h2>

        <p className="mt-1.5 text-sm leading-relaxed text-ink-muted">
          Stark, <strong className="text-ink">{playerName}</strong>! {primaryMeta.subtitle}
        </p>

        <ul className="mt-4 space-y-2 text-left">
          {awards.map((award) => {
            const meta = TIER_META[award.kind];
            const Icon = meta.Icon;
            return (
              <li
                key={`${award.kind}-${award.period_key}`}
                className="flex items-center justify-between gap-2.5 rounded-xl border border-borderline bg-canvas/80 px-3 py-2 text-xs"
              >
                <div className="flex min-w-0 items-center gap-2">
                  <span
                    className={`flex h-7 w-7 shrink-0 items-center justify-center rounded-lg ${meta.accentWrap}`}
                  >
                    <Icon className="h-3.5 w-3.5" />
                  </span>
                  <div className="min-w-0">
                    <div className="font-bold text-ink">
                      {meta.badgeLabel} · {formatPeriodLabel(award.kind, award.period_key)}
                    </div>
                    <div className="truncate text-[11px] text-ink-muted">{meta.jokerHint}</div>
                  </div>
                </div>
                <span className="shrink-0 font-extrabold tabular-nums text-ink">
                  {formatGermanNumber(award.points)} P.
                </span>
              </li>
            );
          })}
        </ul>

        <button
          type="button"
          onClick={handleClose}
          className={`mt-5 inline-flex w-full items-center justify-center gap-2 rounded-xl px-4 py-3 text-sm font-bold shadow-sm transition-colors ${primaryMeta.buttonClass}`}
        >
          <Sparkles className="h-4 w-4" />
          <span>Danke – weiter spielen!</span>
        </button>
      </div>
    </div>
  );
};
