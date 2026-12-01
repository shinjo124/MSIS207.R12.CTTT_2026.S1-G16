import { t } from '../../lib/i18n.js';
// Protected screens wait for both Google sign-in and the profile from /api/auth/me.
export default function ProfileGate({ isSignedIn, profileStatus, profileError, action, children }) {
  if (profileStatus === 'loading') return <p className="empty-state" role="status">{t("Setting up your profile…")}</p>;
  if (!isSignedIn) {
    return (
      <div className="panel empty-panel">
        <p>{t("Sign in to {action}.", { action: t(action) })}</p>
        <a className="primary-button" href={`/sign-in?redirect_url=${encodeURIComponent(window.location.pathname + window.location.search)}`}>{t("Sign in")}</a>
      </div>
    );
  }
  if (profileStatus === 'error') {
    return <p className="empty-state error-state" role="alert">{t("Profile setup failed:")} {profileError || t("Check the API connection and try again.")}</p>;
  }
  return children;
}
