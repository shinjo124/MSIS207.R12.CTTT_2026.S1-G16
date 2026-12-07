import { pool } from '../db/pool.js';
import { clearQueuedPhoto } from './cloudinary.js';
import { postPhotoPublicId } from './post-removal.js';

// Permanently delete an account and everything it owns: trips (with their plans, budgets and trip chat),
// stories (photos queued for Cloudinary cleanup), comments, likes, messages and direct conversations.
// Open reports about the account's content are closed by the moderator who deleted it.
// Returns false when the account does not exist.
export async function deleteUserAccount(userId, moderatorId) {
  const connection = await pool.getConnection();
  let photoIds = [];
  try {
    await connection.beginTransaction();
    const [users] = await connection.execute('SELECT id FROM users WHERE id = ? FOR UPDATE', [userId]);
    if (!users.length) {
      await connection.rollback();
      return false;
    }
    const [photos] = await connection.execute(
      `SELECT ph.image_url AS imageUrl FROM post_photos ph JOIN posts p ON p.id = ph.post_id WHERE p.author_user_id = ?`,
      [userId],
    );
    photoIds = [...new Set(photos.map(({ imageUrl }) => postPhotoPublicId(imageUrl)).filter(Boolean))];
    if (photoIds.length) {
      const placeholders = photoIds.map(() => '(?)').join(', ');
      await connection.execute(`INSERT IGNORE INTO pending_photo_deletes (cloudinary_public_id) VALUES ${placeholders}`, photoIds);
    }
    await connection.execute(
      `UPDATE content_reports SET status = 'resolved', resolved_at = CURRENT_TIMESTAMP, resolved_by_user_id = ?
       WHERE status = 'open' AND (
         (target_type = 'post' AND target_id IN (SELECT id FROM posts WHERE author_user_id = ?))
         OR (target_type = 'comment' AND target_id IN (
           SELECT c.id FROM post_comments c JOIN posts p ON p.id = c.post_id WHERE c.author_user_id = ? OR p.author_user_id = ?)))`,
      [moderatorId, userId, userId, userId],
    );
    await connection.execute('UPDATE posts SET hidden_by_user_id = NULL WHERE hidden_by_user_id = ?', [userId]);
    const [direct] = await connection.execute(
      `SELECT c.id FROM conversations c JOIN conversation_members cm ON cm.conversation_id = c.id
       WHERE c.kind = 'direct' AND cm.user_id = ?`,
      [userId],
    );
    if (direct.length) {
      const ids = direct.map((row) => Number(row.id));
      await connection.execute(`DELETE FROM conversations WHERE id IN (${ids.map(() => '?').join(', ')})`, ids);
    }
    await connection.execute('DELETE FROM trips WHERE owner_user_id = ?', [userId]);
    await connection.execute('DELETE FROM posts WHERE author_user_id = ?', [userId]);
    await connection.execute('DELETE FROM users WHERE id = ?', [userId]);
    await connection.commit();
  } catch (error) {
    await connection.rollback().catch(() => {});
    throw error;
  } finally {
    connection.release();
  }
  await Promise.all(photoIds.map((id) => clearQueuedPhoto(id)
    .catch(() => console.error('Account deleted; photo cleanup pending:', id))));
  return true;
}
