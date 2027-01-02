import React, { useEffect, useState } from 'react';
import { NavLink, useLocation } from 'react-router-dom';
import {
  Home,
  Swords,
  Trophy,
  Settings,
  Zap,
  Moon,
  Sun,
  HelpCircle,
  ShieldCheck,
} from 'lucide-react';
import { APP_CONFIG } from '../config';
import { useAvatars } from '../lib/avatarStore';
import { AppLogo } from './AppLogo';
import { PlayerAvatar } from './PlayerAvatar';
import { ChampionCrown } from './ChampionCrown';
import { PrivacyModal } from './PrivacyModal';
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
  const { pathname } = useLocation();
  const [privacyOpen, setPrivacyOpen] = useState(false);
  const { getAvatarKey } = useAvatars();

  const scrollToTop = () => {
    window.scrollTo(0, 0);
  };

  useEffect(() => {
    window.scrollTo(0, 0);
  }, [pathname]);

  return (
    <div className="min-h-screen bg-canvas text-ink flex flex-col">
      {/* Top Bar */}
      <header className="sticky top-0 z-30 border-b border-borderline bg-white/95 backdrop-blur-sm">
        <div className="mx-auto flex h-14 max-w-4xl items-center justify-between gap-2 px-3 sm:px-4 md:h-16">
          <div className="flex min-w-0 items-center gap-1 sm:gap-1.5">
            <AppLogo className="h-8 w-8 shrink-0 sm:h-9 sm:w-9" />
            <div className="min-w-0 leading-tight">
              <div className="truncate text-[15px] font-bold tracking-tight text-ink sm:text-base">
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
                onClick={scrollToTop}
                className={({ isActive }) =>
                  `relative inline-flex items-center gap-2 rounded-xl px-3 py-2 text-sm font-medium transition-colors ${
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

          {/* Subtle Utility Icons & Player Chip */}
          <div className="flex shrink-0 items-center gap-0">
            <NavLink
              to="/admin"
              className={({ isActive }) =>
                `inline-flex h-8 w-6 items-center justify-center rounded-lg transition-colors sm:h-9 sm:w-[26px] sm:rounded-xl ${
                  isActive
                    ? 'bg-surface text-brand-dark'
                    : 'text-ink-muted hover:bg-surface/80 hover:text-ink'
                }`
              }
              title="Admin-Bereich"
              aria-label="Admin-Bereich"
            >
              <Settings className="h-[18px] w-[18px]" strokeWidth={1.9} />
            </NavLink>

            {onToggleTheme && (
              <button
                type="button"
                onClick={onToggleTheme}
                className="inline-flex h-8 w-6 items-center justify-center rounded-lg text-ink-muted transition-colors hover:bg-surface/80 hover:text-ink sm:h-9 sm:w-[26px] sm:rounded-xl"
                title={isDark ? 'Zu hellem Modus wechseln' : 'Zu dunklem Modus wechseln'}
                aria-label={isDark ? 'Hellen Modus aktivieren' : 'Dunklen Modus aktivieren'}
              >
                {isDark ? (
                  <Sun className="h-[18px] w-[18px] text-amber-400" strokeWidth={1.9} />
                ) : (
                  <Moon className="h-[18px] w-[18px]" strokeWidth={1.9} />
                )}
              </button>
            )}

            {onOpenHelp && (
              <button
                type="button"
                onClick={onOpenHelp}
                className="inline-flex h-8 w-6 items-center justify-center rounded-lg text-ink-muted transition-colors hover:bg-surface/80 hover:text-ink sm:h-9 sm:w-[26px] sm:rounded-xl"
                title="Spielanleitung"
                aria-label="Spielanleitung öffnen"
              >
                <HelpCircle className="h-[18px] w-[18px]" strokeWidth={1.9} />
              </button>
            )}

            <span className="ml-[3px] mr-1.5 h-5 w-px bg-borderline sm:ml-1 sm:mr-2" aria-hidden="true" />

            <button
              type="button"
              onClick={onOpenProfile}
              className="relative inline-flex items-center gap-1.5 rounded-full border border-borderline bg-white pl-1.5 pr-2.5 py-1 text-sm font-medium text-ink transition-colors hover:bg-surface sm:gap-2 sm:pl-1.5 sm:pr-3"
              title="Profil, Avatar, Herzen & Wiederherstellungscode"
            >
              <PlayerAvatar
                avatarKey={player.avatar_key ?? getAvatarKey(player.id, player.name)}
                seed={player.id || player.name}
                name={player.name}
                size={24}
              />
              <span className="max-w-[78px] truncate sm:max-w-[140px]">{player.name}</span>
              <ChampionCrown userId={player.id} name={player.name} compact />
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
      <main className="mx-auto w-full max-w-4xl flex-1 px-4 pb-20 pt-3 sm:pt-5 md:pb-6">
        {children}
        <footer className="mt-8 border-t border-borderline/60 pt-4 text-center text-[11px] text-ink-subtle">
          <button
            type="button"
            onClick={() => setPrivacyOpen(true)}
            className="inline-flex items-center gap-1 rounded-lg px-2 py-1 font-medium text-ink-subtle transition-colors hover:bg-surface hover:text-ink"
          >
            <ShieldCheck className="h-3.5 w-3.5 text-brand" />
            <span>Datenschutz &amp; Hinweis</span>
          </button>
        </footer>
      </main>

      {privacyOpen && <PrivacyModal onClose={() => setPrivacyOpen(false)} />}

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
              onClick={scrollToTop}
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
