import { useEffect, useRef, useState } from 'react';
import { signOut } from '../../lib/auth.js';
import { useViewer } from '../../lib/viewer.js';
import { t } from '../../lib/i18n.js';

// Avatar button in the top bar: name, @username and Sign out.
export default function AccountMenu() {
  const viewer = useViewer();
  const [open, setOpen] = useState(false);
  const menu = useRef(null);

  useEffect(() => {
    if (!open) return undefined;
    const close = (event) => { if (!menu.current?.contains(event.target)) setOpen(false); };
    const escape = (event) => { if (event.key === 'Escape') setOpen(false); };
    document.addEventListener('pointerdown', close);
    document.addEventListener('keydown', escape);
    return () => { document.removeEventListener('pointerdown', close); document.removeEventListener('keydown', escape); };
  }, [open]);

  const initial = (viewer.displayName || '?').slice(0, 1).toUpperCase();
  return (
    <div className="account-menu" ref={menu}>
      <button type="button" className="account-button" aria-haspopup="menu" aria-expanded={open} aria-label={t('Account')} onClick={() => setOpen((value) => !value)}>
        {viewer.avatarUrl ? <img src={viewer.avatarUrl} alt="" referrerPolicy="no-referrer" /> : <span aria-hidden="true">{initial}</span>}
      </button>
      {open && <div className="account-popover" role="menu">
        <div className="account-who">
          <strong>{viewer.displayName}</strong>
          {viewer.username && <small>@{viewer.username}</small>}
          {viewer.email && <small>{viewer.email}</small>}
        </div>
        <button type="button" role="menuitem" onClick={() => { setOpen(false); signOut(); window.location.assign('/'); }}>{t('Sign out')}</button>
      </div>}
    </div>
  );
}
