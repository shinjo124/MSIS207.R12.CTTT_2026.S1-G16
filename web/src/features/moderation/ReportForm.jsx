import { useState } from 'react';
import { apiRequest } from '../../lib/api.js';
import { t } from '../../lib/i18n.js';

export const REPORT_REASONS = [
  ['spam', 'Spam or advertising'],
  ['harassment', 'Harassment or hate'],
  ['inappropriate', 'Inappropriate photo or text'],
  ['false_info', 'False information'],
  ['other', 'Something else'],
];

export function reasonLabel(code) {
  return t(REPORT_REASONS.find(([value]) => value === code)?.[1] || code);
}

// Small inline form to report a story or a comment to the moderators.
export default function ReportForm({ targetType, targetId, getToken, onClose }) {
  const [reason, setReason] = useState('');
  const [note, setNote] = useState('');
  const [busy, setBusy] = useState(false);
  const [message, setMessage] = useState('');
  const [sent, setSent] = useState(false);

  async function submit(event) {
    event.preventDefault();
    if (!reason) return setMessage(t('Choose a reason.'));
    if (reason === 'other' && !note.trim()) return setMessage(t('Tell the moderators what is wrong.'));
    setBusy(true);
    setMessage('');
    try {
      await apiRequest('/reports', { method: 'POST', getToken, body: { targetType, targetId, reason, note: note.trim() || null } });
      setSent(true);
      setMessage(t('Thanks. A moderator will review it.'));
    } catch (requestError) {
      setMessage(requestError.message);
    } finally {
      setBusy(false);
    }
  }

  const legend = targetType === 'post' ? t('Report this story') : t('Report this comment');
  return (
    <form className="report-form" onSubmit={submit}>
      <fieldset disabled={busy || sent}>
        <legend>{legend}</legend>
        {REPORT_REASONS.map(([value, label]) => (
          <label key={value} className="report-reason">
            <input type="radio" name={`reason-${targetType}-${targetId}`} value={value} checked={reason === value} onChange={() => setReason(value)} />
            {t(label)}
          </label>
        ))}
        <label className="report-note">{t('Details (optional)')}
          <textarea rows="2" maxLength="500" value={note} onChange={(event) => setNote(event.target.value)} required={reason === 'other'} />
        </label>
      </fieldset>
      {message && <p className={sent ? 'story-success' : 'error-state'} role={sent ? 'status' : 'alert'}>{message}</p>}
      <div className="report-actions">
        {!sent && <button type="submit" disabled={busy}>{busy ? t('Sending…') : t('Send report')}</button>}
        <button type="button" onClick={onClose}>{sent ? t('Close') : t('Cancel')}</button>
      </div>
    </form>
  );
}
