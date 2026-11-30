import { pool } from '../db/pool.js';
import { validateUsername } from './chat-rules.js';

// Tripo uses the username chosen when signing up with Clerk, so friends find "@jayjay" without a second handle.
// Returns the username now stored, or null when Clerk has none, it breaks Tripo's rules, or another account owns it.
export async function adoptClerkUsername(userId, clerkUsername, db = pool) {
  const username = validateUsername(clerkUsername);
  if (!username) return null;
  try {
    await db.execute('UPDATE users SET username = ? WHERE id = ?', [username, userId]);
    return username;
  } catch (error) {
    if (error.code === 'ER_DUP_ENTRY') return null;
    throw error;
  }
}

// Keep the Clerk profile photo on the local row so trip members and stories can show it.
export async function syncClerkAvatar(userId, clerkUser, db = pool) {
  const avatarUrl = clerkUser?.hasImage && clerkUser.imageUrl ? clerkUser.imageUrl : null;
  await db.execute('UPDATE users SET avatar_url = ? WHERE id = ?', [avatarUrl, userId]);
}
