import { Router } from 'express';
import { loadProfile, upsertGoogleUser } from '../services/profiles.js';
import { requireAuth } from '../middleware/require-auth.js';
import { requireProfile } from '../middleware/require-profile.js';
import { pool } from '../db/pool.js';
import { validateUsername } from '../services/chat-rules.js';
import { isModeratorEmail } from '../services/moderation.js';
import { verifyGoogleCredential } from '../services/google-auth.js';
import { authSecret, createSessionToken } from '../services/session-token.js';

const router = Router();

function shapeMe(profile) {
  return { ...profile, isModerator: isModeratorEmail(profile.email) };
}

// Sign in with Google: the browser sends Google's ID token, Tripo answers with its own 7-day token.
router.post('/google', async (req, res, next) => {
  if (!authSecret() || !process.env.GOOGLE_CLIENT_ID) {
    return res.status(503).json({ error: { code: 'AUTH_NOT_CONFIGURED', message: 'Authentication is not configured.' } });
  }
  try {
    const identity = await verifyGoogleCredential(req.body?.credential);
    if (!identity) {
      return res.status(401).json({ error: { code: 'INVALID_GOOGLE_CREDENTIAL', message: 'Google sign-in could not be verified. Try again.' } });
    }
    const userId = await upsertGoogleUser(identity);
    const session = createSessionToken(userId);
    res.set('Cache-Control', 'no-store').json({ data: { ...session, user: shapeMe(await loadProfile(userId)) } });
  } catch (error) {
    // Email is UNIQUE: it can already belong to an account linked to a different Google account.
    if (error.code === 'ER_DUP_ENTRY') {
      return res.status(409).json({
        error: { code: 'EMAIL_IN_USE', message: 'This email is already linked to another Tripo account.' },
      });
    }
    next(error);
  }
});

// The signed-in account: profile, username (null until chosen) and moderator / banned flags.
router.get('/me', requireAuth, requireProfile, async (req, res, next) => {
  try {
    res.set('Cache-Control', 'private, no-store').json({ data: shapeMe(await loadProfile(req.userId)) });
  } catch (error) { next(error); }
});

// The signed-in user's Tripo username (null until they choose one).
router.get('/username', requireAuth, requireProfile, async (req, res, next) => {
  try {
    const [rows] = await pool.execute('SELECT username FROM users WHERE id = ?', [req.userId]);
    res.json({ data: { username: rows[0]?.username || null } });
  } catch (error) { next(error); }
});

// Choose or change the Tripo username others search for in Messages.
router.put('/username', requireAuth, requireProfile, async (req, res, next) => {
  const username = validateUsername(req.body?.username);
  if (!username) {
    return res.status(400).json({
      error: { code: 'INVALID_USERNAME', message: 'Use 3–20 letters a–z, numbers, dots, hyphens or underscores, without accents.' },
    });
  }
  try {
    await pool.execute('UPDATE users SET username = ? WHERE id = ?', [username, req.userId]);
    res.json({ data: { username } });
  } catch (error) {
    if (error.code === 'ER_DUP_ENTRY') {
      return res.status(409).json({ error: { code: 'USERNAME_TAKEN', message: 'This username is already taken.' } });
    }
    next(error);
  }
});

export default router;
