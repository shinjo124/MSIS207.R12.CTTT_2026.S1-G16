import { clerkClient } from '@clerk/express';
import { Router } from 'express';
import { syncProfile } from '../services/profiles.js';
import { requireAuth } from '../middleware/require-auth.js';
import { requireProfile } from '../middleware/require-profile.js';
import { pool } from '../db/pool.js';
import { validateUsername } from '../services/chat-rules.js';
import { isModeratorEmail } from '../services/moderation.js';
import { adoptClerkUsername, syncClerkAvatar } from '../services/clerk-profile.js';

const router = Router();

// Sync the Clerk account into MySQL before the browser opens features that need a local user ID.
router.get('/me', requireAuth, async (req, res, next) => {
  try {
    const clerkUser = await clerkClient.users.getUser(req.clerkUserId);
    const email = clerkUser.primaryEmailAddress?.emailAddress;
    if (!email) {
      return res.status(422).json({
        error: { code: 'EMAIL_REQUIRED', message: 'Your account needs a primary email address.' },
      });
    }

    const displayName = [clerkUser.firstName, clerkUser.lastName].filter(Boolean).join(' ')
      || email.split('@')[0];

    const profile = await syncProfile(req.clerkUserId, email, displayName);
    // The username and photo chosen in Clerk become the Tripo ones.
    await adoptClerkUsername(profile.id, clerkUser.username);
    await syncClerkAvatar(profile.id, clerkUser);
    const [[status]] = await pool.execute('SELECT banned_at AS bannedAt FROM users WHERE id = ?', [profile.id]);
    // The browser uses these two flags to show the Moderation page or a "banned" notice.
    res.json({ data: { ...profile, isModerator: isModeratorEmail(email), banned: Boolean(status?.bannedAt) } });
  } catch (error) {
    // Email is UNIQUE: a re-created Clerk account with an old email would otherwise be a 500.
    if (error.code === 'ER_DUP_ENTRY') {
      return res.status(409).json({
        error: { code: 'EMAIL_IN_USE', message: 'This email is already linked to another Tripo account.' },
      });
    }
    next(error);
  }
});

// The signed-in user's Tripo username: the Clerk sign-up username, or null when Clerk has none.
router.get('/username', requireAuth, requireProfile, async (req, res, next) => {
  try {
    const clerkUser = await clerkClient.users.getUser(req.clerkUserId);
    await adoptClerkUsername(req.userId, clerkUser.username);
    const [rows] = await pool.execute('SELECT username FROM users WHERE id = ?', [req.userId]);
    res.json({ data: { username: rows[0]?.username || null } });
  } catch (error) { next(error); }
});

// Choose or change the Tripo username. Clerk is updated too, so the next sign-in keeps the new name.
router.put('/username', requireAuth, requireProfile, async (req, res, next) => {
  const username = validateUsername(req.body?.username);
  if (!username) {
    return res.status(400).json({
      error: { code: 'INVALID_USERNAME', message: 'Use 3–20 letters a–z, numbers, dots, hyphens or underscores, without accents.' },
    });
  }
  try {
    const [taken] = await pool.execute('SELECT id FROM users WHERE username = ? AND id <> ?', [username, req.userId]);
    if (taken.length) {
      return res.status(409).json({ error: { code: 'USERNAME_TAKEN', message: 'This username is already taken.' } });
    }
    const clerkUser = await clerkClient.users.getUser(req.clerkUserId);
    if (clerkUser.username !== username) {
      try {
        await clerkClient.users.updateUser(req.clerkUserId, { username });
      } catch (clerkError) {
        // Accounts that already have a Clerk username must keep both in step; otherwise Tripo alone is fine.
        if (clerkUser.username) {
          const detail = clerkError.errors?.[0];
          return res.status(400).json({
            error: { code: 'INVALID_USERNAME', message: detail?.longMessage || detail?.message || 'Clerk did not accept this username.' },
          });
        }
      }
    }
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
