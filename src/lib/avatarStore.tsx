import React, { createContext, useCallback, useContext, useEffect, useMemo, useState } from 'react';
import { api } from './api';
import type { WinnerBadgeInfo } from '../types';

interface AvatarStoreValue {
  byUserId: Record<string, string>;
  byName: Record<string, string>;
  getAvatarKey: (userId?: string | null, name?: string | null) => string | null;
  getWinnerBadge: (userId?: string | null, name?: string | null) => WinnerBadgeInfo | null;
  getChampionYear: (userId?: string | null, name?: string | null) => number | null;
  setPlayerAvatar: (userId: string, name: string, avatarKey: string | null) => void;
  refreshAvatars: () => Promise<void>;
}

const AvatarContext = createContext<AvatarStoreValue>({
  byUserId: {},
  byName: {},
  getAvatarKey: () => null,
  getWinnerBadge: () => null,
  getChampionYear: () => null,
  setPlayerAvatar: () => {},
  refreshAvatars: async () => {},
});

export const AvatarProvider: React.FC<{
  children: React.ReactNode;
  enabled?: boolean;
}> = ({ children, enabled = true }) => {
  const [byUserId, setByUserId] = useState<Record<string, string>>({});
  const [byName, setByName] = useState<Record<string, string>>({});
  const [badgeByUserId, setBadgeByUserId] = useState<Record<string, WinnerBadgeInfo>>({});
  const [badgeByName, setBadgeByName] = useState<Record<string, WinnerBadgeInfo>>({});

  const refreshAvatars = useCallback(async () => {
    if (!enabled) return;
    try {
      const [rows, badges] = await Promise.all([
        api.getPlayerAvatars(),
        api.getCurrentWinnerBadges(),
      ]);
      const nextById: Record<string, string> = {};
      const nextByName: Record<string, string> = {};
      for (const row of rows) {
        if (row.avatar_key) {
          nextById[row.user_id] = row.avatar_key;
          if (row.player_name) {
            nextByName[row.player_name.trim().toLowerCase()] = row.avatar_key;
          }
        }
      }
      setByUserId(nextById);
      setByName(nextByName);

      const nextBadgeId: Record<string, WinnerBadgeInfo> = {};
      const nextBadgeName: Record<string, WinnerBadgeInfo> = {};
      for (const badge of badges) {
        if (badge.user_id) {
          nextBadgeId[badge.user_id] = badge;
        }
        if (badge.player_name) {
          nextBadgeName[badge.player_name.trim().toLowerCase()] = badge;
        }
      }
      setBadgeByUserId(nextBadgeId);
      setBadgeByName(nextBadgeName);
    } catch {
      // Fallback-Avatare werden deterministisch gerendert
    }
  }, [enabled]);

  useEffect(() => {
    void refreshAvatars();
  }, [refreshAvatars]);

  const setPlayerAvatar = useCallback(
    (userId: string, name: string, avatarKey: string | null) => {
      const lowerName = name.trim().toLowerCase();
      setByUserId((prev) => {
        const next = { ...prev };
        if (avatarKey) {
          next[userId] = avatarKey;
        } else {
          delete next[userId];
        }
        return next;
      });
      if (lowerName) {
        setByName((prev) => {
          const next = { ...prev };
          if (avatarKey) {
            next[lowerName] = avatarKey;
          } else {
            delete next[lowerName];
          }
          return next;
        });
      }
    },
    []
  );

  const getAvatarKey = useCallback(
    (userId?: string | null, name?: string | null): string | null => {
      if (userId && byUserId[userId]) return byUserId[userId];
      if (name) {
        const key = name.trim().toLowerCase();
        if (byName[key]) return byName[key];
      }
      return null;
    },
    [byUserId, byName]
  );

  const getWinnerBadge = useCallback(
    (userId?: string | null, name?: string | null): WinnerBadgeInfo | null => {
      if (userId && badgeByUserId[userId]) return badgeByUserId[userId];
      if (name) {
        const key = name.trim().toLowerCase();
        if (badgeByName[key]) return badgeByName[key];
      }
      return null;
    },
    [badgeByUserId, badgeByName]
  );

  const getChampionYear = useCallback(
    (userId?: string | null, name?: string | null): number | null => {
      const badge = getWinnerBadge(userId, name);
      if (badge && badge.badge_kind === 'yearly') {
        const y = Number(badge.period_label);
        return Number.isFinite(y) ? y : null;
      }
      return null;
    },
    [getWinnerBadge]
  );

  const value = useMemo<AvatarStoreValue>(
    () => ({
      byUserId,
      byName,
      getAvatarKey,
      getWinnerBadge,
      getChampionYear,
      setPlayerAvatar,
      refreshAvatars,
    }),
    [
      byUserId,
      byName,
      getAvatarKey,
      getWinnerBadge,
      getChampionYear,
      setPlayerAvatar,
      refreshAvatars,
    ]
  );

  return <AvatarContext.Provider value={value}>{children}</AvatarContext.Provider>;
};

export function useAvatars(): AvatarStoreValue {
  return useContext(AvatarContext);
}
