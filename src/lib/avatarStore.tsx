import React, { createContext, useCallback, useContext, useEffect, useMemo, useState } from 'react';
import { api } from './api';

interface AvatarStoreValue {
  byUserId: Record<string, string>;
  byName: Record<string, string>;
  getAvatarKey: (userId?: string | null, name?: string | null) => string | null;
  setPlayerAvatar: (userId: string, name: string, avatarKey: string | null) => void;
  refreshAvatars: () => Promise<void>;
}

const AvatarContext = createContext<AvatarStoreValue>({
  byUserId: {},
  byName: {},
  getAvatarKey: () => null,
  setPlayerAvatar: () => {},
  refreshAvatars: async () => {},
});

export const AvatarProvider: React.FC<{
  children: React.ReactNode;
  enabled?: boolean;
}> = ({ children, enabled = true }) => {
  const [byUserId, setByUserId] = useState<Record<string, string>>({});
  const [byName, setByName] = useState<Record<string, string>>({});

  const refreshAvatars = useCallback(async () => {
    if (!enabled) return;
    try {
      const rows = await api.getPlayerAvatars();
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

  const value = useMemo<AvatarStoreValue>(
    () => ({
      byUserId,
      byName,
      getAvatarKey,
      setPlayerAvatar,
      refreshAvatars,
    }),
    [byUserId, byName, getAvatarKey, setPlayerAvatar, refreshAvatars]
  );

  return <AvatarContext.Provider value={value}>{children}</AvatarContext.Provider>;
};

export function useAvatars(): AvatarStoreValue {
  return useContext(AvatarContext);
}
