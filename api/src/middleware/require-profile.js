import { findLocalUser } from '../services/profiles.js';
import { isModeratorEmail } from '../services/moderation.js';

// Run after requireAuth to translate the Clerk identity into the numeric ID used by MySQL.
// The browser calls /api/auth/me after sign-in to create or refresh this profile.
export async function requireProfile(req, res, next) {
  try {
    const user = await findLocalUser(req.clerkUserId);
    if (!user) {
      return res.status(409).json({
        error: { code: 'PROFILE_NOT_READY', message: 'Load your profile before continuing.' },
      });
    }
    req.userId = user.id;
    req.userBanned = user.banned;
    req.isModerator = isModeratorEmail(user.email);
    next();
  } catch (error) {
    next(error);
  }
}

// Run after requireProfile on routes that publish something others see (stories, comments, messages, reports).
export function requireNotBanned(req, res, next) {
  if (req.userBanned) {
    return res.status(403).json({
      error: { code: 'ACCOUNT_BANNED', message: 'Your account has been banned from posting.' },
    });
  }
  next();
}

// Run after requireProfile on moderation routes.
export function requireModerator(req, res, next) {
  if (!req.isModerator) {
    return res.status(403).json({
      error: { code: 'NOT_A_MODERATOR', message: 'Only moderators can do this.' },
    });
  }
  next();
}
