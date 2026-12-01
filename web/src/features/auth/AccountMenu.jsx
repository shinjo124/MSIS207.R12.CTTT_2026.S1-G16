import { useEffect, useRef, useState } from 'react';
import { apiRequest } from '../../lib/api.js';
import { getToken, signOut } from '../../lib/auth.js';
import { setViewer, useViewer } from '../../lib/viewer.js';
import { t } from '../../lib/i18n.js';

// Avatar button in the top bar: name, @username (changeable here) and Sign out.
export default function AccountMenu() {
  const viewer = useViewer();
  const [open, setOpen] = useState(false);
  const [editing, setEditing] = useState(false);
  const [value, setValue] = useState('');
  const [error, setError] = useState('');
  const [saving, setSaving] = useState(false);
  const menu = useRef(null);

  useEffect(() => {
    if (!open) { setEditing(false); return undefined; }
    const close = (event) => { if (!menu.current?.contains(event.target)) setOpen(false); };
    const escape = (event) => { if (event.key === 'Escape') setOpen(false); };
    document.addEventListener('pointerdown', close);
    document.addEventListener('keydown', escape);
    return () => { document.removeEventListener('pointerdown', close); document.removeEventListener('keydown', escape); };
  }, [open]);

  async function saveUsername(event) {
    event.preventDefault();
    setSaving(true); setError('');
    try {
      const result = await apiRequest('/auth/username', { method: 'PUT', body: { username: value }, getToken });
      setViewer({ ...viewer, username: result.data.username });
      setEditing(false);
    } catch (saveError) { setError(saveError.message); } finally { setSaving(false); }
  }

  const initial = (viewer.displayName || '?').slice(0, 1).toUpperCase();
  return (
    <div className="account-menu" ref={menu}>
      <button type="button" className="account-button" aria-haspopup="menu" aria-expanded={open} aria-label={t('Account')} onClick={() => setOpen((current) => !current)}>
        {viewer.avatarUrl ? <img src={viewer.avatarUrl} alt="" referrerPolicy="no-referrer" /> : <span aria-hidden="true">{initial}</span>}
      </button>
      {open && <div className="account-popover" role="menu">
        <div className="account-who">
          <strong>{viewer.displayName}</strong>
          {viewer.username && <small>@{viewer.username}</small>}
          {viewer.email && <small>{viewer.email}</small>}
        </div>
        {editing
          ? <form className="account-username" onSubmit={saveUsername}>
            <label htmlFor="account-username-input">{t('New username')}</label>
            <div><span aria-hidden="true">@</span><input id="account-username-input" value={value} maxLength={21} autoComplete="off" autoCapitalize="none" spellCheck={false} autoFocus onChange={(event) => setValue(event.target.value)} /></div>
            {error && <p className="form-error" role="alert">{error}</p>}
            <div className="account-username-actions">
              <button type="button" className="text-button" onClick={() => setEditing(false)}>{t('Cancel')}</button>
              <button type="submit" className="primary-button" disabled={saving || value.trim().length < 3}>{t('Save')}</button>
            </div>
          </form>
          : <button type="button" role="menuitem" onClick={() => { setValue(viewer.username || ''); setError(''); setEditing(true); }}>{t('Change username')}</button>}
        <button type="button" role="menuitem" onClick={() => { setOpen(false); signOut(); window.location.assign('/'); }}>{t('Sign out')}</button>
      </div>}
    </div>
  );
}
