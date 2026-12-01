import { useEffect, useRef, useState } from 'react';
import { apiRequest } from '../../lib/api.js';
import { googleClientId, setSession } from '../../lib/auth.js';
import { getLanguage, t } from '../../lib/i18n.js';

const GIS_SRC = 'https://accounts.google.com/gsi/client';
let gisPromise;

// Load Google Identity Services once per page.
function loadGoogleScript() {
  if (window.google?.accounts?.id) return Promise.resolve();
  gisPromise ||= new Promise((resolve, reject) => {
    const script = document.createElement('script');
    script.src = GIS_SRC;
    script.async = true;
    script.onload = () => resolve();
    script.onerror = () => { gisPromise = null; reject(new Error('Google sign-in could not load.')); };
    document.head.append(script);
  });
  return gisPromise;
}

// Google's own "Sign in with Google" button. Its ID token goes to the API, which returns a Tripo session.
export default function GoogleSignInButton({ onSignedIn }) {
  const container = useRef(null);
  const [error, setError] = useState('');
  const [busy, setBusy] = useState(false);
  const language = getLanguage();

  useEffect(() => {
    let cancelled = false;
    loadGoogleScript().then(() => {
      if (cancelled || !container.current) return;
      window.google.accounts.id.initialize({
        client_id: googleClientId,
        ux_mode: 'popup',
        callback: async ({ credential }) => {
          setBusy(true); setError('');
          try {
            const result = await apiRequest('/auth/google', { method: 'POST', body: { credential } });
            setSession({ ...result.data });
            onSignedIn?.(result.data.user);
          } catch (signInError) {
            setError(signInError.message);
          } finally { setBusy(false); }
        },
      });
      container.current.replaceChildren();
      window.google.accounts.id.renderButton(container.current, {
        type: 'standard', theme: 'outline', size: 'large', shape: 'pill', text: 'continue_with', width: 280, locale: language === 'vi' ? 'vi' : 'en',
      });
    }).catch((loadError) => { if (!cancelled) setError(t(loadError.message)); });
    return () => { cancelled = true; };
  }, [language, onSignedIn]);

  return (
    <div className="google-sign-in">
      <div ref={container} aria-busy={busy} />
      {busy && <p role="status">{t('Signing you in…')}</p>}
      {error && <p className="form-error" role="alert">{error}</p>}
    </div>
  );
}
