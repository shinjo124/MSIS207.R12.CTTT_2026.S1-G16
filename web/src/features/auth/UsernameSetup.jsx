import { useState } from 'react';
import { apiRequest } from '../../lib/api.js';
import { signOut } from '../../lib/auth.js';
import { t } from '../../lib/i18n.js';

// After the first Google sign-in: choose the @username friends use to find you. Shown until one is saved.
export default function UsernameSetup({ getToken, profile, onSaved }) {
  const suggestion = String(profile?.email || '').split('@')[0].toLowerCase().replace(/[^a-z0-9._-]/g, '').slice(0, 20);
  const [value, setValue] = useState(suggestion);
  const [error, setError] = useState('');
  const [saving, setSaving] = useState(false);

  async function save(event) {
    event.preventDefault();
    setSaving(true); setError('');
    try {
      const result = await apiRequest('/auth/username', { method: 'PUT', body: { username: value }, getToken });
      onSaved(result.data.username);
    } catch (saveError) { setError(saveError.message); } finally { setSaving(false); }
  }

  return (
    <section className="auth-card" aria-labelledby="username-title">
      {profile?.avatarUrl ? <img className="auth-avatar" src={profile.avatarUrl} alt="" /> : <span className="brand-mark" aria-hidden="true">T</span>}
      <h1 id="username-title">{t('Welcome, {name}!', { name: profile?.displayName || '' })}</h1>
      <p>{t('Choose a username so friends can find you')}</p>
      <form className="username-setup" onSubmit={save}>
        <label htmlFor="setup-username" className="visually-hidden">{t('Username')}</label>
        <div>
          <span aria-hidden="true">@</span>
          <input id="setup-username" value={value} maxLength={21} autoComplete="username" autoCapitalize="none" spellCheck={false} autoFocus
            onChange={(event) => setValue(event.target.value)} aria-describedby="setup-username-hint" />
        </div>
        <small id="setup-username-hint">{t('3–20 characters: letters a–z, numbers, dots, hyphens or underscores.')}</small>
        {error && <p className="form-error" role="alert">{error}</p>}
        <button className="primary-button" type="submit" disabled={saving || value.trim().length < 3}>{saving ? t('Saving…') : t('Continue')}</button>
      </form>
      <button className="text-button" type="button" onClick={signOut}>{t('Sign out')}</button>
    </section>
  );
}
