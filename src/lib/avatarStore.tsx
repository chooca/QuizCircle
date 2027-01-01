import React, { createContext, useCallback, useContext, useEffect, useMemo, useState } from 'react';
import { api } from './api';

interface AvatarStoreValue {
  byUserId: Record<string, string>;
  byName: Record<string, string>;
  getAvatarKey: (userId?: string | null, name?: string | null) => string | null;
  getChampionYear: (userId?: string | null, name?: string | null) => number | null;
  setPlayerAvatar: (userId: string, name: string, avatarKey: string | null) => void;
  refreshAvatars: () => Promise<void>;
}

const AvatarContext = createContext<AvatarStoreValue>({
  byUserId: {},
  byName: {},
  getAvatarKey: () => null,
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
  const [championByUserId, setChampionByUserId] = useState<Record<string, number>>({});
  const [championByName, setChampionByName] = useState<Record<string, number>>({});

  const refreshAvatars = useCallback(async () => {
    if (!enabled) return;
    try {
      const [rows, champions] = await Promise.all([
        api.getPlayerAvatars(),
        api.getYearlyChampions(),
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

      const nextChampId: Record<string, number> = {};
      const nextChampName: Record<string, number> = {};
      for (const champ of champions) {
        if (champ.user_id && champ.award_year) {
          nextChampId[champ.user_id] = champ.award_year;
        }
        if (champ.player_name && champ.award_year) {
          nextChampName[champ.player_name.trim().toLowerCase()] = champ.award_year;
        }
      }
      setChampionByUserId(nextChampId);
      setChampionByName(nextChampName);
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

  const getChampionYear = useCallback(
    (userId?: string | null, name?: string | null): number | null => {
      if (userId && championByUserId[userId]) return championByUserId[userId];
      if (name) {
        const key = name.trim().toLowerCase();
        if (championByName[key]) return championByName[key];
      }
      return null;
    },
    [championByUserId, championByName]
  );

  const value = useMemo<AvatarStoreValue>(
    () => ({
      byUserId,
      byName,
      getAvatarKey,
      getChampionYear,
      setPlayerAvatar,
      refreshAvatars,
    }),
    [byUserId, byName, getAvatarKey, getChampionYear, setPlayerAvatar, refreshAvatars]
  );

  return <AvatarContext.Provider value={value}>{children}</AvatarContext.Provider>;
};

export function useAvatars(): AvatarStoreValue {
  return useContext(AvatarContext);
}
