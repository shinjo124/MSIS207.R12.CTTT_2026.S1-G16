import { useCallback } from 'react';
import GoogleSignInButton from './GoogleSignInButton.jsx';
import { safeReturnPath } from '../../lib/auth.js';
import { t } from '../../lib/i18n.js';

// /sign-in: one Google button. New and returning travellers use the same button.
export default function SignInPage() {
  const done = useCallback(() => {
    const target = safeReturnPath(new URLSearchParams(window.location.search).get('redirect_url'));
    window.location.replace(target);
  }, []);

  return (
    <section className="auth-card" aria-labelledby="sign-in-title">
      <span className="brand-mark" aria-hidden="true">T</span>
      <h1 id="sign-in-title">{t('Sign in to Tripo')}</h1>
      <p>{t('Use your Google account. New here? The same button creates your Tripo account.')}</p>
      <GoogleSignInButton onSignedIn={done} />
      <small>{t('Tripo only receives your name, email address and profile photo from Google.')}</small>
    </section>
  );
}
