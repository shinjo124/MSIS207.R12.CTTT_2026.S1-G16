// Rules for content moderation. Who is a moderator comes from the MODERATOR_EMAILS setting
// (comma-separated), so no database change is needed to add or remove one.

export const REPORT_REASONS = ['spam', 'harassment', 'inappropriate', 'false_info', 'other'];
export const REPORT_TARGETS = ['post', 'comment'];

export function moderatorEmails(setting = process.env.MODERATOR_EMAILS) {
  return new Set(String(setting || '')
    .split(',')
    .map((email) => email.trim().toLowerCase())
    .filter((email) => email.includes('@')));
}

export function isModeratorEmail(email, setting) {
  return typeof email === 'string' && moderatorEmails(setting).has(email.trim().toLowerCase());
}

function positiveId(value) {
  const id = Number(value);
  return Number.isSafeInteger(id) && id > 0 ? id : null;
}

// A report from the browser: what it points at, why, and an optional note.
export function validateReport(input) {
  const targetType = input?.targetType;
  const targetId = positiveId(input?.targetId);
  const reason = input?.reason;
  const rawNote = input?.note == null ? '' : input.note;
  if (!REPORT_TARGETS.includes(targetType) || !targetId || !REPORT_REASONS.includes(reason) || typeof rawNote !== 'string') return null;
  const note = rawNote.trim();
  if (note.length > 500) return null;
  if (reason === 'other' && !note) return null;
  return { targetType, targetId, reason, note: note || null };
}

// The reason a moderator gives for a ban (optional, kept short).
export function validateBanReason(value) {
  if (value == null) return '';
  if (typeof value !== 'string') return null;
  const reason = value.trim();
  return reason.length <= 255 ? reason : null;
}

// Group open reports by the post or comment they point at, most-reported first.
export function groupReports(rows) {
  const groups = new Map();
  for (const row of rows) {
    const key = `${row.targetType}:${row.targetId}`;
    const group = groups.get(key) || { targetType: row.targetType, targetId: Number(row.targetId), reports: [], reasons: [] };
    group.reports.push({ id: Number(row.id), reason: row.reason, note: row.note || null, reporter: row.reporter, createdAt: row.createdAt });
    if (!group.reasons.includes(row.reason)) group.reasons.push(row.reason);
    groups.set(key, group);
  }
  return [...groups.values()]
    .map((group) => ({ ...group, reportCount: group.reports.length, lastReportedAt: group.reports.reduce((latest, report) => (report.createdAt > latest ? report.createdAt : latest), group.reports[0].createdAt) }))
    .sort((a, b) => b.reportCount - a.reportCount || String(b.lastReportedAt).localeCompare(String(a.lastReportedAt)));
}

export const USER_PAGE_SIZE = 50;
const USER_FILTERS = ['all', 'banned'];

// The moderator's user search: free text (name, @username or email), a status filter and a page number.
export function parseUserSearch(query = {}) {
  const raw = typeof query.q === 'string' ? query.q.trim().replace(/^@/, '') : '';
  const page = Number(query.page);
  return {
    q: raw.slice(0, 100),
    filter: USER_FILTERS.includes(query.filter) ? query.filter : 'all',
    page: Number.isSafeInteger(page) && page >= 1 && page <= 1000 ? page : 1,
  };
}

// A LIKE pattern that matches the text anywhere, with %, _ and \ taken literally.
export function containsPattern(text) {
  return `%${String(text).replace(/[\\%_]/g, (char) => `\\${char}`)}%`;
}
