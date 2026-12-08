import { getFirestore } from 'firebase-admin/firestore';
import { getStorage } from 'firebase-admin/storage';

export interface PurgeUserResult {
  uid: string;
  firestoreDeleted: boolean;
  storageCleaned: boolean;
  completedAtIso: string;
}

/**
 * Recursively deletes all Firestore documents under `users/{uid}` and cleans
 * any user-owned files under `users/{uid}/` in the default Storage bucket.
 */
export async function purgeUserCloudData(uid: string): Promise<PurgeUserResult> {
  if (!uid || uid.trim().length === 0) {
    throw new Error('A non-empty uid is required to purge user data.');
  }

  const db = getFirestore();
  const userRef = db.collection('users').doc(uid);
  await db.recursiveDelete(userRef);

  let storageCleaned = false;
  try {
    const bucket = getStorage().bucket();
    await bucket.deleteFiles({ prefix: `users/${uid}/` });
    storageCleaned = true;
  } catch {
    // Storage bucket may not be provisioned yet on Spark-tier dev projects.
    storageCleaned = false;
  }

  return {
    uid,
    firestoreDeleted: true,
    storageCleaned,
    completedAtIso: new Date().toISOString(),
  };
}
