import { createHmac, timingSafeEqual } from 'node:crypto';

// Tripo's own sign-in token: HMAC-SHA256 signed, holds the local user ID, valid for 7 days.
export const SESSION_DAYS = 7;
const encode = (value) => Buffer.from(JSON.stringify(value)).toString('base64url');
const HEADER = encode({ alg: 'HS256', typ: 'JWT' });

export function authSecret(env = process.env) {
  const secret = env.AUTH_SECRET || '';
  return secret.length >= 32 ? secret : null;
}

function signature(data, secret) {
  return createHmac('sha256', secret).update(data).digest('base64url');
}

export function createSessionToken(userId, { secret = authSecret(), now = Date.now() } = {}) {
  if (!secret || secret.length < 32) throw new Error('AUTH_SECRET must be at least 32 characters');
  const iat = Math.floor(now / 1000);
  const exp = iat + SESSION_DAYS * 24 * 60 * 60;
  const data = `${HEADER}.${encode({ sub: String(userId), iat, exp })}`;
  return { token: `${data}.${signature(data, secret)}`, expiresAt: exp * 1000 };
}

// The user ID inside a valid, unexpired token, or null.
export function readSessionToken(token, { secret = authSecret(), now = Date.now() } = {}) {
  if (!secret || secret.length < 32 || typeof token !== 'string') return null;
  const parts = token.split('.');
  if (parts.length !== 3 || parts[0] !== HEADER) return null;
  const expected = Buffer.from(signature(`${parts[0]}.${parts[1]}`, secret));
  const given = Buffer.from(parts[2]);
  if (expected.length !== given.length || !timingSafeEqual(expected, given)) return null;
  try {
    const payload = JSON.parse(Buffer.from(parts[1], 'base64url').toString('utf8'));
    const userId = Number(payload.sub);
    if (!Number.isSafeInteger(userId) || userId < 1 || !(payload.exp * 1000 > now)) return null;
    return userId;
  } catch {
    return null;
  }
}
