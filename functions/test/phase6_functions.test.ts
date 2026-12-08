import test from 'node:test';
import assert from 'node:assert/strict';
import {
  buildPublicRequestDocument,
  computeNextCircleStreak,
  generateInviteCode,
  hashInviteCode,
  isWithinRateLimit,
  validatePrayerRequestBody,
} from '../src/prayer_circle';
import { buildMoodReflectionPayload } from '../src/mood_reflection';

test('anonymous prayer requests strip authorUid and real displayName from public document', () => {
  const built = buildPublicRequestDocument({
    body: 'Please pray for wisdom before tomorrow’s meeting.',
    isAnonymous: true,
    authorUid: 'user-secret-123',
    authorDisplayName: 'Daniel Moyo',
    todayIso: '2026-12-08',
  });

  assert.equal(built.publicDoc.isAnonymous, true);
  assert.equal(built.publicDoc.authorDisplayName, 'Anonymous');
  assert.equal('authorUid' in built.publicDoc, false);
  assert.equal(built.authorMappingDoc.authorUid, 'user-secret-123');
});

test('named prayer requests preserve displayName and authorUid', () => {
  const built = buildPublicRequestDocument({
    body: 'Grateful for answered prayer this week.',
    isAnonymous: false,
    authorUid: 'user-456',
    authorDisplayName: 'Sarah K.',
    todayIso: '2026-12-08',
  });

  assert.equal(built.publicDoc.isAnonymous, false);
  assert.equal(built.publicDoc.authorDisplayName, 'Sarah K.');
  assert.equal(built.publicDoc.authorUid, 'user-456');
});

test('invite code hashing is case/hyphen-insensitive and rate limiter enforces window', () => {
  const code = generateInviteCode();
  assert.match(code, /^QAV-[A-Z2-9]{4}-[A-Z2-9]{4}$/);
  assert.equal(hashInviteCode(code), hashInviteCode(code.toLowerCase().replace(/-/g, '')));

  const now = 10_000_000;
  const tenRecent = Array.from({ length: 10 }, (_, i) => now - i * 1000);
  assert.equal(isWithinRateLimit({ recentTimestampsMs: tenRecent, nowMs: now }), false);
  assert.equal(
    isWithinRateLimit({ recentTimestampsMs: [now - 4_000_000], nowMs: now }),
    true,
  );
  assert.throws(() => validatePrayerRequestBody('hi'));
});

test('computeNextCircleStreak increments on consecutive days and resets on gaps', () => {
  assert.deepEqual(
    computeNextCircleStreak({
      previousLastActiveDateIso: null,
      previousStreakDays: 0,
      todayIso: '2026-12-08',
    }),
    { streakDays: 1, lastActiveDateIso: '2026-12-08' },
  );
  assert.deepEqual(
    computeNextCircleStreak({
      previousLastActiveDateIso: '2026-12-07',
      previousStreakDays: 5,
      todayIso: '2026-12-08',
    }),
    { streakDays: 6, lastActiveDateIso: '2026-12-08' },
  );
  assert.deepEqual(
    computeNextCircleStreak({
      previousLastActiveDateIso: '2026-12-05',
      previousStreakDays: 14,
      todayIso: '2026-12-08',
    }),
    { streakDays: 1, lastActiveDateIso: '2026-12-08' },
  );
});

test('buildMoodReflectionPayload enforces curated fallback and 280-char cap', () => {
  const fallback = buildMoodReflectionPayload({
    moodKey: 'anxious',
    intensity: 7,
    scriptureRef: 'Philippians 4:6-7',
    aiEnabled: false,
  });
  assert.equal(fallback.usedAi, false);
  assert.ok(fallback.encouragement.length > 20);

  const longAi = buildMoodReflectionPayload({
    moodKey: 'weary',
    intensity: 8,
    scriptureRef: 'Isaiah 40:31',
    aiEnabled: true,
    aiCandidateText: 'A'.repeat(400),
  });
  assert.equal(longAi.usedAi, true);
  assert.equal(longAi.encouragement.length, 280);
});
