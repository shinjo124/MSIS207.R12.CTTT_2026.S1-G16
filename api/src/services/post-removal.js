import { pool } from '../db/pool.js';
import { clearQueuedPhoto } from './cloudinary.js';

// The Cloudinary public ID of a story photo, or null for any URL outside the post-photos folder.
export function postPhotoPublicId(imageUrl, cloudName = process.env.CLOUDINARY_CLOUD_NAME) {
  try {
    const url = new URL(imageUrl);
    const marker = `/${cloudName}/image/upload/`;
    if (!cloudName || url.hostname !== 'res.cloudinary.com' || !url.pathname.includes(marker)) return null;
    const folder = '/tripo/post-photos/';
    const folderIndex = url.pathname.lastIndexOf(folder);
    if (folderIndex < 0) return null;
    const asset = decodeURIComponent(url.pathname.slice(folderIndex + folder.length)).replace(/\.[a-z0-9]+$/i, '');
    return /^[\w.-]+$/.test(asset) ? `tripo/post-photos/${asset}` : null;
  } catch {
    return null;
  }
}

// Delete a story and queue its Cloudinary cleanup in the same transaction.
// With authorUserId only that author's story is removed; without it (moderators) any story is.
// Returns false when no matching story exists.
export async function deletePostWithPhotos(postId, { authorUserId = null } = {}) {
  const ownerFilter = authorUserId == null ? '' : ' AND author_user_id = ?';
  const args = authorUserId == null ? [postId] : [postId, authorUserId];
  const connection = await pool.getConnection();
  let photoIds = [];
  try {
    await connection.beginTransaction();
    const [posts] = await connection.execute(`SELECT id FROM posts WHERE id = ?${ownerFilter} FOR UPDATE`, args);
    if (!posts.length) {
      await connection.rollback();
      return false;
    }
    const [photos] = await connection.execute('SELECT image_url AS imageUrl FROM post_photos WHERE post_id = ? FOR UPDATE', [postId]);
    photoIds = [...new Set(photos.map(({ imageUrl }) => postPhotoPublicId(imageUrl)).filter(Boolean))];
    if (photoIds.length) {
      const placeholders = photoIds.map(() => '(?)').join(', ');
      await connection.execute(`INSERT INTO pending_photo_deletes (cloudinary_public_id) VALUES ${placeholders}`, photoIds);
    }
    await connection.execute(`DELETE FROM posts WHERE id = ?${ownerFilter}`, args);
    await connection.commit();
  } catch (error) {
    await connection.rollback().catch(() => {});
    throw error;
  } finally {
    connection.release();
  }
  await Promise.all(photoIds.map((id) => clearQueuedPhoto(id)
    .catch(() => console.error('Post deleted; photo cleanup pending:', id))));
  return true;
}
