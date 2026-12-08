import { getApps, initializeApp } from 'firebase-admin/app';
import { onCall, HttpsError } from 'firebase-functions/v2/https';
import { buildHealthCheckPayload } from './health_check';
import { purgeUserCloudData } from './delete_account';

if (getApps().length === 0) {
  initializeApp();
}

/**
 * Authenticated callable health check used to verify Cloud Functions v2
 * connectivity, App Check verification state, and server timestamps.
 */
export const healthCheck = onCall(
  {
    region: 'us-central1',
    // App Check is monitored during early dev and enforced in production (Phase 8).
    enforceAppCheck: process.env.QAVAH_ENFORCE_APP_CHECK === 'true',
  },
  async (request) => {
    if (!request.auth) {
      throw new HttpsError(
        'unauthenticated',
        'Authentication is required to call healthCheck.',
      );
    }

    return buildHealthCheckPayload({
      uid: request.auth.uid,
      appCheckVerified: Boolean(request.app),
      environment: process.env.QAVAH_ENV ?? 'dev',
    });
  },
);

/**
 * Trusted server-side account data purge callable.
 *
 * Deletes the authenticated caller's Firestore documents under `users/{uid}`
 * (including private subcollections) and any user-owned Storage files before
 * the client deletes the Firebase Auth credential.
 */
export const deleteUserAccountData = onCall(
  {
    region: 'us-central1',
    enforceAppCheck: process.env.QAVAH_ENFORCE_APP_CHECK === 'true',
  },
  async (request) => {
    if (!request.auth) {
      throw new HttpsError(
        'unauthenticated',
        'Authentication is required to delete account data.',
      );
    }

    const result = await purgeUserCloudData(request.auth.uid);
    return result;
  },
);
