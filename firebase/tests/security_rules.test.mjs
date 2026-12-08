import { readFileSync } from 'node:fs';
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import { after, before, beforeEach, describe, it } from 'node:test';
import {
  assertFails,
  assertSucceeds,
  initializeTestEnvironment,
} from '@firebase/rules-unit-testing';
import { doc, getDoc, setDoc, updateDoc } from 'firebase/firestore';
import { ref, uploadString, getBytes } from 'firebase/storage';

const __dirname = dirname(fileURLToPath(import.meta.url));
const projectId = 'demo-qavah-rules-test';

let testEnv;

before(async () => {
  testEnv = await initializeTestEnvironment({
    projectId,
    firestore: {
      host: '127.0.0.1',
      port: 8080,
      rules: readFileSync(resolve(__dirname, '../firestore.rules'), 'utf8'),
    },
    storage: {
      host: '127.0.0.1',
      port: 9199,
      rules: readFileSync(resolve(__dirname, '../storage.rules'), 'utf8'),
    },
  });
});

beforeEach(async () => {
  await testEnv.clearFirestore();
  await testEnv.clearStorage();
});

after(async () => {
  await testEnv.cleanup();
});

describe('Firestore Security Rules — Baseline Isolation & Anti-Escalation', () => {
  it('denies unauthenticated reads and writes to user profiles', async () => {
    const anonDb = testEnv.unauthenticatedContext().firestore();
    await assertFails(getDoc(doc(anonDb, 'users/alice')));
    await assertFails(setDoc(doc(anonDb, 'users/alice'), { displayName: 'Alice' }));
  });

  it('allows owner to create and read own profile and private journal, but blocks other users', async () => {
    const aliceDb = testEnv.authenticatedContext('alice').firestore();
    const bobDb = testEnv.authenticatedContext('bob').firestore();

    await assertSucceeds(
      setDoc(doc(aliceDb, 'users/alice'), {
        displayName: 'Alice',
        email: 'alice@example.com',
        createdAt: 1700000000000,
      }),
    );
    await assertSucceeds(getDoc(doc(aliceDb, 'users/alice')));

    await assertSucceeds(
      setDoc(doc(aliceDb, 'users/alice/journal_entries/j1'), {
        title: 'Private Reflection',
        body: 'Personal note',
      }),
    );

    // Bob must be blocked from Alice's profile and private journal
    await assertFails(getDoc(doc(bobDb, 'users/alice')));
    await assertFails(getDoc(doc(bobDb, 'users/alice/journal_entries/j1')));
    await assertFails(
      setDoc(doc(bobDb, 'users/alice/journal_entries/j2'), { title: 'Injected' }),
    );
  });

  it('prevents client privilege escalation via role or isAdmin fields', async () => {
    const aliceDb = testEnv.authenticatedContext('alice').firestore();

    await assertFails(
      setDoc(doc(aliceDb, 'users/alice'), {
        displayName: 'Alice',
        role: 'admin',
      }),
    );
    await assertFails(
      setDoc(doc(aliceDb, 'users/alice'), {
        displayName: 'Alice',
        isAdmin: true,
      }),
    );

    await assertSucceeds(
      setDoc(doc(aliceDb, 'users/alice'), {
        displayName: 'Alice',
        createdAt: 1700000000000,
      }),
    );

    // Legitimate owner profile update must succeed
    await assertSucceeds(
      updateDoc(doc(aliceDb, 'users/alice'), { displayName: 'Alice Updated' }),
    );

    // Privilege escalation & immutable field updates must fail
    await assertFails(
      updateDoc(doc(aliceDb, 'users/alice'), { role: 'admin' }),
    );
    await assertFails(
      updateDoc(doc(aliceDb, 'users/alice'), { accountStatus: 'verified' }),
    );
    await assertFails(
      updateDoc(doc(aliceDb, 'users/alice'), { createdAt: 123 }),
    );
  });

  it('prevents admins from directly reading users private journals or mood entries', async () => {
    await testEnv.withSecurityRulesDisabled(async (ctx) => {
      await setDoc(doc(ctx.firestore(), 'users/alice/journal_entries/j1'), {
        title: 'Secret',
      });
      await setDoc(doc(ctx.firestore(), 'users/alice/mood_entries/m1'), {
        mood: 'anxious',
        intensity: 7,
      });
    });

    const adminDb = testEnv
      .authenticatedContext('admin-user', { role: 'admin' })
      .firestore();

    await assertFails(getDoc(doc(adminDb, 'users/alice/journal_entries/j1')));
    await assertFails(getDoc(doc(adminDb, 'users/alice/mood_entries/m1')));
  });

  it('isolates private Prayer Circles and locks anonymous request_authors to server-only', async () => {
    await testEnv.withSecurityRulesDisabled(async (ctx) => {
      const db = ctx.firestore();
      await setDoc(doc(db, 'circles/private-1'), {
        name: 'Family Circle',
        visibility: 'private',
      });
      await setDoc(doc(db, 'circles/private-1/members/alice'), {
        role: 'owner',
      });
      await setDoc(doc(db, 'circles/private-1/requests/r1'), {
        isAnonymous: true,
        displayName: 'Anonymous',
        body: 'Please pray for wisdom.',
      });
      await setDoc(doc(db, 'circles/private-1/request_authors/r1'), {
        authorUid: 'alice',
      });
      await setDoc(doc(db, 'circles/private-1/requests/r1/prayers/alice'), {
        uid: 'alice',
        dateIso: '2026-12-08',
      });
      await setDoc(doc(db, 'circle_invitations/hash-abc'), {
        circleId: 'private-1',
      });
    });

    const aliceDb = testEnv.authenticatedContext('alice').firestore();
    const bobDb = testEnv.authenticatedContext('bob').firestore();
    const adminDb = testEnv
      .authenticatedContext('admin-user', { role: 'admin' })
      .firestore();

    // Member can read private circle, request, and own "I prayed" ledger
    await assertSucceeds(getDoc(doc(aliceDb, 'circles/private-1')));
    await assertSucceeds(getDoc(doc(aliceDb, 'circles/private-1/requests/r1')));
    await assertSucceeds(
      getDoc(doc(aliceDb, 'circles/private-1/requests/r1/prayers/alice')),
    );

    // Non-member cannot read private circle, requests, or another user's prayed ledger
    await assertFails(getDoc(doc(bobDb, 'circles/private-1')));
    await assertFails(getDoc(doc(bobDb, 'circles/private-1/requests/r1')));
    await assertFails(
      getDoc(doc(bobDb, 'circles/private-1/requests/r1/prayers/alice')),
    );

    // Clients cannot forge requests, prayed records, or read/write circle_invitations
    await assertFails(
      setDoc(doc(aliceDb, 'circles/private-1/requests/r2'), { body: 'Forged' }),
    );
    await assertFails(
      setDoc(doc(aliceDb, 'circles/private-1/requests/r1/prayers/alice'), {
        uid: 'alice',
      }),
    );
    await assertFails(getDoc(doc(aliceDb, 'circle_invitations/hash-abc')));

    // Nobody (not even members or client admins) can read or write request_authors
    await assertFails(getDoc(doc(aliceDb, 'circles/private-1/request_authors/r1')));
    await assertFails(getDoc(doc(bobDb, 'circles/private-1/request_authors/r1')));
    await assertFails(getDoc(doc(adminDb, 'circles/private-1/request_authors/r1')));
  });

  it('enforces admin-only read and server-only write on audit_logs', async () => {
    await testEnv.withSecurityRulesDisabled(async (ctx) => {
      await setDoc(doc(ctx.firestore(), 'audit_logs/log1'), {
        action: 'user_suspended',
        actorUid: 'admin-user',
      });
    });

    const aliceDb = testEnv.authenticatedContext('alice').firestore();
    const modDb = testEnv
      .authenticatedContext('mod-user', { role: 'moderator' })
      .firestore();
    const adminDb = testEnv
      .authenticatedContext('admin-user', { role: 'admin' })
      .firestore();

    await assertFails(getDoc(doc(aliceDb, 'audit_logs/log1')));
    await assertFails(getDoc(doc(modDb, 'audit_logs/log1')));
    await assertSucceeds(getDoc(doc(adminDb, 'audit_logs/log1')));
    await assertFails(
      setDoc(doc(adminDb, 'audit_logs/log2'), { action: 'tampered' }),
    );
    await assertFails(
      updateDoc(doc(adminDb, 'audit_logs/log1'), { action: 'tampered' }),
    );
  });

  it('routes moderation and curated content writes exclusively through audited Cloud Functions', async () => {
    await testEnv.withSecurityRulesDisabled(async (ctx) => {
      const db = ctx.firestore();
      await setDoc(doc(db, 'community_reports/rep1'), {
        reporterUid: 'alice',
        circleId: 'c1',
        requestId: 'r1',
        reason: 'Spam',
        status: 'open',
      });
      await setDoc(doc(db, 'scripture_catalog/daily1'), {
        title: 'Stillness',
        scriptureReference: 'Psalm 46:10',
      });
      await setDoc(doc(db, 'users/alice/prayers/p1'), {
        title: 'Private prayer',
      });
    });

    const aliceDb = testEnv.authenticatedContext('alice').firestore();
    const modDb = testEnv
      .authenticatedContext('mod-user', { role: 'moderator' })
      .firestore();
    const adminDb = testEnv
      .authenticatedContext('admin-user', { role: 'admin' })
      .firestore();

    // Regular users cannot read community reports; moderators & admins can read but never update directly
    await assertFails(getDoc(doc(aliceDb, 'community_reports/rep1')));
    await assertSucceeds(getDoc(doc(modDb, 'community_reports/rep1')));
    await assertFails(
      updateDoc(doc(modDb, 'community_reports/rep1'), { status: 'dismissed' }),
    );
    await assertFails(
      updateDoc(doc(adminDb, 'community_reports/rep1'), { status: 'resolved' }),
    );

    // Curated collections cannot be written directly from any client (even admin)
    await assertSucceeds(getDoc(doc(aliceDb, 'scripture_catalog/daily1')));
    await assertFails(
      setDoc(doc(adminDb, 'scripture_catalog/daily2'), { title: 'Bypassed audit' }),
    );

    // Admins & moderators are strictly blocked from private user prayers
    await assertFails(getDoc(doc(adminDb, 'users/alice/prayers/p1')));
    await assertFails(getDoc(doc(modDb, 'users/alice/prayers/p1')));
  });
});

describe('Firebase Storage Security Rules', () => {
  it('allows owner JSON/image upload to own path and denies other users and arbitrary paths', async () => {
    const aliceStorage = testEnv.authenticatedContext('alice').storage();
    const bobStorage = testEnv.authenticatedContext('bob').storage();

    const aliceFile = ref(aliceStorage, 'users/alice/uploads/export.json');
    await assertSucceeds(
      uploadString(aliceFile, '{"ok":true}', 'raw', {
        contentType: 'application/json',
      }),
    );
    await assertSucceeds(getBytes(aliceFile));

    // Bob cannot read or write Alice's upload
    const bobReadingAlice = ref(bobStorage, 'users/alice/uploads/export.json');
    await assertFails(getBytes(bobReadingAlice));
    await assertFails(
      uploadString(bobReadingAlice, '{"hack":true}', 'raw', {
        contentType: 'application/json',
      }),
    );

    // Arbitrary top-level path denied
    const publicRef = ref(aliceStorage, 'public/anything.txt');
    await assertFails(
      uploadString(publicRef, 'denied', 'raw', { contentType: 'text/plain' }),
    );
  });
});
