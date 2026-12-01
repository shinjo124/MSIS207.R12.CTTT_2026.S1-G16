import { useSyncExternalStore } from 'react';

// Tripo's own sign-in session. Google proves who the user is once; the API then issues a 7-day token
// that every request sends as "Authorization: Bearer <token>". It is kept in this browser only.
export const googleClientId = import.meta.env.VITE_GOOGLE_CLIENT_ID || '';
const STORAGE_KEY = 'tripo.session';
const listeners = new Set();

function load() {
  try {
    const saved = JSON.parse(localStorage.getItem(STORAGE_KEY) || 'null');
    if (saved?.token && saved.expiresAt > Date.now()) return saved;
  } catch { /* Private mode or blocked storage: start signed out. */ }
  return null;
}

let session = load();
const emit = () => listeners.forEach((listener) => listener());

export function setSession(next) {
  session = next ? Object.freeze({ token: next.token, expiresAt: Number(next.expiresAt), userId: Number(next.user?.id) || null }) : null;
  try {
    if (session) localStorage.setItem(STORAGE_KEY, JSON.stringify(session));
    else localStorage.removeItem(STORAGE_KEY);
  } catch { /* The session still works until the tab closes. */ }
  emit();
}

export function signOut() {
  setSession(null);
  // Stop Google from signing the same account in again automatically.
  window.google?.accounts?.id?.disableAutoSelect?.();
}

// Same shape as before: an async function the API helper awaits. Null means "signed out".
export async function getToken() {
  if (session && session.expiresAt <= Date.now()) signOut();
  return session?.token ?? null;
}

function subscribe(listener) {
  listeners.add(listener);
  return () => listeners.delete(listener);
}

export function useSession() {
  return useSyncExternalStore(subscribe, () => session, () => null);
}

if (typeof window !== 'undefined') {
  // Signing in or out in another tab applies here too.
  window.addEventListener('storage', (event) => { if (event.key === STORAGE_KEY) { session = load(); emit(); } });
  // The API rejected the token (expired, or the account was removed): sign out.
  window.addEventListener('tripo:unauthorized', () => { if (session) signOut(); });
}

// Only same-site paths are allowed after sign-in, never another website.
export function safeReturnPath(value) {
  try {
    const url = new URL(value || '/', window.location.origin);
    if (url.origin !== window.location.origin || url.pathname.startsWith('/sign-in')) return '/';
    return url.pathname + url.search + url.hash;
  } catch { return '/'; }
}
