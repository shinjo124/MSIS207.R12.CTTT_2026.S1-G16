import assert from 'node:assert/strict';
import test from 'node:test';
import { DatabaseSync } from 'node:sqlite';
import { loadTripMembers } from '../src/services/trip-members.js';
import { adoptClerkUsername } from '../src/services/clerk-profile.js';

function sqlite() {
  const db = new DatabaseSync(':memory:');
  db.exec(`CREATE TABLE users (id INTEGER PRIMARY KEY, display_name TEXT, username TEXT UNIQUE, avatar_url TEXT);
    CREATE TABLE trips (id INTEGER PRIMARY KEY, owner_user_id INTEGER);
    CREATE TABLE trip_members (trip_id INTEGER, user_id INTEGER, PRIMARY KEY (trip_id, user_id));`);
  const adapter = { async execute(sql, args) {
    const stmt = db.prepare(sql);
    if (sql.trimStart().startsWith('SELECT')) return [stmt.all(...args)];
    try { return [stmt.run(...args)]; } catch (error) { if (error.errcode === 2067) error.code = 'ER_DUP_ENTRY'; throw error; }
  } };
  return { db, adapter };
}

test('trip members list the owner first, then joined friends, per trip', async () => {
  const { db, adapter } = sqlite();
  db.exec(`INSERT INTO users VALUES (1, 'Kiet Quoc', 'jayjay', 'https://img.test/k.png'), (2, 'Lam Cao', NULL, NULL), (3, 'Linh', 'linh', NULL);
    INSERT INTO trips VALUES (10, 2), (11, 1);
    INSERT INTO trip_members VALUES (10, 3), (10, 1);`);
  const members = await loadTripMembers(adapter, [10, 11]);
  assert.deepEqual(members.get(10).map((m) => [m.id, m.isOwner]), [[2, true], [1, false], [3, false]]);
  assert.deepEqual(members.get(11), [{ id: 1, name: 'Kiet Quoc', username: 'jayjay', avatarUrl: 'https://img.test/k.png', isOwner: true }]);
  assert.equal((await loadTripMembers(adapter, [])).size, 0);
  db.close();
});

test('the Clerk username becomes the Tripo username unless someone else has it', async () => {
  const { db, adapter } = sqlite();
  db.exec("INSERT INTO users (id, display_name, username) VALUES (1, 'Kiet', NULL), (2, 'Other', 'taken')");
  assert.equal(await adoptClerkUsername(1, 'JayJay', adapter), 'jayjay');
  assert.equal(db.prepare('SELECT username FROM users WHERE id = 1').get().username, 'jayjay');
  assert.equal(await adoptClerkUsername(1, 'taken', adapter), null);
  assert.equal(await adoptClerkUsername(1, null, adapter), null);
  assert.equal(db.prepare('SELECT username FROM users WHERE id = 1').get().username, 'jayjay');
  db.close();
});
