import { createPublicKey, verify } from 'node:crypto';

// Verifies the ID token ("credential") that Google's sign-in button gives the browser.
const GOOGLE_CERTS_URL = 'https://www.googleapis.com/oauth2/v3/certs';
const GOOGLE_ISSUERS = new Set(['accounts.google.com', 'https://accounts.google.com']);
let cachedKeys = null;

async function googleKeys(fetchImpl, now, forceRefresh) {
  if (!forceRefresh && cachedKeys && cachedKeys.expiresAt > now) return cachedKeys.keys;
  const response = await fetchImpl(GOOGLE_CERTS_URL);
  if (!response.ok) throw new Error(`Google keys request failed (${response.status})`);
  const { keys } = await response.json();
  const maxAge = Number(/max-age=(\d+)/.exec(response.headers?.get?.('cache-control') || '')?.[1]) || 3600;
  cachedKeys = { keys: new Map(keys.map((jwk) => [jwk.kid, jwk])), expiresAt: now + maxAge * 1000 };
  return cachedKeys.keys;
}

export function resetGoogleKeyCache() { cachedKeys = null; }

// Returns { sub, email, name, picture } for a valid token, or null when it is invalid for this app.
export async function verifyGoogleCredential(credential, { clientId = process.env.GOOGLE_CLIENT_ID, fetchImpl = fetch, now = Date.now() } = {}) {
  if (!clientId || typeof credential !== 'string') return null;
  const parts = credential.split('.');
  if (parts.length !== 3) return null;
  let header; let payload;
  try {
    header = JSON.parse(Buffer.from(parts[0], 'base64url').toString('utf8'));
    payload = JSON.parse(Buffer.from(parts[1], 'base64url').toString('utf8'));
  } catch { return null; }
  if (header.alg !== 'RS256' || !header.kid) return null;

  let jwk = (await googleKeys(fetchImpl, now, false)).get(header.kid);
  if (!jwk) jwk = (await googleKeys(fetchImpl, now, true)).get(header.kid); // Google rotated its keys
  if (!jwk) return null;
  const valid = verify('RSA-SHA256', Buffer.from(`${parts[0]}.${parts[1]}`), createPublicKey({ key: jwk, format: 'jwk' }), Buffer.from(parts[2], 'base64url'));
  if (!valid) return null;

  const seconds = now / 1000;
  const audienceOk = Array.isArray(payload.aud) ? payload.aud.includes(clientId) : payload.aud === clientId;
  if (!GOOGLE_ISSUERS.has(payload.iss) || !audienceOk || !(payload.exp > seconds - 60) || !payload.sub) return null;
  if (!payload.email || payload.email_verified !== true) return null;
  return {
    sub: String(payload.sub),
    email: String(payload.email).toLowerCase(),
    name: payload.name || String(payload.email).split('@')[0],
    picture: payload.picture || null,
  };
}
