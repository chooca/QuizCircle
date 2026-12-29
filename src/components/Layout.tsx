import React from 'react';
import { NavLink } from 'react-router-dom';
import {
  Home,
  Swords,
  Trophy,
  Settings,
  User,
  Zap,
  Moon,
  Sun,
  HelpCircle,
} from 'lucide-react';
import { APP_CONFIG } from '../config';
import { AppLogo } from './AppLogo';
import type { PlayerProfile } from '../types';

interface LayoutProps {
  player: PlayerProfile;
  onOpenProfile: () => void;
  onOpenHelp?: () => void;
  activeDuelTurns?: number;
  unreadHearts?: number;
  isDark?: boolean;
  onToggleTheme?: () => void;
  children: React.ReactNode;
}

const NAV_ITEMS = [
  { to: '/', label: 'Start', icon: Home, end: true },
  { to: '/solo', label: 'Solo', icon: Zap, end: false },
  { to: '/duels', label: 'Duelle', icon: Swords, end: false },
  { to: '/highscores', label: 'Highscore', icon: Trophy, end: false },
];

export const Layout: React.FC<LayoutProps> = ({
  player,
  onOpenProfile,
  onOpenHelp,
  activeDuelTurns = 0,
  unreadHearts = 0,
  isDark = false,
  onToggleTheme,
  children,
}) => {
  return (
    <div className="min-h-screen bg-canvas text-ink flex flex-col">
      {/* Top Bar */}
      <header className="sticky top-0 z-30 border-b border-borderline bg-white/95 backdrop-blur-sm">
        <div className="mx-auto flex h-14 max-w-4xl items-center justify-between px-4 md:h-16">
          <div className="flex items-center gap-2.5">
            <AppLogo className="h-9 w-9" />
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
                      ? 'bg-surface text-brand-dark'
                      : 'text-ink-muted hover:bg-surface/60 hover:text-ink'
                  }`
                }
              >
                <Icon className="h-4 w-4" strokeWidth={2} />
                <span>{label}</span>
                {to === '/duels' && activeDuelTurns > 0 && (
                  <span className="ml-0.5 inline-flex h-5 min-w-[20px] items-center justify-center rounded-full bg-accent px-1.5 text-[11px] font-bold text-white">
                    {activeDuelTurns}
                  </span>
                )}
              </NavLink>
            ))}
          </nav>

          {/* Admin Gear, Theme Toggle & Player Chip */}
          <div className="flex items-center gap-1.5 sm:gap-2">
            <NavLink
              to="/admin"
              className={({ isActive }) =>
                `inline-flex h-9 w-9 items-center justify-center rounded-xl border transition-colors ${
                  isActive
                    ? 'border-brand/40 bg-surface text-brand-dark'
                    : 'border-borderline bg-white text-ink-muted hover:bg-surface hover:text-ink'
                }`
              }
              title="Admin-Bereich"
              aria-label="Admin-Bereich"
            >
              <Settings className="h-4 w-4" strokeWidth={2} />
            </NavLink>

            {onToggleTheme && (
              <button
                type="button"
                onClick={onToggleTheme}
                className="inline-flex h-9 w-9 items-center justify-center rounded-xl border border-borderline bg-white text-ink-muted transition-colors hover:bg-surface hover:text-ink"
                title={isDark ? 'Zu hellem Modus wechseln' : 'Zu dunklem Modus wechseln'}
                aria-label={isDark ? 'Hellen Modus aktivieren' : 'Dunklen Modus aktivieren'}
              >
                {isDark ? (
                  <Sun className="h-4 w-4 text-amber-400" strokeWidth={2} />
                ) : (
                  <Moon className="h-4 w-4" strokeWidth={2} />
                )}
              </button>
            )}

            {onOpenHelp && (
              <button
                type="button"
                onClick={onOpenHelp}
                className="inline-flex h-9 w-9 items-center justify-center rounded-xl border border-borderline bg-white text-ink-muted transition-colors hover:bg-surface hover:text-ink"
                title="Spielanleitung"
                aria-label="Spielanleitung öffnen"
              >
                <HelpCircle className="h-4 w-4" strokeWidth={2} />
              </button>
            )}

            <button
              type="button"
              onClick={onOpenProfile}
              className="relative inline-flex items-center gap-1.5 rounded-xl border border-borderline bg-white px-2.5 py-1.5 text-sm font-medium text-ink transition-colors hover:bg-surface sm:gap-2 sm:px-3"
              title="Profil, Herzen & Wiederherstellungscode"
            >
              <User className="h-4 w-4 shrink-0 text-ink-muted" strokeWidth={2} />
              <span className="max-w-[70px] truncate sm:max-w-[150px]">{player.name}</span>
              {unreadHearts > 0 && (
                <span
                  className="absolute -right-1 -top-1 flex h-4 min-w-[16px] items-center justify-center rounded-full bg-rose-500 px-1 text-[10px] font-bold text-white ring-2 ring-white dark:ring-slate-900"
                  aria-label={`${unreadHearts} neue Herzen`}
                >
                  {unreadHearts > 9 ? '9+' : unreadHearts}
                </span>
              )}
            </button>
          </div>
        </div>
      </header>

      {/* Main Content */}
      <main className="mx-auto w-full max-w-4xl flex-1 px-4 pb-20 pt-3 sm:pt-5 md:pb-10">
        {children}
      </main>

      {/* Mobile Bottom Navigation */}
      <nav
        className="fixed bottom-0 left-0 right-0 z-30 border-t border-borderline bg-white/95 backdrop-blur-sm md:hidden"
        aria-label="Mobile Navigation"
      >
        <div className="mx-auto grid max-w-md grid-cols-4">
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
                <span className="absolute right-4 top-1.5 inline-flex h-4 min-w-[16px] items-center justify-center rounded-full bg-accent px-1 text-[10px] font-bold text-white">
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
