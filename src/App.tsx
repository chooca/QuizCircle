import React, { useCallback, useEffect, useState } from 'react';
import { HashRouter, Navigate, Route, Routes } from 'react-router-dom';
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
import { Layout } from './components/Layout';
import { ProfileModal } from './components/ProfileModal';
import { InviteModal } from './components/InviteModal';
import { FeedbackModal } from './components/FeedbackModal';
import { OnboardingView } from './views/OnboardingView';
import { HomeView } from './views/HomeView';
import { SoloView } from './views/SoloView';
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
    const syncPlayer = async () => {
      const [ts, hearts] = await Promise.all([
        api.touchPlayerActivity(player.id),
        api.getMyHearts(player.id).catch(() => null),
      ]);
      if (!active) return;
      if (ts) {
        setPlayer((prev) => {
          if (!prev || prev.id !== player.id) return prev;
          const updated = { ...prev, last_active_at: ts };
          saveStoredPlayer(updated);
          return updated;
        });
      }
      if (hearts) {
        setHeartsSummary(hearts);
      }
    };
    void syncPlayer();

    const interval = window.setInterval(() => {
      if (document.visibilityState === 'visible') {
        void api.touchPlayerActivity(player.id);
      }
    }, 120_000);

    const onVisible = () => {
      if (document.visibilityState === 'visible') {
        void api.touchPlayerActivity(player.id);
      }
    };
    document.addEventListener('visibilitychange', onVisible);

    return () => {
      active = false;
      window.clearInterval(interval);
      document.removeEventListener('visibilitychange', onVisible);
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
    setProfileOpen(false);
    setInviteOpen(false);
    setFeedbackOpen(false);
    setHeartsSummary(null);
    window.history.replaceState(null, '', '#/');
    window.location.hash = '#/';
    setPlayer(null);
  };

  return (
    <HashRouter>
      <Layout
        player={player}
        activeDuelTurns={activeDuelTurns}
        unreadHearts={heartsSummary?.unread_count ?? 0}
        isDark={isDark}
        onToggleTheme={handleToggleTheme}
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
    </HashRouter>
  );
};

export default App;
