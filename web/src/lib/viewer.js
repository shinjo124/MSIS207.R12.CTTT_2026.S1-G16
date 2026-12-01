import { useSyncExternalStore } from 'react';

// What the signed-in account may do, from /api/auth/me: moderators see moderation tools,
// banned accounts see a notice instead of the composer. Signed-out visitors get the defaults.
const SIGNED_OUT = Object.freeze({ id: null, isModerator: false, banned: false, displayName: '', username: null, email: '', avatarUrl: null });
let viewer = SIGNED_OUT;
const listeners = new Set();

export function setViewer(profile) {
  viewer = profile ? Object.freeze({
    id: Number(profile.id) || null, isModerator: Boolean(profile.isModerator), banned: Boolean(profile.banned),
    displayName: profile.displayName || '', username: profile.username || null, email: profile.email || '', avatarUrl: profile.avatarUrl || null,
  }) : SIGNED_OUT;
  listeners.forEach((listener) => listener());
}

function subscribe(listener) {
  listeners.add(listener);
  return () => listeners.delete(listener);
}

export function useViewer() {
  return useSyncExternalStore(subscribe, () => viewer, () => SIGNED_OUT);
}
