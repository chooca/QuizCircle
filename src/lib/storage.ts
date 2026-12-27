import type { PlayerProfile } from '../types';

const PLAYER_KEY = 'quizrunde_player_profile_v1';
const GROUP_VERIFIED_KEY = 'quizrunde_group_verified_v1';

export function loadStoredPlayer(): PlayerProfile | null {
  try {
    const raw = localStorage.getItem(PLAYER_KEY);
    if (!raw) return null;
    const parsed = JSON.parse(raw) as PlayerProfile;
    if (parsed && parsed.id && parsed.name && parsed.recovery_code) {
      return parsed;
    }
    return null;
  } catch {
    return null;
  }
}

export function saveStoredPlayer(player: PlayerProfile): void {
  localStorage.setItem(PLAYER_KEY, JSON.stringify(player));
  localStorage.setItem(GROUP_VERIFIED_KEY, 'true');
}

export function clearStoredPlayer(): void {
  localStorage.removeItem(PLAYER_KEY);
}

export function isGroupCodeVerifiedLocally(): boolean {
  return localStorage.getItem(GROUP_VERIFIED_KEY) === 'true';
}

export function setGroupCodeVerifiedLocally(verified: boolean): void {
  if (verified) {
    localStorage.setItem(GROUP_VERIFIED_KEY, 'true');
  } else {
    localStorage.removeItem(GROUP_VERIFIED_KEY);
  }
}
