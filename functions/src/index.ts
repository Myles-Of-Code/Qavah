import { getApps, initializeApp } from 'firebase-admin/app';
import { onCall, HttpsError } from 'firebase-functions/v2/https';
import { buildHealthCheckPayload } from './health_check';
import { purgeUserCloudData } from './delete_account';
import {
  handleCreateCircle,
  handleCreateCircleInvite,
  handleJoinPublicCircle,
  handleLeaveCircle,
  handlePostPrayerRequest,
  handleRedeemCircleInvite,
  handleReportPrayerRequest,
  handleTogglePrayedForRequest,
} from './prayer_circle';
import { buildMoodReflectionPayload } from './mood_reflection';
import {
  assertAdminRole,
  handleAdminDeleteCuratedContent,
  handleAdminGetDashboardMetrics,
  handleAdminListAuditLogs,
  handleAdminListCuratedContent,
  handleAdminListReports,
  handleAdminListUsers,
  handleAdminResolveReport,
  handleAdminSetUserRole,
  handleAdminSetUserStatus,
  handleAdminUpsertCuratedContent,
} from './admin_api';

if (getApps().length === 0) {
  initializeApp();
}

const callableOptions = {
  region: 'us-central1',
  enforceAppCheck: process.env.QAVAH_ENFORCE_APP_CHECK === 'true',
};

function requireAuth(auth: { uid: string; token: Record<string, unknown> } | undefined): {
  uid: string;
  displayName: string;
} {
  if (!auth) {
    throw new HttpsError('unauthenticated', 'Authentication is required.');
  }
  const name = typeof auth.token.name === 'string' ? auth.token.name : '';
  return { uid: auth.uid, displayName: name };
}

export const healthCheck = onCall(callableOptions, async (request) => {
  const { uid } = requireAuth(request.auth);
  return buildHealthCheckPayload({
    uid,
    appCheckVerified: Boolean(request.app),
    environment: process.env.QAVAH_ENV ?? 'dev',
  });
});

export const deleteUserAccountData = onCall(callableOptions, async (request) => {
  const { uid } = requireAuth(request.auth);
  return purgeUserCloudData(uid);
});

// =============================================================================
// Phase 6 — Prayer Circle Callables (Server-Enforced Anonymity & Rate Limits)
// =============================================================================

export const createCircle = onCall(callableOptions, async (request) => {
  const { uid, displayName } = requireAuth(request.auth);
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleCreateCircle({
    uid,
    displayName,
    name: data.name,
    description: data.description,
    visibility: data.visibility,
  });
});

export const createCircleInvite = onCall(callableOptions, async (request) => {
  const { uid } = requireAuth(request.auth);
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleCreateCircleInvite({
    uid,
    circleId: data.circleId,
    expiresInHours: data.expiresInHours,
  });
});

export const redeemCircleInvite = onCall(callableOptions, async (request) => {
  const { uid, displayName } = requireAuth(request.auth);
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleRedeemCircleInvite({
    uid,
    displayName,
    inviteCode: data.inviteCode,
  });
});

export const joinPublicCircle = onCall(callableOptions, async (request) => {
  const { uid, displayName } = requireAuth(request.auth);
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleJoinPublicCircle({
    uid,
    displayName,
    circleId: data.circleId,
  });
});

export const leaveCircle = onCall(callableOptions, async (request) => {
  const { uid } = requireAuth(request.auth);
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleLeaveCircle({
    uid,
    circleId: data.circleId,
  });
});

export const postPrayerRequest = onCall(callableOptions, async (request) => {
  const { uid, displayName } = requireAuth(request.auth);
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handlePostPrayerRequest({
    uid,
    displayName,
    circleId: data.circleId,
    body: data.body,
    isAnonymous: data.isAnonymous,
  });
});

export const togglePrayedForRequest = onCall(callableOptions, async (request) => {
  const { uid } = requireAuth(request.auth);
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleTogglePrayedForRequest({
    uid,
    circleId: data.circleId,
    requestId: data.requestId,
  });
});

export const reportPrayerRequest = onCall(callableOptions, async (request) => {
  const { uid } = requireAuth(request.auth);
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleReportPrayerRequest({
    uid,
    circleId: data.circleId,
    requestId: data.requestId,
    reason: data.reason,
  });
});

// =============================================================================
// Phase 6 — Optional Opt-In Layer 2 Mood Reflection (Zero AI Bible Text)
// =============================================================================

export const generateMoodReflection = onCall(callableOptions, async (request) => {
  requireAuth(request.auth);
  const data = (request.data ?? {}) as Record<string, unknown>;
  const moodKey = typeof data.moodKey === 'string' ? data.moodKey : 'peaceful';
  const intensity =
    typeof data.intensity === 'number'
      ? Math.min(10, Math.max(1, Math.round(data.intensity)))
      : 5;
  const scriptureRef =
    typeof data.scriptureRef === 'string' ? data.scriptureRef : '';

  // Layer 2 external AI provider hook only activates when explicitly configured
  // via server-side secret `QAVAH_AI_ENABLED=true`. Always falls back to curated
  // Layer 1 pastoral reflection without ever generating Scripture text.
  const aiEnabled = process.env.QAVAH_AI_ENABLED === 'true';
  return buildMoodReflectionPayload({
    moodKey,
    intensity,
    scriptureRef,
    aiEnabled,
    aiCandidateText: null,
  });
});

// =============================================================================
// Phase 7 — Server-Verified RBAC Admin Panel Callables
// =============================================================================

export const adminGetDashboardMetrics = onCall(callableOptions, async (request) => {
  const caller = assertAdminRole(request.auth, 'moderator');
  return handleAdminGetDashboardMetrics(caller);
});

export const adminListUsers = onCall(callableOptions, async (request) => {
  assertAdminRole(request.auth, 'admin');
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleAdminListUsers({
    query: data.query,
    limit: data.limit,
  });
});

export const adminSetUserStatus = onCall(callableOptions, async (request) => {
  const caller = assertAdminRole(request.auth, 'admin');
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleAdminSetUserStatus({
    caller,
    targetUid: data.targetUid,
    suspended: data.suspended,
    reason: data.reason,
  });
});

export const adminSetUserRole = onCall(callableOptions, async (request) => {
  const caller = assertAdminRole(request.auth, 'admin');
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleAdminSetUserRole({
    caller,
    targetUid: data.targetUid,
    role: data.role,
    reason: data.reason,
  });
});

export const adminListReports = onCall(callableOptions, async (request) => {
  assertAdminRole(request.auth, 'moderator');
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleAdminListReports({
    status: data.status,
    limit: data.limit,
  });
});

export const adminResolveReport = onCall(callableOptions, async (request) => {
  const caller = assertAdminRole(request.auth, 'moderator');
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleAdminResolveReport({
    caller,
    reportId: data.reportId,
    action: data.action,
    reason: data.reason,
  });
});

export const adminListCuratedContent = onCall(callableOptions, async (request) => {
  assertAdminRole(request.auth, 'moderator');
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleAdminListCuratedContent({
    collection: data.collection,
  });
});

export const adminUpsertCuratedContent = onCall(callableOptions, async (request) => {
  const caller = assertAdminRole(request.auth, 'admin');
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleAdminUpsertCuratedContent({
    caller,
    data,
  });
});

export const adminDeleteCuratedContent = onCall(callableOptions, async (request) => {
  const caller = assertAdminRole(request.auth, 'admin');
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleAdminDeleteCuratedContent({
    caller,
    collection: data.collection,
    id: data.id,
    reason: data.reason,
  });
});

export const adminListAuditLogs = onCall(callableOptions, async (request) => {
  assertAdminRole(request.auth, 'admin');
  const data = (request.data ?? {}) as Record<string, unknown>;
  return handleAdminListAuditLogs({
    action: data.action,
    actorUid: data.actorUid,
    limit: data.limit,
  });
});
