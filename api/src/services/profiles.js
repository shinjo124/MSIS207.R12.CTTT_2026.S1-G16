import { pool } from '../db/pool.js';

export async function findLocalUserId(clerkUserId) {
  return (await findLocalUser(clerkUserId))?.id ?? null;
}

// The local profile with the fields moderation needs (email decides moderator, banned_at blocks writes).
export async function findLocalUser(clerkUserId, db = pool) {
  const [rows] = await db.execute(
    'SELECT id, email, banned_at AS bannedAt FROM users WHERE clerk_user_id = ?',
    [clerkUserId],
  );
  if (!rows[0]) return null;
  return { id: rows[0].id, email: rows[0].email, banned: Boolean(rows[0].bannedAt) };
}

// The Clerk ID owns the local profile. An email conflict must never reassign another user's row.
export async function syncProfile(clerkId, email, displayName, db = pool) {
  let conflict;
  try {
    await db.execute('INSERT INTO users (clerk_user_id, email, display_name) VALUES (?, ?, ?)', [clerkId, email, displayName]);
  } catch (error) {
    if (error.code !== 'ER_DUP_ENTRY') throw error;
    conflict = error;
    await db.execute('UPDATE users SET email = ?, display_name = ? WHERE clerk_user_id = ?', [email, displayName, clerkId]);
  }
  const [rows] = await db.execute('SELECT id, email, display_name AS displayName FROM users WHERE clerk_user_id = ?', [clerkId]);
  if (!rows.length) throw conflict || new Error('Profile disappeared during sync');
  return rows[0];
}
