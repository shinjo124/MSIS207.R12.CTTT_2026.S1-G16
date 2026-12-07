import { Router } from 'express';
import { rateLimit } from 'express-rate-limit';
import { pool } from '../db/pool.js';
import { requireAuth } from '../middleware/require-auth.js';
import { requireModerator, requireNotBanned, requireProfile } from '../middleware/require-profile.js';
import { badRequest, parseId, sendError } from '../services/trip-rules.js';
import { containsPattern, groupReports, isModeratorEmail, parseUserSearch, USER_PAGE_SIZE, validateBanReason, validateReport } from '../services/moderation.js';
import { deletePostWithPhotos } from '../services/post-removal.js';
import { deleteUserAccount } from '../services/user-removal.js';

// Reports from users, and the actions moderators take on them.
const router = Router();
const signedIn = [requireAuth, requireProfile];
const moderator = [requireAuth, requireProfile, requireModerator];
const reportLimiter = rateLimit({
  windowMs: 60 * 60 * 1000, limit: 30, standardHeaders: 'draft-8', legacyHeaders: false,
  keyGenerator: (req) => `report:${req.userId}`,
  message: { error: { code: 'REPORT_RATE_LIMITED', message: 'You have sent many reports. Try again later.' } },
});
const POST_NOT_FOUND = { status: 404, code: 'POST_NOT_FOUND', message: 'Post was not found.' };
const COMMENT_NOT_FOUND = { status: 404, code: 'COMMENT_NOT_FOUND', message: 'Comment was not found.' };
const USER_NOT_FOUND = { status: 404, code: 'USER_NOT_FOUND', message: 'This user was not found.' };

// Close every open report about one post or comment.
async function closeReports(targetType, targetId, moderatorId, status = 'resolved') {
  await pool.execute(
    `UPDATE content_reports SET status = ?, resolved_at = CURRENT_TIMESTAMP, resolved_by_user_id = ?
     WHERE target_type = ? AND target_id = ? AND status = 'open'`,
    [status, moderatorId, targetType, targetId],
  );
}

// Any signed-in user can report a public story or a comment once; reporting again updates the reason.
router.post('/reports', signedIn, requireNotBanned, reportLimiter, async (req, res, next) => {
  const report = validateReport(req.body);
  if (!report) return sendError(res, badRequest('INVALID_REPORT', 'Choose a reason. “Other” needs a short note (up to 500 characters).'));
  try {
    const [targets] = report.targetType === 'post'
      ? await pool.execute("SELECT author_user_id AS authorId FROM posts WHERE id = ? AND visibility = 'public'", [report.targetId])
      : await pool.execute('SELECT author_user_id AS authorId FROM post_comments WHERE id = ?', [report.targetId]);
    if (!targets.length) return sendError(res, report.targetType === 'post' ? POST_NOT_FOUND : COMMENT_NOT_FOUND);
    if (Number(targets[0].authorId) === Number(req.userId)) return sendError(res, badRequest('CANNOT_REPORT_OWN', 'You cannot report your own content.'));
    await pool.execute(
      `INSERT INTO content_reports (reporter_user_id, target_type, target_id, reason, note) VALUES (?, ?, ?, ?, ?)
       ON DUPLICATE KEY UPDATE reason = VALUES(reason), note = VALUES(note), status = 'open',
         created_at = CURRENT_TIMESTAMP, resolved_at = NULL, resolved_by_user_id = NULL`,
      [req.userId, report.targetType, report.targetId, report.reason, report.note],
    );
    res.status(201).json({ data: { reported: true } });
  } catch (error) { next(error); }
});

// The moderator queue: open reports grouped by story or comment, with the reported content.
router.get('/moderation/reports', moderator, async (req, res, next) => {
  try {
    const [rows] = await pool.execute(
      `SELECT r.id, r.target_type AS targetType, r.target_id AS targetId, r.reason, r.note, r.created_at AS createdAt,
              u.display_name AS reporter
       FROM content_reports r JOIN users u ON u.id = r.reporter_user_id
       WHERE r.status = 'open' ORDER BY r.created_at DESC, r.id DESC LIMIT 500`,
      [],
    );
    const groups = groupReports(rows).slice(0, 100);
    const ids = (type) => groups.filter((group) => group.targetType === type).map((group) => group.targetId);
    const inList = (list) => list.map(() => '?').join(', ');
    const postIds = ids('post');
    const commentIds = ids('comment');
    const [posts] = postIds.length ? await pool.execute(
      `SELECT p.id, p.body, p.created_at AS createdAt, (p.hidden_at IS NOT NULL) AS hidden,
              u.id AS authorId, u.display_name AS author, u.username AS authorUsername, (u.banned_at IS NOT NULL) AS authorBanned,
              (SELECT ph.image_url FROM post_photos ph WHERE ph.post_id = p.id ORDER BY ph.sort_order LIMIT 1) AS imageUrl
       FROM posts p JOIN users u ON u.id = p.author_user_id WHERE p.id IN (${inList(postIds)})`,
      postIds,
    ) : [[]];
    const [comments] = commentIds.length ? await pool.execute(
      `SELECT c.id, c.body, c.post_id AS postId, c.created_at AS createdAt,
              u.id AS authorId, u.display_name AS author, u.username AS authorUsername, (u.banned_at IS NOT NULL) AS authorBanned
       FROM post_comments c JOIN users u ON u.id = c.author_user_id WHERE c.id IN (${inList(commentIds)})`,
      commentIds,
    ) : [[]];
    const shape = (row) => row && ({
      ...row, id: Number(row.id), authorId: Number(row.authorId), authorUsername: row.authorUsername || null,
      authorBanned: Boolean(row.authorBanned), ...(row.hidden !== undefined ? { hidden: Boolean(row.hidden) } : {}),
      ...(row.postId !== undefined ? { postId: Number(row.postId) } : {}),
    });
    const postById = new Map(posts.map((row) => [Number(row.id), shape(row)]));
    const commentById = new Map(comments.map((row) => [Number(row.id), shape(row)]));
    res.set('Cache-Control', 'private, no-store').json({ data: groups.map((group) => ({
      ...group,
      // null when the content was already removed (for example, the author deleted it).
      content: (group.targetType === 'post' ? postById : commentById).get(group.targetId) || null,
    })) });
  } catch (error) { next(error); }
});

// Dismiss the open reports about one story or comment without changing it.
router.post('/moderation/reports/dismiss', moderator, async (req, res, next) => {
  const targetType = req.body?.targetType;
  const targetId = parseId(req.body?.targetId);
  if (!['post', 'comment'].includes(targetType) || !targetId) return sendError(res, badRequest('INVALID_TARGET', 'Choose a story or comment.'));
  try {
    await closeReports(targetType, targetId, req.userId, 'dismissed');
    res.status(204).end();
  } catch (error) { next(error); }
});

// Hide a story from everyone except its author (reversible).
router.post('/moderation/posts/:id/hide', moderator, async (req, res, next) => {
  const postId = parseId(req.params.id);
  if (!postId) return sendError(res, POST_NOT_FOUND);
  try {
    const [result] = await pool.execute('UPDATE posts SET hidden_at = CURRENT_TIMESTAMP, hidden_by_user_id = ? WHERE id = ?', [req.userId, postId]);
    if (!result.affectedRows) return sendError(res, POST_NOT_FOUND);
    await closeReports('post', postId, req.userId);
    res.status(204).end();
  } catch (error) { next(error); }
});

router.post('/moderation/posts/:id/unhide', moderator, async (req, res, next) => {
  const postId = parseId(req.params.id);
  if (!postId) return sendError(res, POST_NOT_FOUND);
  try {
    const [result] = await pool.execute('UPDATE posts SET hidden_at = NULL, hidden_by_user_id = NULL WHERE id = ?', [postId]);
    if (!result.affectedRows) return sendError(res, POST_NOT_FOUND);
    res.status(204).end();
  } catch (error) { next(error); }
});

// Delete any story (and its photos, likes and comments).
router.delete('/moderation/posts/:id', moderator, async (req, res, next) => {
  const postId = parseId(req.params.id);
  if (!postId) return sendError(res, POST_NOT_FOUND);
  try {
    const [comments] = await pool.execute('SELECT id FROM post_comments WHERE post_id = ?', [postId]);
    if (!await deletePostWithPhotos(postId)) return sendError(res, POST_NOT_FOUND);
    await closeReports('post', postId, req.userId);
    for (const comment of comments) await closeReports('comment', Number(comment.id), req.userId);
    res.status(204).end();
  } catch (error) { next(error); }
});

// Delete any comment.
router.delete('/moderation/comments/:id', moderator, async (req, res, next) => {
  const commentId = parseId(req.params.id);
  if (!commentId) return sendError(res, COMMENT_NOT_FOUND);
  try {
    const [result] = await pool.execute('DELETE FROM post_comments WHERE id = ?', [commentId]);
    if (!result.affectedRows) return sendError(res, COMMENT_NOT_FOUND);
    await closeReports('comment', commentId, req.userId);
    res.status(204).end();
  } catch (error) { next(error); }
});

// Banned accounts cannot post, comment, like, report or send messages; their stories and comments disappear from public view.
router.post('/moderation/users/:id/ban', moderator, async (req, res, next) => {
  const userId = parseId(req.params.id);
  const reason = validateBanReason(req.body?.reason);
  if (!userId) return sendError(res, { status: 404, code: 'USER_NOT_FOUND', message: 'This user was not found.' });
  if (reason === null) return sendError(res, badRequest('INVALID_BAN_REASON', 'Keep the reason under 255 characters.'));
  if (userId === Number(req.userId)) return sendError(res, badRequest('CANNOT_BAN_SELF', 'You cannot ban your own account.'));
  try {
    const [users] = await pool.execute('SELECT email FROM users WHERE id = ?', [userId]);
    if (!users.length) return sendError(res, { status: 404, code: 'USER_NOT_FOUND', message: 'This user was not found.' });
    if (isModeratorEmail(users[0].email)) return sendError(res, badRequest('CANNOT_BAN_MODERATOR', 'Moderators cannot be banned here.'));
    await pool.execute('UPDATE users SET banned_at = COALESCE(banned_at, CURRENT_TIMESTAMP), banned_reason = ? WHERE id = ?', [reason || null, userId]);
    res.status(204).end();
  } catch (error) { next(error); }
});

router.post('/moderation/users/:id/unban', moderator, async (req, res, next) => {
  const userId = parseId(req.params.id);
  if (!userId) return sendError(res, { status: 404, code: 'USER_NOT_FOUND', message: 'This user was not found.' });
  try {
    const [result] = await pool.execute('UPDATE users SET banned_at = NULL, banned_reason = NULL WHERE id = ?', [userId]);
    if (!result.affectedRows) return sendError(res, { status: 404, code: 'USER_NOT_FOUND', message: 'This user was not found.' });
    res.status(204).end();
  } catch (error) { next(error); }
});

// Every Tripo account, newest first, with a search over name, @username and email.
router.get('/moderation/users', moderator, async (req, res, next) => {
  const { q, filter, page } = parseUserSearch(req.query);
  const where = [];
  const args = [];
  if (q) {
    const pattern = containsPattern(q);
    where.push('(u.display_name LIKE ? OR u.username LIKE ? OR u.email LIKE ?)');
    args.push(pattern, pattern, pattern);
  }
  if (filter === 'banned') where.push('u.banned_at IS NOT NULL');
  const whereSql = where.length ? `WHERE ${where.join(' AND ')}` : '';
  const offset = (page - 1) * USER_PAGE_SIZE;
  try {
    const [[{ total }]] = await pool.execute(`SELECT COUNT(*) AS total FROM users u ${whereSql}`, args);
    const [rows] = await pool.execute(
      `SELECT u.id, u.display_name AS name, u.username, u.email, u.avatar_url AS avatarUrl, u.created_at AS createdAt,
              u.banned_at AS bannedAt, u.banned_reason AS bannedReason,
              (SELECT COUNT(*) FROM trips t WHERE t.owner_user_id = u.id) AS tripCount,
              (SELECT COUNT(*) FROM posts p WHERE p.author_user_id = u.id) AS storyCount
       FROM users u ${whereSql}
       ORDER BY u.created_at DESC, u.id DESC LIMIT ${USER_PAGE_SIZE} OFFSET ${offset}`,
      args,
    );
    res.set('Cache-Control', 'private, no-store').json({
      data: rows.map((row) => ({
        id: Number(row.id), name: row.name, username: row.username || null, email: row.email,
        avatarUrl: row.avatarUrl || null, createdAt: row.createdAt,
        bannedAt: row.bannedAt || null, bannedReason: row.bannedReason || null,
        tripCount: Number(row.tripCount), storyCount: Number(row.storyCount),
        isModerator: isModeratorEmail(row.email), isSelf: Number(row.id) === Number(req.userId),
      })),
      meta: { total: Number(total), page, pageSize: USER_PAGE_SIZE },
    });
  } catch (error) { next(error); }
});

// Permanently delete an account and everything it created. Moderators and your own account cannot be deleted here.
router.delete('/moderation/users/:id', moderator, async (req, res, next) => {
  const userId = parseId(req.params.id);
  if (!userId) return sendError(res, USER_NOT_FOUND);
  if (userId === Number(req.userId)) return sendError(res, badRequest('CANNOT_DELETE_SELF', 'You cannot delete your own account here.'));
  try {
    const [users] = await pool.execute('SELECT email FROM users WHERE id = ?', [userId]);
    if (!users.length) return sendError(res, USER_NOT_FOUND);
    if (isModeratorEmail(users[0].email)) return sendError(res, badRequest('CANNOT_DELETE_MODERATOR', 'Moderators cannot be deleted here.'));
    if (!await deleteUserAccount(userId, req.userId)) return sendError(res, USER_NOT_FOUND);
    res.status(204).end();
  } catch (error) { next(error); }
});

// Banned accounts, newest first.
router.get('/moderation/users/banned', moderator, async (_req, res, next) => {
  try {
    const [rows] = await pool.execute(
      `SELECT id, display_name AS name, username, banned_at AS bannedAt, banned_reason AS reason
       FROM users WHERE banned_at IS NOT NULL ORDER BY banned_at DESC LIMIT 200`,
      [],
    );
    res.set('Cache-Control', 'private, no-store').json({ data: rows.map((row) => ({ ...row, id: Number(row.id), username: row.username || null, reason: row.reason || null })) });
  } catch (error) { next(error); }
});

// Hidden stories, so a moderator can bring one back.
router.get('/moderation/posts/hidden', moderator, async (_req, res, next) => {
  try {
    const [rows] = await pool.execute(
      `SELECT p.id, p.body, p.hidden_at AS hiddenAt, u.id AS authorId, u.display_name AS author, u.username AS authorUsername
       FROM posts p JOIN users u ON u.id = p.author_user_id
       WHERE p.hidden_at IS NOT NULL ORDER BY p.hidden_at DESC LIMIT 200`,
      [],
    );
    res.set('Cache-Control', 'private, no-store').json({ data: rows.map((row) => ({ ...row, id: Number(row.id), authorId: Number(row.authorId), authorUsername: row.authorUsername || null })) });
  } catch (error) { next(error); }
});

export default router;
