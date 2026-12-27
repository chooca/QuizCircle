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

const REF_KEY = 'quizrunde_pending_ref_v1';

export function savePendingRef(inviterId: string): void {
  const clean = inviterId.trim();
  if (/^[0-9a-f-]{36}$/i.test(clean)) {
    localStorage.setItem(REF_KEY, clean);
  }
}

export function loadPendingRef(): string | null {
  try {
    const val = localStorage.getItem(REF_KEY);
    return val && /^[0-9a-f-]{36}$/i.test(val) ? val : null;
  } catch {
    return null;
  }
}

export function clearPendingRef(): void {
  localStorage.removeItem(REF_KEY);
}
