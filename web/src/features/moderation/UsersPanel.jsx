import { useCallback, useEffect, useState } from 'react';
import { apiRequest } from '../../lib/api.js';
import { t } from '../../lib/i18n.js';
import { formatDateTime } from '../trips/trip-format.js';

// Every Tripo account: search by name, @username or email, ban or unban, or delete an account for good.
export default function UsersPanel({ getToken, busy, onAction, refreshKey, onTotal }) {
  const [draft, setDraft] = useState('');
  const [search, setSearch] = useState({ q: '', filter: 'all', page: 1 });
  const [users, setUsers] = useState([]);
  const [meta, setMeta] = useState({ total: 0, page: 1, pageSize: 50 });
  const [status, setStatus] = useState('loading');
  const [error, setError] = useState('');
  const [open, setOpen] = useState(null); // { id, kind: 'ban' | 'delete' }
  const [reason, setReason] = useState('');
  const [confirmText, setConfirmText] = useState('');

  const load = useCallback(async () => {
    setStatus('loading');
    setError('');
    const params = new URLSearchParams({ filter: search.filter, page: String(search.page) });
    if (search.q) params.set('q', search.q);
    try {
      const result = await apiRequest(`/moderation/users?${params}`, { getToken });
      setUsers(result.data);
      setMeta(result.meta);
      if (search.filter === 'all' && !search.q) onTotal?.(result.meta.total);
      setStatus('ready');
    } catch (requestError) {
      setError(requestError.message);
      setStatus('error');
    }
  }, [getToken, search, onTotal]);

  useEffect(() => { load(); }, [load, refreshKey]);

  function close() {
    setOpen(null);
    setReason('');
    setConfirmText('');
  }

  async function run(key, path, options) {
    const ok = await onAction(key, path, options);
    if (ok) {
      close();
      await load();
    }
  }

  const pages = Math.max(1, Math.ceil(meta.total / meta.pageSize));

  return (
    <div className="moderation-users">
      <form className="moderation-search" role="search" onSubmit={(event) => { event.preventDefault(); setSearch({ ...search, q: draft.trim(), page: 1 }); }}>
        <label className="visually-hidden" htmlFor="moderation-user-search">{t('Search users')}</label>
        <input id="moderation-user-search" type="search" value={draft} maxLength="100" placeholder={t('Name, @username or email')} onChange={(event) => setDraft(event.target.value)} />
        <button type="submit">{t('Search')}</button>
        <select aria-label={t('Show')} value={search.filter} onChange={(event) => setSearch({ ...search, filter: event.target.value, page: 1 })}>
          <option value="all">{t('All accounts')}</option>
          <option value="banned">{t('Banned only')}</option>
        </select>
      </form>
      {status === 'loading' && <p role="status">{t('Loading…')}</p>}
      {error && <p className="error-state" role="alert">{error}</p>}
      {status === 'ready' && <p className="moderation-meta">{t('{n} accounts', { n: meta.total })}</p>}
      {status === 'ready' && users.length === 0 && <p className="empty-state">{t('No accounts match.')}</p>}
      {status === 'ready' && users.length > 0 && <ul className="moderation-list">
        {users.map((user) => {
          const protectedAccount = user.isModerator || user.isSelf;
          const confirmWord = user.username || user.name;
          return (
            <li key={user.id} className="moderation-item moderation-user">
              <div className="moderation-user-head">
                {user.avatarUrl
                  ? <img className="moderation-avatar" src={user.avatarUrl} alt="" loading="lazy" referrerPolicy="no-referrer" />
                  : <span className="moderation-avatar" aria-hidden="true">{user.name.slice(0, 1).toUpperCase()}</span>}
                <div>
                  <p className="moderation-author">
                    {user.name}{user.username && <> · @{user.username}</>}
                    {user.isSelf && <b className="moderation-flag">{t('You')}</b>}
                    {user.isModerator && <b className="moderation-flag">{t('Moderator')}</b>}
                    {user.bannedAt && <b className="moderation-flag">{t('Banned')}</b>}
                  </p>
                  <p className="moderation-meta">{user.email} · {t('Joined {date}', { date: formatDateTime(user.createdAt, { dateStyle: 'medium' }) })} · {t('{trips} trips, {stories} stories', { trips: user.tripCount, stories: user.storyCount })}</p>
                  {user.bannedReason && <p className="moderation-meta">{t('Reason:')} {user.bannedReason}</p>}
                </div>
              </div>
              {!protectedAccount && <div className="moderation-actions">
                {user.bannedAt
                  ? <button type="button" disabled={Boolean(busy)} onClick={() => run(`unban-${user.id}`, `/moderation/users/${user.id}/unban`)}>{t('Unban')}</button>
                  : <button type="button" disabled={Boolean(busy)} onClick={() => { close(); setOpen({ id: user.id, kind: 'ban' }); }}>{t('Ban account')}</button>}
                <button type="button" className="danger" disabled={Boolean(busy)} onClick={() => { close(); setOpen({ id: user.id, kind: 'delete' }); }}>{t('Delete account')}</button>
              </div>}
              {open?.id === user.id && open.kind === 'ban' && <form className="moderation-ban" onSubmit={(event) => { event.preventDefault(); run(`ban-${user.id}`, `/moderation/users/${user.id}/ban`, { body: { reason: reason.trim() } }); }}>
                <p><strong>{t('Ban {name}?', { name: user.name })}</strong> {t('They will not be able to post, comment or send messages, and their stories and comments will be hidden.')}</p>
                <label>{t('Reason (optional)')} <input value={reason} maxLength="255" onChange={(event) => setReason(event.target.value)} /></label>
                <div><button type="submit" className="danger" disabled={Boolean(busy)}>{t('Ban account')}</button><button type="button" onClick={close}>{t('Cancel')}</button></div>
              </form>}
              {open?.id === user.id && open.kind === 'delete' && <form className="moderation-ban" onSubmit={(event) => { event.preventDefault(); run(`delete-user-${user.id}`, `/moderation/users/${user.id}`, { method: 'DELETE' }); }}>
                <p><strong>{t('Delete {name} for good?', { name: user.name })}</strong> {t('This removes the account with all of its trips, stories, comments, likes and messages. It cannot be undone, and the person can still sign up again with Google.')}</p>
                <label>{t('Type {word} to confirm', { word: confirmWord })} <input value={confirmText} autoComplete="off" onChange={(event) => setConfirmText(event.target.value)} /></label>
                <div><button type="submit" className="danger" disabled={Boolean(busy) || confirmText.trim() !== confirmWord}>{t('Delete permanently')}</button><button type="button" onClick={close}>{t('Cancel')}</button></div>
              </form>}
            </li>
          );
        })}
      </ul>}
      {status === 'ready' && pages > 1 && <div className="moderation-pages">
        <button type="button" disabled={search.page <= 1} onClick={() => setSearch({ ...search, page: search.page - 1 })}>{t('Previous')}</button>
        <span>{t('Page {page} of {pages}', { page: search.page, pages })}</span>
        <button type="button" disabled={search.page >= pages} onClick={() => setSearch({ ...search, page: search.page + 1 })}>{t('Next')}</button>
      </div>}
    </div>
  );
}
