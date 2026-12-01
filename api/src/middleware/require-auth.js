import { authSecret, readSessionToken } from '../services/session-token.js';

// Runs on every request: a valid "Authorization: Bearer <Tripo token>" sets req.auth = { userId }.
export function readAuth(req, _res, next) {
  const header = req.get('authorization') || '';
  const token = header.startsWith('Bearer ') ? header.slice(7).trim() : '';
  const userId = token ? readSessionToken(token) : null;
  req.auth = userId ? { userId } : null;
  next();
}

// Protected routes: reject requests without a valid Tripo token.
export function requireAuth(req, res, next) {
  if (!authSecret()) {
    return res.status(503).json({
      error: { code: 'AUTH_NOT_CONFIGURED', message: 'Authentication is not configured.' },
    });
  }
  if (!req.auth?.userId) {
    return res.status(401).json({
      error: { code: 'UNAUTHENTICATED', message: 'Sign in to continue.' },
    });
  }
  req.authUserId = req.auth.userId;
  next();
}
