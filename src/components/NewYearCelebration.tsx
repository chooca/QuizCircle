import React, { useEffect, useRef, useState } from 'react';
import { Sparkles, X } from 'lucide-react';

interface NewYearCelebrationProps {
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

const CONFETTI_COLORS = [
  '#14B8A6', // brand teal
  '#F59E0B', // gold
  '#FCD34D', // bright gold
  '#FB7185', // rose
  '#38BDF8', // sky
  '#A78BFA', // violet
  '#34D399', // emerald
  '#FFFFFF', // white sparkle
];

const getBerlinToday = (now = new Date()) => {
  const parts = new Intl.DateTimeFormat('en-CA', {
    timeZone: 'Europe/Berlin',
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
  }).formatToParts(now);

  const year = parts.find((p) => p.type === 'year')?.value ?? '';
  const month = parts.find((p) => p.type === 'month')?.value ?? '';
  const day = parts.find((p) => p.type === 'day')?.value ?? '';
  return { year, month, day, dateKey: `${year}-${month}-${day}` };
};

export const NewYearCelebration: React.FC<NewYearCelebrationProps> = ({
  playerId,
  playerName,
}) => {
  const canvasRef = useRef<HTMLCanvasElement | null>(null);
  const [visible, setVisible] = useState(false);
  const [displayYear, setDisplayYear] = useState<string>('2027');
  const [storageKey, setStorageKey] = useState<string | null>(null);

  useEffect(() => {
    const { year, month, day, dateKey } = getBerlinToday();
    if (month !== '01' || day !== '01') return;

    const key = `qc_new_year_seen_${playerId}_${dateKey}`;
    try {
      if (window.localStorage.getItem(key) === '1') return;
    } catch {
      // Ignore storage access errors and still show once per mount
    }

    setDisplayYear(year);
    setStorageKey(key);
    setVisible(true);
  }, [playerId]);

  const handleClose = () => {
    if (storageKey) {
      try {
        window.localStorage.setItem(storageKey, '1');
      } catch {
        // Ignore storage errors
      }
    }
    setVisible(false);
  };

  useEffect(() => {
    if (!visible) return;

    const reducedMotion =
      typeof window !== 'undefined' &&
      window.matchMedia?.('(prefers-reduced-motion: reduce)').matches;
    if (reducedMotion) return;

    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    let width = (canvas.width = window.innerWidth);
    let height = (canvas.height = window.innerHeight);

    const handleResize = () => {
      if (!canvas) return;
      width = canvas.width = window.innerWidth;
      height = canvas.height = window.innerHeight;
    };
    window.addEventListener('resize', handleResize);

    const createPiece = (initialSpread: boolean): ConfettiPiece => ({
      x: Math.random() * width,
      y: initialSpread ? Math.random() * -height : -20 - Math.random() * 80,
      w: 6 + Math.random() * 7,
      h: 4 + Math.random() * 5,
      color: CONFETTI_COLORS[Math.floor(Math.random() * CONFETTI_COLORS.length)],
      vx: (Math.random() - 0.5) * 2.2,
      vy: 2.2 + Math.random() * 3.4,
      tilt: Math.random() * Math.PI * 2,
      tiltSpeed: (Math.random() - 0.5) * 0.22,
      swayPhase: Math.random() * Math.PI * 2,
      swaySpeed: 0.03 + Math.random() * 0.04,
      opacity: 0.85 + Math.random() * 0.15,
    });

    const count = width < 640 ? 95 : 160;
    const pieces: ConfettiPiece[] = Array.from({ length: count }, () => createPiece(true));

    const startTime = performance.now();
    const spawnDurationMs = 4500;
    let frameId = 0;

    const render = (now: number) => {
      const elapsed = now - startTime;
      const keepSpawning = elapsed < spawnDurationMs;
      ctx.clearRect(0, 0, width, height);

      let alive = 0;
      for (const p of pieces) {
        p.swayPhase += p.swaySpeed;
        p.x += p.vx + Math.sin(p.swayPhase) * 1.1;
        p.y += p.vy;
        p.tilt += p.tiltSpeed;

        if (p.y > height + 24) {
          if (keepSpawning) {
            Object.assign(p, createPiece(false));
            alive += 1;
          }
          continue;
        }

        alive += 1;
        const flip = Math.cos(p.tilt);
        ctx.save();
        ctx.translate(p.x, p.y);
        ctx.rotate(p.tilt * 0.35);
        ctx.scale(1, Math.abs(flip) < 0.2 ? 0.2 : flip);
        ctx.globalAlpha = p.opacity;
        ctx.fillStyle = p.color;
        ctx.fillRect(-p.w / 2, -p.h / 2, p.w, p.h);
        ctx.restore();
      }

      if (alive > 0) {
        frameId = window.requestAnimationFrame(render);
      }
    };

    frameId = window.requestAnimationFrame(render);

    return () => {
      window.cancelAnimationFrame(frameId);
      window.removeEventListener('resize', handleResize);
    };
  }, [visible]);

  useEffect(() => {
    if (!visible) return;
    const onKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') handleClose();
    };
    window.addEventListener('keydown', onKeyDown);
    return () => window.removeEventListener('keydown', onKeyDown);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [visible, storageKey]);

  if (!visible) return null;

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center p-4"
      role="dialog"
      aria-modal="true"
      aria-labelledby="new-year-title"
    >
      {/* Dimmed backdrop */}
      <button
        type="button"
        onClick={handleClose}
        aria-label="Neujahrsgruß schließen"
        className="absolute inset-0 bg-slate-950/55 backdrop-blur-[2px]"
      />

      {/* Confetti Canvas */}
      <canvas
        ref={canvasRef}
        className="pointer-events-none fixed inset-0 z-[51] h-full w-full"
        aria-hidden="true"
      />

      {/* Celebration Card */}
      <div className="relative z-[52] w-full max-w-sm animate-fade-in overflow-hidden rounded-3xl border border-amber-300/60 bg-white p-6 text-center shadow-2xl dark:border-amber-400/35 dark:bg-slate-900">
        <button
          type="button"
          onClick={handleClose}
          className="absolute right-3.5 top-3.5 inline-flex h-8 w-8 items-center justify-center rounded-full text-ink-muted transition-colors hover:bg-slate-100 hover:text-ink dark:hover:bg-slate-800"
          aria-label="Schließen"
        >
          <X className="h-4 w-4" />
        </button>

        <div className="mx-auto mb-3 inline-flex h-14 w-14 items-center justify-center rounded-2xl bg-amber-100 text-amber-600 shadow-inner dark:bg-amber-500/20 dark:text-amber-300">
          <Sparkles className="h-7 w-7" />
        </div>

        <p className="text-xs font-bold uppercase tracking-[0.18em] text-brand-dark">
          Frohes Neues Jahr
        </p>
        <h2
          id="new-year-title"
          className="mt-1 text-3xl font-extrabold tracking-tight text-ink"
        >
          Happy New Year!
        </h2>
        <p className="mt-1 text-lg font-bold text-amber-500 dark:text-amber-300">
          {displayYear}
        </p>
        <p className="mt-3 text-sm leading-relaxed text-ink-muted">
          Alles Gute, Gesundheit und viele starke Quiz-Runden im neuen Jahr,{' '}
          <strong className="text-ink">{playerName}</strong>!
        </p>

        <button
          type="button"
          onClick={handleClose}
          className="btn-primary mt-6 w-full py-3 text-sm"
        >
          Auf geht&apos;s {displayYear}!
        </button>
      </div>
    </div>
  );
};
