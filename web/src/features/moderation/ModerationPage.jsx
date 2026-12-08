import { useCallback, useEffect, useState } from 'react';
import { apiRequest } from '../../lib/api.js';
import { t } from '../../lib/i18n.js';
import { formatDateTime } from '../trips/trip-format.js';
import { reasonLabel } from './ReportForm.jsx';
import UsersPanel from './UsersPanel.jsx';
import './moderation.css';

// Moderators review reported stories and comments, hidden stories, banned accounts and every Tripo account.
export default function ModerationPage({ getToken }) {
  const [tab, setTab] = useState('reports');
  const [reports, setReports] = useState([]);
  const [hidden, setHidden] = useState([]);
  const [banned, setBanned] = useState([]);
  const [status, setStatus] = useState('loading');
  const [error, setError] = useState('');
  const [busy, setBusy] = useState('');
  const [banTarget, setBanTarget] = useState(null);
  const [banReason, setBanReason] = useState('');
  const [userTotal, setUserTotal] = useState(null);
  const [usersRefresh, setUsersRefresh] = useState(0);

  const load = useCallback(async () => {
    setError('');
    try {
      const [reportResult, hiddenResult, bannedResult, usersResult] = await Promise.all([
        apiRequest('/moderation/reports', { getToken }),
        apiRequest('/moderation/posts/hidden', { getToken }),
        apiRequest('/moderation/users/banned', { getToken }),
        apiRequest('/moderation/users?filter=all&page=1', { getToken }),
      ]);
      setUserTotal(usersResult.meta.total);
      setReports(reportResult.data);
      setHidden(hiddenResult.data);
      setBanned(bannedResult.data);
      setStatus('ready');
    } catch (requestError) {
      setError(requestError.message);
      setStatus('error');
    }
  }, [getToken]);

  useEffect(() => { load(); }, [load]);

  // Run one moderator action, then reload the lists. Returns true when it worked.
  async function act(key, path, options = {}) {
    if (busy) return false;
    setBusy(key);
    setError('');
    try {
      await apiRequest(path, { method: 'POST', getToken, ...options });
      await load();
      return true;
    } catch (requestError) {
      setError(requestError.message);
      return false;
    } finally {
      setBusy('');
    }
  }

  function refreshAll() {
    load();
    setUsersRefresh((value) => value + 1);
  }

  async function confirmBan(event) {
    event.preventDefault();
    await act(`ban-${banTarget.id}`, `/moderation/users/${banTarget.id}/ban`, { body: { reason: banReason.trim() } });
    setBanTarget(null);
    setBanReason('');
  }

  const tabs = [
    ['reports', t('Reports'), reports.length],
    ['hidden', t('Hidden stories'), hidden.length],
    ['banned', t('Banned accounts'), banned.length],
    ['users', t('All users'), userTotal ?? '…'],
  ];

  return (
    <section className="panel moderation" aria-labelledby="moderation-title">
      <div className="section-heading">
        <div><h1 id="moderation-title">{t('Moderation')}</h1><p>{t('Review reported content and keep Tripo friendly.')}</p></div>
        <button type="button" onClick={refreshAll} disabled={status === 'loading' || Boolean(busy)}>{t('Refresh')}</button>
      </div>
      <div className="moderation-tabs" role="tablist">
        {tabs.map(([key, label, count]) => (
          <button key={key} type="button" role="tab" aria-selected={tab === key} onClick={() => setTab(key)}>
            {label} <b>{count}</b>
          </button>
        ))}
      </div>
      {status === 'loading' && tab !== 'users' && <p role="status">{t('Loading…')}</p>}
      {error && <p className="error-state" role="alert">{error}</p>}

      {banTarget && tab !== 'users' && <form className="moderation-ban" onSubmit={confirmBan}>
        <p><strong>{t('Ban {name}?', { name: banTarget.name })}</strong> {t('They will not be able to post, comment or send messages, and their stories and comments will be hidden.')}</p>
        <label>{t('Reason (optional)')} <input value={banReason} maxLength="255" onChange={(event) => setBanReason(event.target.value)} /></label>
        <div><button type="submit" className="danger" disabled={Boolean(busy)}>{t('Ban account')}</button><button type="button" onClick={() => setBanTarget(null)}>{t('Cancel')}</button></div>
      </form>}

      {status === 'ready' && tab === 'reports' && (reports.length === 0
        ? <p className="empty-state">{t('No open reports. All clear!')}</p>
        : <ul className="moderation-list">
          {reports.map((group) => {
            const key = `${group.targetType}-${group.targetId}`;
            const content = group.content;
            return (
              <li key={key} className="moderation-item">
                <p className="moderation-meta">
                  <span className="moderation-kind">{group.targetType === 'post' ? t('Story') : t('Comment')}</span>
                  {t('{n} reports', { n: group.reportCount })} · {group.reasons.map(reasonLabel).join(', ')}
                </p>
                {content ? <>
                  <p className="moderation-author">{content.author}{content.authorUsername && <> · @{content.authorUsername}</>}{content.authorBanned && <b className="moderation-flag">{t('Banned')}</b>}{content.hidden && <b className="moderation-flag">{t('Hidden')}</b>}</p>
                  {content.imageUrl && <img className="moderation-thumb" src={content.imageUrl} alt="" loading="lazy" />}
                  <blockquote>{content.body}</blockquote>
                </> : <p className="moderation-gone">{t('This content was already deleted.')}</p>}
                <details className="moderation-notes">
                  <summary>{t('See reports')}</summary>
                  <ul>{group.reports.map((report) => <li key={report.id}>{report.reporter}: {reasonLabel(report.reason)}{report.note && <> — “{report.note}”</>} <time>{formatDateTime(report.createdAt)}</time></li>)}</ul>
                </details>
                <div className="moderation-actions">
                  {content && group.targetType === 'post' && !content.hidden && <button type="button" disabled={Boolean(busy)} onClick={() => act(`hide-${key}`, `/moderation/posts/${group.targetId}/hide`)}>{t('Hide story')}</button>}
                  {content && <button type="button" className="danger" disabled={Boolean(busy)} onClick={() => act(`delete-${key}`, group.targetType === 'post' ? `/moderation/posts/${group.targetId}` : `/moderation/comments/${group.targetId}`, { method: 'DELETE' })}>{group.targetType === 'post' ? t('Delete story') : t('Delete comment')}</button>}
                  {content && !content.authorBanned && <button type="button" disabled={Boolean(busy)} onClick={() => setBanTarget({ id: content.authorId, name: content.author })}>{t('Ban author')}</button>}
                  <button type="button" disabled={Boolean(busy)} onClick={() => act(`dismiss-${key}`, '/moderation/reports/dismiss', { body: { targetType: group.targetType, targetId: group.targetId } })}>{t('Dismiss')}</button>
                </div>
              </li>
            );
          })}
        </ul>)}

      {status === 'ready' && tab === 'hidden' && (hidden.length === 0
        ? <p className="empty-state">{t('No hidden stories.')}</p>
        : <ul className="moderation-list">
          {hidden.map((post) => (
            <li key={post.id} className="moderation-item">
              <p className="moderation-author">{post.author}{post.authorUsername && <> · @{post.authorUsername}</>} · <time>{formatDateTime(post.hiddenAt)}</time></p>
              <blockquote>{post.body}</blockquote>
              <div className="moderation-actions">
                <button type="button" disabled={Boolean(busy)} onClick={() => act(`unhide-${post.id}`, `/moderation/posts/${post.id}/unhide`)}>{t('Show again')}</button>
                <button type="button" className="danger" disabled={Boolean(busy)} onClick={() => act(`delete-hidden-${post.id}`, `/moderation/posts/${post.id}`, { method: 'DELETE' })}>{t('Delete story')}</button>
              </div>
            </li>
          ))}
        </ul>)}

      {status === 'ready' && tab === 'banned' && (banned.length === 0
        ? <p className="empty-state">{t('No banned accounts.')}</p>
        : <ul className="moderation-list">
          {banned.map((user) => (
            <li key={user.id} className="moderation-item">
              <p className="moderation-author">{user.name}{user.username && <> · @{user.username}</>} · <time>{formatDateTime(user.bannedAt)}</time></p>
              {user.reason && <p>{t('Reason:')} {user.reason}</p>}
              <div className="moderation-actions">
                <button type="button" disabled={Boolean(busy)} onClick={() => act(`unban-${user.id}`, `/moderation/users/${user.id}/unban`)}>{t('Unban')}</button>
              </div>
            </li>
          ))}
        </ul>)}
      {tab === 'users' && <UsersPanel getToken={getToken} busy={busy} onAction={act} refreshKey={usersRefresh} onTotal={setUserTotal} />}
    </section>
  );
}
