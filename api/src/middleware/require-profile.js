import { findUserById } from '../services/profiles.js';
import { isModeratorEmail } from '../services/moderation.js';

// Run after requireAuth to load the account named by the token (ban and moderator flags apply at once).
export async function requireProfile(req, res, next) {
  try {
    const user = await findUserById(req.authUserId);
    if (!user) {
      // The account was deleted after the token was issued.
      return res.status(401).json({
        error: { code: 'UNAUTHENTICATED', message: 'Sign in to continue.' },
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
