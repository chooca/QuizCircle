import React, { useCallback, useState } from 'react';
import { HashRouter, Navigate, Route, Routes } from 'react-router-dom';
import { APP_CONFIG } from './config';
import { clearStoredPlayer, loadStoredPlayer } from './lib/storage';
import { SetupNotice } from './components/SetupNotice';
import { Layout } from './components/Layout';
import { ProfileModal } from './components/ProfileModal';
import { OnboardingView } from './views/OnboardingView';
import { HomeView } from './views/HomeView';
import { SoloView } from './views/SoloView';
import { DuelsView } from './views/DuelsView';
import { LeaderboardView } from './views/LeaderboardView';
import { AdminView } from './views/AdminView';
import type { PlayerProfile } from './types';

export const App: React.FC = () => {
  const [player, setPlayer] = useState<PlayerProfile | null>(() => loadStoredPlayer());
  const [profileOpen, setProfileOpen] = useState(false);
  const [activeDuelTurns, setActiveDuelTurns] = useState(0);

  const handleDuelsChanged = useCallback((count: number) => {
    setActiveDuelTurns(count);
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
    window.history.replaceState(null, '', '#/');
    window.location.hash = '#/';
    setPlayer(null);
  };

  return (
    <HashRouter>
      <Layout
        player={player}
        activeDuelTurns={activeDuelTurns}
        onOpenProfile={() => setProfileOpen(true)}
      >
        <Routes>
          <Route
            path="/"
            element={<HomeView player={player} onDuelsChanged={handleDuelsChanged} />}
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
          onClose={() => setProfileOpen(false)}
          onLogout={handleLogout}
          onPlayerUpdated={(updated) => setPlayer(updated)}
        />
      )}
    </HashRouter>
  );
};

export default App;
