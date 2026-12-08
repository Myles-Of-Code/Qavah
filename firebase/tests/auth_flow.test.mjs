import assert from 'node:assert/strict';
import { after, before, describe, it } from 'node:test';
import { deleteApp, initializeApp } from 'firebase/app';
import {
  connectAuthEmulator,
  createUserWithEmailAndPassword,
  getAuth,
  signInWithEmailAndPassword,
  signOut,
  updateProfile,
} from 'firebase/auth';
import {
  connectFirestoreEmulator,
  doc,
  getDoc,
  getFirestore,
  serverTimestamp,
  setDoc,
} from 'firebase/firestore';

const projectId = 'demo-qavah-rules-test';
let app;
let auth;
let db;

before(() => {
  app = initializeApp(
    {
      apiKey: 'demo-api-key',
      authDomain: `${projectId}.firebaseapp.com`,
      projectId,
    },
    'auth-flow-e2e',
  );
  auth = getAuth(app);
  db = getFirestore(app);
  connectAuthEmulator(auth, 'http://127.0.0.1:9099', { disableWarnings: true });
  connectFirestoreEmulator(db, '127.0.0.1', 8080);
});

after(async () => {
  await deleteApp(app);
});

describe('Firebase Auth + Firestore End-to-End Flow', () => {
  it('registers a user, creates an empty users/{uid} profile, signs out, and signs back in', async () => {
    const email = `phase2-${Date.now()}@qavah.app`;
    const password = 'StrongPassword123!';

    // 1. Register
    const created = await createUserWithEmailAndPassword(auth, email, password);
    assert.ok(created.user.uid.length > 0);
    await updateProfile(created.user, { displayName: 'Daniel Moyo' });

    // 2. Write minimal users/{uid} profile under live firestore.rules (no seed/mock data)
    const userDocRef = doc(db, 'users', created.user.uid);
    await setDoc(userDocRef, {
      displayName: 'Daniel Moyo',
      email,
      schemaVersion: 1,
      createdAt: serverTimestamp(),
      updatedAt: serverTimestamp(),
    });

    const snap = await getDoc(userDocRef);
    assert.equal(snap.exists(), true);
    assert.equal(snap.data().displayName, 'Daniel Moyo');
    assert.equal(snap.data().schemaVersion, 1);

    // 3. Sign out
    await signOut(auth);
    assert.equal(auth.currentUser, null);

    // 4. Sign back in with same credentials and re-read own profile
    const signedIn = await signInWithEmailAndPassword(auth, email, password);
    assert.equal(signedIn.user.uid, created.user.uid);

    const snapAfterLogin = await getDoc(userDocRef);
    assert.equal(snapAfterLogin.exists(), true);
    assert.equal(snapAfterLogin.data().email, email);
  });
});
