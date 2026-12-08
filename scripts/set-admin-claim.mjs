/**
 * Trusted out-of-band CLI utility to assign Firebase Auth Custom Claims
 * (`role: 'admin' | 'moderator' | null`) without ever trusting client writes.
 *
 * Prerequisites:
 *   1. Download a Firebase Admin service account JSON locally (NEVER commit it).
 *   2. Set GOOGLE_APPLICATION_CREDENTIALS="C:\path\to\service-account.json"
 *   3. Run:
 *        node scripts/set-admin-claim.mjs <uid> <admin|moderator|revoke>
 */

import { initializeApp, applicationDefault } from 'firebase-admin/app';
import { getAuth } from 'firebase-admin/auth';
import { getFirestore, FieldValue } from 'firebase-admin/firestore';

const [, , targetUid, requestedRole] = process.argv;
const allowedRoles = new Set(['admin', 'moderator', 'revoke']);

if (!targetUid || !requestedRole || !allowedRoles.has(requestedRole)) {
  console.error(
    'Usage: node scripts/set-admin-claim.mjs <uid> <admin|moderator|revoke>',
  );
  process.exit(1);
}

if (!process.env.GOOGLE_APPLICATION_CREDENTIALS) {
  console.error(
    'Error: GOOGLE_APPLICATION_CREDENTIALS must point to a local service account JSON file.',
  );
  process.exit(1);
}

initializeApp({ credential: applicationDefault() });

const claims = requestedRole === 'revoke' ? { role: null } : { role: requestedRole };
await getAuth().setCustomUserClaims(targetUid, claims);

await getFirestore().collection('audit_logs').add({
  action: requestedRole === 'revoke' ? 'role_revoked' : 'role_assigned',
  targetUid,
  role: requestedRole,
  actor: 'cli_bootstrap',
  createdAt: FieldValue.serverTimestamp(),
});

console.log(`Successfully updated custom claims for ${targetUid}: ${JSON.stringify(claims)}`);
