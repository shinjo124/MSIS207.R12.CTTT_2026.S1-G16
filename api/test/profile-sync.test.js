import assert from 'node:assert/strict';
import test from 'node:test';
import { DatabaseSync } from 'node:sqlite';
import { upsertGoogleUser } from '../src/services/profiles.js';

test('Google sign-in creates, links and updates accounts without taking over another one', async () => {
  const db = new DatabaseSync(':memory:');
  db.exec(`CREATE TABLE users (id INTEGER PRIMARY KEY, clerk_user_id TEXT UNIQUE, google_sub TEXT UNIQUE,
    email TEXT UNIQUE, display_name TEXT, avatar_url TEXT)`);
  db.exec("INSERT INTO users (id, clerk_user_id, email, display_name) VALUES (7, 'user_old', 'kiet@gmail.com', 'Old name')");
  const adapter = { async execute(sql, args) {
    const stmt = db.prepare(sql);
    if (sql.trimStart().startsWith('SELECT')) return [stmt.all(...args)];
    try { return [stmt.run(...args)]; }
    catch (error) { if (error.errcode === 2067) error.code = 'ER_DUP_ENTRY'; throw error; }
  } };
  try {
    // An account made with Clerk is linked by its verified email and keeps its ID.
    assert.equal(await upsertGoogleUser({ sub: 'g-1', email: 'kiet@gmail.com', name: 'Kiet Quoc', picture: 'https://p/1' }, adapter), 7);
    assert.equal(db.prepare('SELECT google_sub FROM users WHERE id = 7').get().google_sub, 'g-1');
    // A new Google account gets a new row.
    const lam = await upsertGoogleUser({ sub: 'g-2', email: 'lam@gmail.com', name: 'Lam', picture: null }, adapter);
    assert.notEqual(lam, 7);
    // Signing in again updates name and photo.
    assert.equal(await upsertGoogleUser({ sub: 'g-2', email: 'lam@gmail.com', name: 'Lam Cao', picture: 'https://p/2' }, adapter), lam);
    assert.equal(db.prepare('SELECT display_name FROM users WHERE id = ?').get(lam).display_name, 'Lam Cao');
    // A different Google account with an email that is already linked is refused.
    await assert.rejects(upsertGoogleUser({ sub: 'g-3', email: 'kiet@gmail.com', name: 'X', picture: null }, adapter), { code: 'ER_DUP_ENTRY' });
    assert.equal(db.prepare('SELECT google_sub FROM users WHERE id = 7').get().google_sub, 'g-1');
  } finally { db.close(); }
});
