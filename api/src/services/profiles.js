import { pool } from '../db/pool.js';

// The local profile with the fields moderation needs (email decides moderator, banned_at blocks writes).
export async function findUserById(userId, db = pool) {
  const [rows] = await db.execute('SELECT id, email, banned_at AS bannedAt FROM users WHERE id = ?', [userId]);
  if (!rows[0]) return null;
  return { id: Number(rows[0].id), email: rows[0].email, banned: Boolean(rows[0].bannedAt) };
}

// Find or create the Tripo account for a verified Google identity and return its ID.
// The Google subject ID owns the account. An account made earlier (with Clerk) is linked once by its
// verified email; an email already linked to another Google account is never reassigned.
export async function upsertGoogleUser({ sub, email, name, picture }, db = pool) {
  const [bySub] = await db.execute('SELECT id FROM users WHERE google_sub = ?', [sub]);
  if (bySub.length) {
    const id = Number(bySub[0].id);
    await db.execute('UPDATE users SET email = ?, display_name = ?, avatar_url = ? WHERE id = ?', [email, name, picture, id]);
    return id;
  }
  const [byEmail] = await db.execute('SELECT id, google_sub AS googleSub FROM users WHERE email = ?', [email]);
  if (byEmail.length) {
    if (byEmail[0].googleSub) {
      const error = new Error('Email linked to another Google account');
      error.code = 'ER_DUP_ENTRY';
      throw error;
    }
    const id = Number(byEmail[0].id);
    await db.execute('UPDATE users SET google_sub = ?, display_name = ?, avatar_url = ? WHERE id = ?', [sub, name, picture, id]);
    return id;
  }
  const [result] = await db.execute(
    'INSERT INTO users (google_sub, email, display_name, avatar_url) VALUES (?, ?, ?, ?)',
    [sub, email, name, picture],
  );
  return Number(result.insertId ?? result.lastInsertRowid);
}

// What the browser needs about the signed-in account.
export async function loadProfile(userId, db = pool) {
  const [rows] = await db.execute(
    'SELECT id, email, display_name AS displayName, username, avatar_url AS avatarUrl, banned_at AS bannedAt FROM users WHERE id = ?',
    [userId],
  );
  if (!rows[0]) return null;
  const { bannedAt, ...profile } = rows[0];
  return { ...profile, id: Number(profile.id), username: profile.username || null, avatarUrl: profile.avatarUrl || null, banned: Boolean(bannedAt) };
}
