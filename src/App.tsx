import React, { useCallback, useEffect, useState } from 'react';
import { HashRouter, Navigate, Route, Routes } from 'react-router-dom';
import { KeyRound, LogOut } from 'lucide-react';
import { APP_CONFIG } from './config';
import { api } from './lib/api';
import {
  clearStoredPlayer,
  loadStoredPlayer,
  savePendingRef,
  saveStoredPlayer,
} from './lib/storage';
import {
  applyTheme,
  getStoredTheme,
  saveThemePreference,
  type ThemePreference,
} from './lib/theme';
import { SetupNotice } from './components/SetupNotice';
import { AvatarProvider } from './lib/avatarStore';
import { Layout } from './components/Layout';
import { ProfileModal } from './components/ProfileModal';
import { InviteModal } from './components/InviteModal';
import { FeedbackModal } from './components/FeedbackModal';
import { HelpModal } from './components/HelpModal';
import { NewYearCelebration } from './components/NewYearCelebration';
import { WinnerCelebration } from './components/WinnerCelebration';
import { OnboardingView } from './views/OnboardingView';
import { HomeView } from './views/HomeView';
import { SoloView } from './views/SoloView';
import { DailyChallengeView } from './views/DailyChallengeView';
import { DuelsView } from './views/DuelsView';
import { LeaderboardView } from './views/LeaderboardView';
import { AdminView } from './views/AdminView';
import type { HeartsSummary, PlayerProfile } from './types';

function extractRefFromUrl(): string | null {
  try {
    const searchParams = new URLSearchParams(window.location.search);
    const fromSearch = searchParams.get('ref');
    if (fromSearch) return fromSearch;

    const hash = window.location.hash;
    const qIdx = hash.indexOf('?');
    if (qIdx >= 0) {
      const hashParams = new URLSearchParams(hash.slice(qIdx + 1));
      return hashParams.get('ref');
    }
  } catch {
    // Ignore malformed URLs
  }
  return null;
}

export const App: React.FC = () => {
  const [player, setPlayer] = useState<PlayerProfile | null>(() => loadStoredPlayer());
  const [profileOpen, setProfileOpen] = useState(false);
  const [inviteOpen, setInviteOpen] = useState(false);
  const [feedbackOpen, setFeedbackOpen] = useState(false);
  const [helpOpen, setHelpOpen] = useState(false);
  const [codeChangedNotice, setCodeChangedNotice] = useState(false);
  const [activeDuelTurns, setActiveDuelTurns] = useState(0);
  const [heartsSummary, setHeartsSummary] = useState<HeartsSummary | null>(null);
  const [themePref, setThemePref] = useState<ThemePreference>(() => getStoredTheme());
  const [isDark, setIsDark] = useState<boolean>(() => applyTheme(getStoredTheme()));

  useEffect(() => {
    setIsDark(applyTheme(themePref));
    if (themePref !== 'system' || !window.matchMedia) return;
    const media = window.matchMedia('(prefers-color-scheme: dark)');
    const listener = () => setIsDark(applyTheme('system'));
    media.addEventListener?.('change', listener);
    return () => media.removeEventListener?.('change', listener);
  }, [themePref]);

  const handleToggleTheme = useCallback(() => {
    const next: ThemePreference = isDark ? 'light' : 'dark';
    setThemePref(next);
    setIsDark(saveThemePreference(next));
  }, [isDark]);

  useEffect(() => {
    const ref = extractRefFromUrl();
    if (ref) {
      savePendingRef(ref);
    }
  }, []);

  useEffect(() => {
    if (!player || !APP_CONFIG.isConfigured) return;
    let active = true;

    const countActionableDuels = (
      duelList: Awaited<ReturnType<typeof api.listUserDuels>>
    ) =>
      duelList.filter((d) => {
        if (d.status === 'pending' && d.opponent_id === player.id) return true;
        if (d.status === 'active') {
          if (d.my_next_round !== null && d.my_next_round !== undefined) return true;
          if (d.close_deadline_at && d.close_announced_by !== player.id) return true;
        }
        return false;
      }).length;

    const syncNotifications = async () => {
      const [hearts, duelList] = await Promise.all([
        api.getMyHearts(player.id).catch(() => null),
        api.listUserDuels(player.id).catch(() => null),
      ]);
      if (!active) return;
      if (hearts) {
        setHeartsSummary(hearts);
      }
      if (duelList) {
        setActiveDuelTurns(countActionableDuels(duelList));
      }
    };

    const syncActivity = async () => {
      const ts = await api.touchPlayerActivity(player.id);
      if (!active || !ts) return;
      setPlayer((prev) => {
        if (!prev || prev.id !== player.id) return prev;
        const updated = { ...prev, last_active_at: ts };
        saveStoredPlayer(updated);
        return updated;
      });
    };

    void syncActivity();
    void syncNotifications();

    const activityInterval = window.setInterval(() => {
      if (document.visibilityState === 'visible') {
        void api.touchPlayerActivity(player.id);
      }
    }, 120_000);

    const notifInterval = window.setInterval(() => {
      if (document.visibilityState === 'visible') {
        void syncNotifications();
      }
    }, 25_000);

    const onVisible = () => {
      if (document.visibilityState === 'visible') {
        void api.touchPlayerActivity(player.id);
        void syncNotifications();
      }
    };
    const onFocus = () => {
      void syncNotifications();
    };
    const onAuthInvalid = () => {
      if (active) setCodeChangedNotice(true);
    };
    document.addEventListener('visibilitychange', onVisible);
    window.addEventListener('focus', onFocus);
    window.addEventListener('qc:player-auth-invalid', onAuthInvalid);

    return () => {
      active = false;
      window.clearInterval(activityInterval);
      window.clearInterval(notifInterval);
      document.removeEventListener('visibilitychange', onVisible);
      window.removeEventListener('focus', onFocus);
      window.removeEventListener('qc:player-auth-invalid', onAuthInvalid);
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [player?.id]);

  const handleDuelsChanged = useCallback((count: number) => {
    setActiveDuelTurns(count);
  }, []);

  const handleHeartsRead = useCallback((updated: HeartsSummary) => {
    setHeartsSummary(updated);
  }, []);

  const handleAuthenticated = (profile: PlayerProfile) => {
    setCodeChangedNotice(false);
    window.history.replaceState(null, '', '#/');
    window.location.hash = '#/';
    setPlayer(profile);
  };

  if (!APP_CONFIG.isConfigured) {
    return <SetupNotice />;
  }

  if (!player) {
    return <OnboardingView onAuthenticated={handleAuthenticated} />;
  }

  const handleLogout = () => {
    clearStoredPlayer();
    setCodeChangedNotice(false);
    setProfileOpen(false);
    setInviteOpen(false);
    setFeedbackOpen(false);
    setHelpOpen(false);
    setHeartsSummary(null);
    window.history.replaceState(null, '', '#/');
    window.location.hash = '#/';
    setPlayer(null);
  };

  return (
    <AvatarProvider enabled={Boolean(player)}>
    <HashRouter>
      <Layout
        player={player}
        activeDuelTurns={activeDuelTurns}
        unreadHearts={heartsSummary?.unread_count ?? 0}
        isDark={isDark}
        onToggleTheme={handleToggleTheme}
        onOpenHelp={() => setHelpOpen(true)}
        onOpenProfile={() => setProfileOpen(true)}
      >
        <Routes>
          <Route
            path="/"
            element={
              <HomeView
                player={player}
                heartsSummary={heartsSummary}
                onDuelsChanged={handleDuelsChanged}
                onOpenFeedback={() => setFeedbackOpen(true)}
                onOpenProfile={() => setProfileOpen(true)}
              />
            }
          />
          <Route path="/solo" element={<SoloView player={player} />} />
          <Route path="/daily" element={<DailyChallengeView player={player} />} />
          <Route
            path="/duels"
            element={<DuelsView player={player} onDuelsChanged={handleDuelsChanged} />}
          />
          <Route path="/highscores" element={<LeaderboardView player={player} />} />
          <Route path="/admin" element={<AdminView />} />
          <Route path="*" element={<Navigate to="/" replace />} />
        </Routes>
      </Layout>

      {profileOpen && (
        <ProfileModal
          player={player}
          heartsSummary={heartsSummary}
          onHeartsRead={handleHeartsRead}
          onClose={() => setProfileOpen(false)}
          onLogout={handleLogout}
          onPlayerUpdated={(updated) => setPlayer(updated)}
          onOpenInvite={() => {
            setProfileOpen(false);
            setInviteOpen(true);
          }}
          onOpenFeedback={() => {
            setProfileOpen(false);
            setFeedbackOpen(true);
          }}
        />
      )}

      {inviteOpen && (
        <InviteModal player={player} onClose={() => setInviteOpen(false)} />
      )}

      {feedbackOpen && (
        <FeedbackModal player={player} onClose={() => setFeedbackOpen(false)} />
      )}

      {helpOpen && <HelpModal onClose={() => setHelpOpen(false)} />}

      {!codeChangedNotice && (
        <>
          <NewYearCelebration playerId={player.id} playerName={player.name} />
          <WinnerCelebration playerId={player.id} playerName={player.name} />
        </>
      )}

      {codeChangedNotice && (
        <div
          className="fixed inset-0 z-[60] flex items-center justify-center bg-slate-900/60 p-4 backdrop-blur-sm"
          role="alertdialog"
          aria-modal="true"
          aria-labelledby="code-changed-title"
        >
          <div className="card w-full max-w-md space-y-4 p-6 text-center shadow-xl animate-fade-in">
            <div className="mx-auto flex h-12 w-12 items-center justify-center rounded-2xl bg-amber-100 text-amber-600 dark:bg-amber-900/40 dark:text-amber-300">
              <KeyRound className="h-6 w-6" />
            </div>
            <h2 id="code-changed-title" className="text-lg font-extrabold text-ink">
              Wiederherstellungscode geändert
            </h2>
            <p className="text-sm leading-relaxed text-ink-muted">
              Dein Wiederherstellungscode wurde geändert. Bitte logge dich aus und melde dich mit
              deinem neuen Code wieder an, damit dein Profil neu geladen wird.
            </p>
            <button type="button" onClick={handleLogout} className="btn-primary w-full">
              <LogOut className="h-4 w-4" />
              <span>Jetzt ausloggen &amp; neu anmelden</span>
            </button>
          </div>
        </div>
      )}
    </HashRouter>
    </AvatarProvider>
  );
};

export default App;
