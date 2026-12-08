import test from 'node:test';
import assert from 'node:assert/strict';
import {
  assertAdminRole,
  buildAuditLogEntry,
  parseRoleClaim,
  projectSafeCommunityReport,
  projectSafeUserMetadata,
  validateAuditReason,
  validateCuratedContentInput,
} from '../src/admin_api';

test('assertAdminRole strictly enforces server custom claims for admin and moderator', () => {
  assert.throws(
    () => assertAdminRole(undefined, 'moderator'),
    (err: Error) => err.message.includes('Authentication is required'),
  );

  assert.throws(
    () => assertAdminRole({ uid: 'u-1', token: {} }, 'moderator'),
    (err: Error) => err.message.includes('Administrator or Moderator'),
  );

  assert.throws(
    () => assertAdminRole({ uid: 'mod-1', token: { role: 'moderator' } }, 'admin'),
    (err: Error) => err.message.includes('Administrator privileges'),
  );

  const mod = assertAdminRole({ uid: 'mod-1', token: { role: 'moderator' } }, 'moderator');
  assert.deepEqual(mod, { uid: 'mod-1', role: 'moderator' });

  const admin = assertAdminRole({ uid: 'adm-1', token: { role: 'admin' } }, 'admin');
  assert.deepEqual(admin, { uid: 'adm-1', role: 'admin' });

  assert.equal(parseRoleClaim('superadmin'), 'user');
});

test('projectSafeUserMetadata strictly strips private spiritual fields', () => {
  const rawRecord = {
    uid: 'user-77',
    displayName: 'Ruth M.',
    email: 'ruth@example.com',
    role: 'user',
    disabled: false,
    accountStatus: 'active',
    createdAt: '2026-12-01T08:00:00.000Z',
    lastSignInAt: '2026-12-08T10:00:00.000Z',
    // Simulated accidental sensitive fields that must never leak:
    journalEntries: ['Private journal'],
    moodEntries: [{ mood: 'anxious', intensity: 8 }],
    prayers: ['Personal prayer'],
  };

  const projected = projectSafeUserMetadata(rawRecord);
  assert.deepEqual(Object.keys(projected).sort(), [
    'accountStatus',
    'createdAt',
    'displayName',
    'email',
    'lastSignInAt',
    'role',
    'uid',
  ]);
  assert.equal('journalEntries' in projected, false);
  assert.equal('moodEntries' in projected, false);
  assert.equal('prayers' in projected, false);
});

test('projectSafeCommunityReport never exposes anonymous request authorUid', () => {
  const report = projectSafeCommunityReport(
    'rep-1',
    {
      circleId: 'circle-1',
      requestId: 'req-1',
      reason: 'Off-topic spam link',
      status: 'open',
      reporterUid: 'reporter-9',
    },
    {
      body: 'Check out this unrelated link',
      isAnonymous: true,
      hidden: false,
      authorUid: 'secret-author-should-never-appear',
    },
  );

  assert.equal(report.reportId, 'rep-1');
  assert.equal(report.isAnonymousRequest, true);
  assert.equal(report.requestExcerpt, 'Check out this unrelated link');
  assert.equal('authorUid' in report, false);
});

test('validateCuratedContentInput enforces KJV 1769 immutability and canonical references', () => {
  assert.throws(
    () =>
      validateCuratedContentInput({
        collection: 'scripture_catalog',
        title: 'Altered verse attempt',
        summary: 'Attempting to inject custom verse text must fail.',
        scriptureReference: 'Psalm 23:1',
        verseText: 'Custom edited Bible text',
        reason: 'Testing immutability',
      }),
    (err: Error) => err.message.includes('immutable'),
  );

  assert.throws(
    () =>
      validateCuratedContentInput({
        collection: 'scripture_catalog',
        title: 'Bad reference',
        summary: 'Reference is not canonical book chapter:verse.',
        scriptureReference: 'Not a verse reference',
        reason: 'Testing validation',
      }),
    (err: Error) => err.message.includes('canonical KJV reference'),
  );

  const valid = validateCuratedContentInput({
    collection: 'fasting_themes',
    title: 'Seeking Wisdom Together',
    summary: 'A guided 3-day focus on stillness and wisdom in prayer.',
    scriptureReference: 'James 1:5',
    tag: 'wisdom',
    orderIndex: 2,
    reason: 'Added winter fasting theme',
  });

  assert.equal(valid.translation, 'KJV');
  assert.equal(valid.scriptureReference, 'James 1:5');
  assert.equal(valid.published, true);
});

test('audit log builder requires meaningful non-empty reason', () => {
  assert.throws(() => validateAuditReason('no'));
  const entry = buildAuditLogEntry({
    actorUid: 'adm-1',
    actorRole: 'admin',
    action: 'user.suspend',
    targetType: 'user',
    targetId: 'user-99',
    reason: 'Repeated spam reports in public Prayer Circle',
    metadata: { accountStatus: 'suspended' },
  });

  assert.equal(entry.actorUid, 'adm-1');
  assert.equal(entry.action, 'user.suspend');
  assert.equal(entry.reason, 'Repeated spam reports in public Prayer Circle');
  assert.ok(entry.timestamp);
});
