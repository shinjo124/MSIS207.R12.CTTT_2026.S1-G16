import assert from 'node:assert/strict';
import test from 'node:test';
import { generateKeyPairSync, sign } from 'node:crypto';
import { resetGoogleKeyCache, verifyGoogleCredential } from '../src/services/google-auth.js';
import { createSessionToken, readSessionToken } from '../src/services/session-token.js';

const { privateKey, publicKey } = generateKeyPairSync('rsa', { modulusLength: 2048 });
const jwk = { ...publicKey.export({ format: 'jwk' }), kid: 'k1', alg: 'RS256', use: 'sig' };
const NOW = 1_800_000_000_000;
const b64 = (value) => Buffer.from(JSON.stringify(value)).toString('base64url');

function credential(payload, kid = 'k1') {
  const data = `${b64({ alg: 'RS256', kid, typ: 'JWT' })}.${b64(payload)}`;
  return `${data}.${sign('RSA-SHA256', Buffer.from(data), privateKey).toString('base64url')}`;
}
const good = { iss: 'https://accounts.google.com', aud: 'client-1', sub: '123', email: 'Kiet@Gmail.com', email_verified: true, name: 'Kiet Quoc', picture: 'https://p/k', exp: NOW / 1000 + 600 };
const fetchImpl = async () => ({ ok: true, headers: new Headers({ 'cache-control': 'max-age=60' }), json: async () => ({ keys: [jwk] }) });
const verifyWith = (token) => verifyGoogleCredential(token, { clientId: 'client-1', fetchImpl, now: NOW });

test('a Google ID token is accepted only when signed by Google for this app', async () => {
  resetGoogleKeyCache();
  assert.deepEqual(await verifyWith(credential(good)), { sub: '123', email: 'kiet@gmail.com', name: 'Kiet Quoc', picture: 'https://p/k' });
  assert.equal(await verifyWith(credential({ ...good, aud: 'other-app' })), null);
  assert.equal(await verifyWith(credential({ ...good, iss: 'https://evil.test' })), null);
  assert.equal(await verifyWith(credential({ ...good, exp: NOW / 1000 - 3600 })), null);
  assert.equal(await verifyWith(credential({ ...good, email_verified: false })), null);
  assert.equal(await verifyWith(credential(good, 'unknown')), null);
  const [h, , s] = credential(good).split('.');
  assert.equal(await verifyWith(`${h}.${b64({ ...good, sub: '999' })}.${s}`), null, 'tampered payload');
  assert.equal(await verifyWith('not-a-token'), null);
});

test('Tripo session tokens carry the user ID, expire after 7 days and reject tampering', () => {
  const secret = 'x'.repeat(32);
  const { token, expiresAt } = createSessionToken(42, { secret, now: NOW });
  assert.equal(expiresAt, NOW + 7 * 24 * 3600 * 1000);
  assert.equal(readSessionToken(token, { secret, now: NOW + 1000 }), 42);
  assert.equal(readSessionToken(token, { secret, now: expiresAt + 1 }), null);
  assert.equal(readSessionToken(token, { secret: 'y'.repeat(32), now: NOW }), null);
  const [h, , s] = token.split('.');
  assert.equal(readSessionToken(`${h}.${b64({ sub: '1', exp: 9e9 })}.${s}`, { secret, now: NOW }), null);
  assert.throws(() => createSessionToken(1, { secret: 'short' }));
});
