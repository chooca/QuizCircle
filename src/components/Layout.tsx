import React from 'react';
import { NavLink } from 'react-router-dom';
import {
  Home,
  Swords,
  Trophy,
  ShieldCheck,
  User,
  Zap,
} from 'lucide-react';
import { APP_CONFIG } from '../config';
import type { PlayerProfile } from '../types';

interface LayoutProps {
  player: PlayerProfile;
  onOpenProfile: () => void;
  activeDuelTurns?: number;
  children: React.ReactNode;
}

const NAV_ITEMS = [
  { to: '/', label: 'Start', icon: Home, end: true },
  { to: '/solo', label: 'Solo', icon: Zap, end: false },
  { to: '/duels', label: 'Duelle', icon: Swords, end: false },
  { to: '/highscores', label: 'Highscore', icon: Trophy, end: false },
  { to: '/admin', label: 'Admin', icon: ShieldCheck, end: false },
];

export const Layout: React.FC<LayoutProps> = ({
  player,
  onOpenProfile,
  activeDuelTurns = 0,
  children,
}) => {
  return (
    <div className="min-h-screen bg-canvas text-ink flex flex-col">
      {/* Top Bar */}
      <header className="sticky top-0 z-30 border-b border-slate-200/80 bg-white/95 backdrop-blur-sm">
        <div className="mx-auto flex h-16 max-w-4xl items-center justify-between px-4">
          <div className="flex items-center gap-2.5">
            <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-brand text-white">
              <Zap className="h-5 w-5" strokeWidth={2.2} />
            </div>
            <div className="leading-tight">
              <div className="text-base font-bold tracking-tight text-ink">
                {APP_CONFIG.appName}
              </div>
              <div className="hidden text-[11px] font-medium text-ink-subtle sm:block">
                {APP_CONFIG.appTagline}
              </div>
            </div>
          </div>

          {/* Desktop Navigation */}
          <nav className="hidden items-center gap-1 md:flex" aria-label="Hauptnavigation">
            {NAV_ITEMS.map(({ to, label, icon: Icon, end }) => (
              <NavLink
                key={to}
                to={to}
                end={end}
                className={({ isActive }) =>
                  `relative inline-flex items-center gap-2 rounded-xl px-3.5 py-2 text-sm font-medium transition-colors ${
                    isActive
                      ? 'bg-brand-soft/70 text-brand-dark'
                      : 'text-ink-muted hover:bg-slate-100 hover:text-ink'
                  }`
                }
              >
                <Icon className="h-4 w-4" strokeWidth={2} />
                <span>{label}</span>
                {to === '/duels' && activeDuelTurns > 0 && (
                  <span className="ml-0.5 inline-flex h-5 min-w-[20px] items-center justify-center rounded-full bg-brand px-1.5 text-[11px] font-bold text-white">
                    {activeDuelTurns}
                  </span>
                )}
              </NavLink>
            ))}
          </nav>

          {/* Player Chip */}
          <button
            type="button"
            onClick={onOpenProfile}
            className="inline-flex items-center gap-2 rounded-xl border border-slate-200 bg-white px-3 py-1.5 text-sm font-medium text-ink transition-colors hover:bg-slate-50"
            title="Profil & Wiederherstellungscode"
          >
            <User className="h-4 w-4 text-ink-muted" strokeWidth={2} />
            <span className="max-w-[110px] truncate sm:max-w-[150px]">{player.name}</span>
          </button>
        </div>
      </header>

      {/* Main Content */}
      <main className="mx-auto w-full max-w-4xl flex-1 px-4 pb-24 pt-5 md:pb-10">
        {children}
      </main>

      {/* Mobile Bottom Navigation */}
      <nav
        className="fixed bottom-0 left-0 right-0 z-30 border-t border-slate-200 bg-white/95 backdrop-blur-sm md:hidden"
        aria-label="Mobile Navigation"
      >
        <div className="mx-auto grid max-w-md grid-cols-5">
          {NAV_ITEMS.map(({ to, label, icon: Icon, end }) => (
            <NavLink
              key={to}
              to={to}
              end={end}
              className={({ isActive }) =>
                `relative flex flex-col items-center justify-center gap-1 py-2.5 text-[11px] font-medium transition-colors ${
                  isActive ? 'text-brand' : 'text-ink-subtle hover:text-ink'
                }`
              }
            >
              <Icon className="h-5 w-5" strokeWidth={2} />
              <span>{label}</span>
              {to === '/duels' && activeDuelTurns > 0 && (
                <span className="absolute right-3 top-1.5 inline-flex h-4 min-w-[16px] items-center justify-center rounded-full bg-brand px-1 text-[10px] font-bold text-white">
                  {activeDuelTurns}
                </span>
              )}
            </NavLink>
          ))}
        </div>
      </nav>
    </div>
  );
};
