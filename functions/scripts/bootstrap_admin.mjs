#!/usr/bin/env node
/**
 * Bootstrap an initial Qavah Administrator or Moderator custom claim via Firebase Admin SDK.
 *
 * Usage:
 *   # Against local Firebase Auth Emulator:
 *   FIREBASE_AUTH_EMULATOR_HOST=127.0.0.1:9099 GCLOUD_PROJECT=qavah-dev-coretech \
 *     node scripts/bootstrap_admin.mjs --email admin@example.com --role admin
 *
 *   # Against live dev/prod project (requires GOOGLE_APPLICATION_CREDENTIALS):
 *   GOOGLE_APPLICATION_CREDENTIALS=/path/to/service-account.json \
 *     node scripts/bootstrap_admin.mjs --uid <firebase-uid> --role admin
 */

import { initializeApp, getApps } from 'firebase-admin/app';
import { getAuth } from 'firebase-admin/auth';

function parseArgs(argv) {
  const args = {};
  for (let i = 0; i < argv.length; i += 1) {
    const token = argv[i];
    if (token === '--uid' && argv[i + 1]) args.uid = argv[++i];
    else if (token === '--email' && argv[i + 1]) args.email = argv[++i];
    else if (token === '--role' && argv[i + 1]) args.role = argv[++i];
  }
  return args;
}

const { uid, email, role } = parseArgs(process.argv.slice(2));
const allowedRoles = new Set(['admin', 'moderator', 'user']);

if ((!uid && !email) || !allowedRoles.has(role)) {
  console.error(
    'Usage: node scripts/bootstrap_admin.mjs (--uid <uid> | --email <email>) --role <admin|moderator|user>',
  );
  process.exit(1);
}

if (getApps().length === 0) {
  initializeApp({
    projectId: process.env.GCLOUD_PROJECT || 'qavah-dev-coretech',
  });
}

const auth = getAuth();
const userRecord = uid ? await auth.getUser(uid) : await auth.getUserByEmail(email);
const claims = { ...(userRecord.customClaims ?? {}) };

if (role === 'user') {
  delete claims.role;
} else {
  claims.role = role;
}

await auth.setCustomUserClaims(userRecord.uid, claims);
await auth.revokeRefreshTokens(userRecord.uid);

console.log(
  `Updated custom claims for ${userRecord.uid} (${userRecord.email ?? 'no-email'}) -> role=${role}`,
);
console.log('Ask the user to sign out and sign back in to receive the refreshed ID token.');
