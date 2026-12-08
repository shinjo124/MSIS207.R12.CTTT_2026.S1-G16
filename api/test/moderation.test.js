import test from 'node:test';
import assert from 'node:assert/strict';
import { groupReports, isModeratorEmail, moderatorEmails, validateBanReason, validateReport } from '../src/services/moderation.js';

test('moderators come from a comma-separated email list, ignoring case and spaces', () => {
  const setting = ' Lam@Example.com, kiet@example.com ,, not-an-email ';
  assert.deepEqual([...moderatorEmails(setting)], ['lam@example.com', 'kiet@example.com']);
  assert.equal(isModeratorEmail('LAM@example.com', setting), true);
  assert.equal(isModeratorEmail('someone@example.com', setting), false);
  assert.equal(isModeratorEmail(undefined, setting), false);
  assert.equal(isModeratorEmail('lam@example.com', ''), false);
});

test('reports need a known target, a known reason, and a note when the reason is other', () => {
  assert.deepEqual(validateReport({ targetType: 'post', targetId: '12', reason: 'spam' }), { targetType: 'post', targetId: 12, reason: 'spam', note: null });
  assert.deepEqual(validateReport({ targetType: 'comment', targetId: 3, reason: 'other', note: '  rude  ' }), { targetType: 'comment', targetId: 3, reason: 'other', note: 'rude' });
  assert.equal(validateReport({ targetType: 'comment', targetId: 3, reason: 'other', note: ' ' }), null);
  assert.equal(validateReport({ targetType: 'user', targetId: 3, reason: 'spam' }), null);
  assert.equal(validateReport({ targetType: 'post', targetId: 0, reason: 'spam' }), null);
  assert.equal(validateReport({ targetType: 'post', targetId: 1, reason: 'boring' }), null);
  assert.equal(validateReport({ targetType: 'post', targetId: 1, reason: 'spam', note: 'x'.repeat(501) }), null);
  assert.equal(validateReport(null), null);
});

test('ban reasons are optional and short', () => {
  assert.equal(validateBanReason(undefined), '');
  assert.equal(validateBanReason('  spam links '), 'spam links');
  assert.equal(validateBanReason('x'.repeat(256)), null);
  assert.equal(validateBanReason(5), null);
});

test('open reports are grouped per target, most reported first', () => {
  const groups = groupReports([
    { id: 1, targetType: 'post', targetId: 7, reason: 'spam', note: null, reporter: 'A', createdAt: '2026-11-01' },
    { id: 2, targetType: 'comment', targetId: 7, reason: 'harassment', note: 'mean', reporter: 'B', createdAt: '2026-11-03' },
    { id: 3, targetType: 'post', targetId: 7, reason: 'spam', note: null, reporter: 'C', createdAt: '2026-11-02' },
    { id: 4, targetType: 'post', targetId: 7, reason: 'other', note: 'ads', reporter: 'D', createdAt: '2026-11-01' },
  ]);
  assert.deepEqual(groups.map((group) => [group.targetType, group.targetId, group.reportCount]), [['post', 7, 3], ['comment', 7, 1]]);
  assert.deepEqual(groups[0].reasons, ['spam', 'other']);
  assert.equal(groups[0].lastReportedAt, '2026-11-02');
});

test('the user search trims text, drops a leading @ and keeps the page in range', async () => {
  const { parseUserSearch, containsPattern } = await import('../src/services/moderation.js');
  assert.deepEqual(parseUserSearch({ q: '  @kiet ', page: '3', filter: 'banned' }), { q: 'kiet', filter: 'banned', page: 3 });
  assert.deepEqual(parseUserSearch({ q: ['x'], page: '0', filter: 'admins' }), { q: '', filter: 'all', page: 1 });
  assert.deepEqual(parseUserSearch(), { q: '', filter: 'all', page: 1 });
  assert.equal(parseUserSearch({ q: 'a'.repeat(150) }).q.length, 100);
  assert.equal(parseUserSearch({ page: '1.5' }).page, 1);
  assert.equal(containsPattern('50%_off\\'), '%50\\%\\_off\\\\%');
});
