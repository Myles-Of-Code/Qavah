import { getAuth } from 'firebase-admin/auth';
import { FieldValue, getFirestore, Timestamp } from 'firebase-admin/firestore';
import { HttpsError } from 'firebase-functions/v2/https';

export type AdminRole = 'admin' | 'moderator' | 'user';

export type CuratedCollectionId =
  | 'scripture_catalog'
  | 'mood_recommendations'
  | 'fasting_themes'
  | 'announcements';

export const ALLOWED_CURATED_COLLECTIONS: ReadonlySet<string> = new Set([
  'scripture_catalog',
  'mood_recommendations',
  'fasting_themes',
  'announcements',
]);

/**
 * Fields that are strictly forbidden in curated content payloads to guarantee
 * KJV 1769 Scripture text remains immutable and can never be overridden by admins.
 */
const FORBIDDEN_SCRIPTURE_TEXT_FIELDS = [
  'verseText',
  'scriptureText',
  'kjvText',
  'bibleText',
  'verses',
];

/**
 * Canonical Bible reference format, e.g. `Psalm 23:1-6`, `1 John 4:18`, `Song of Solomon 2:4`.
 */
const CANONICAL_REFERENCE_REGEX =
  /^(?:[1-3]\s)?[A-Z][a-zA-Z]+(?:\s(?:of\s)?[A-Z][a-zA-Z]+)*\s\d{1,3}:\d{1,3}(?:[-–]\d{1,3})?$/;

export interface AdminCaller {
  uid: string;
  role: AdminRole;
}

export interface SafeUserSummary {
  uid: string;
  displayName: string;
  email: string;
  role: AdminRole;
  accountStatus: 'active' | 'suspended';
  createdAt: string | null;
  lastSignInAt: string | null;
}

export interface SafeCommunityReport {
  reportId: string;
  circleId: string;
  requestId: string;
  reason: string;
  status: 'open' | 'resolved' | 'dismissed';
  reporterUid: string;
  requestExcerpt: string;
  requestHidden: boolean;
  isAnonymousRequest: boolean;
  createdAt: string | null;
  resolvedAt: string | null;
  resolvedByUid: string | null;
  resolutionAction: string | null;
  resolutionNote: string | null;
}

export interface ValidatedCuratedInput {
  id: string | null;
  collection: CuratedCollectionId;
  title: string;
  summary: string;
  published: boolean;
  scriptureReference: string | null;
  translation: 'KJV';
  tag: string | null;
  orderIndex: number;
  reason: string;
}

export interface AuditLogPayload {
  actorUid: string;
  actorRole: AdminRole;
  action: string;
  targetType: string;
  targetId: string;
  reason: string;
  metadata: Record<string, unknown>;
}

/**
 * Strictly parses server-verified custom claims (`request.auth.token.role`).
 */
export function parseRoleClaim(rawRole: unknown): AdminRole {
  if (typeof rawRole === 'string') {
    const normalized = rawRole.trim().toLowerCase();
    if (normalized === 'admin') return 'admin';
    if (normalized === 'moderator') return 'moderator';
  }
  return 'user';
}

/**
 * Server-side RBAC assertion. Never trusts client request payload fields.
 */
export function assertAdminRole(
  auth: { uid: string; token: Record<string, unknown> } | undefined,
  minimumRole: 'admin' | 'moderator',
): AdminCaller {
  if (!auth) {
    throw new HttpsError('unauthenticated', 'Authentication is required.');
  }
  const role = parseRoleClaim(auth.token?.role);
  if (minimumRole === 'admin' && role !== 'admin') {
    throw new HttpsError(
      'permission-denied',
      'Administrator privileges are required for this operation.',
    );
  }
  if (minimumRole === 'moderator' && role !== 'admin' && role !== 'moderator') {
    throw new HttpsError(
      'permission-denied',
      'Administrator or Moderator privileges are required for this operation.',
    );
  }
  return { uid: auth.uid, role };
}

export function validateAuditReason(raw: unknown): string {
  const trimmed = typeof raw === 'string' ? raw.trim() : '';
  if (trimmed.length < 5) {
    throw new HttpsError(
      'invalid-argument',
      'An audit reason of at least 5 characters is required.',
    );
  }
  if (trimmed.length > 300) {
    throw new HttpsError(
      'invalid-argument',
      'Audit reason must be 300 characters or fewer.',
    );
  }
  return trimmed;
}

/**
 * Projects ONLY safe account metadata for User Management.
 * Guarantees private spiritual data (journals, moods, prayers, fasting notes)
 * can never be returned by admin user queries.
 */
export function projectSafeUserMetadata(input: {
  uid: string;
  displayName?: unknown;
  email?: unknown;
  role?: unknown;
  disabled?: unknown;
  accountStatus?: unknown;
  createdAt?: unknown;
  lastSignInAt?: unknown;
}): SafeUserSummary {
  const suspended =
    input.disabled === true || input.accountStatus === 'suspended';
  return {
    uid: input.uid,
    displayName:
      typeof input.displayName === 'string' && input.displayName.trim().length > 0
        ? input.displayName.trim()
        : 'Unnamed Member',
    email: typeof input.email === 'string' ? input.email : '',
    role: parseRoleClaim(input.role),
    accountStatus: suspended ? 'suspended' : 'active',
    createdAt: toIsoStringOrNull(input.createdAt),
    lastSignInAt: toIsoStringOrNull(input.lastSignInAt),
  };
}

/**
 * Projects safe moderation report fields while strictly omitting any `authorUid`
 * so anonymous prayer request authors remain private from moderators.
 */
export function projectSafeCommunityReport(
  reportId: string,
  reportData: Record<string, unknown>,
  requestData?: Record<string, unknown> | null,
): SafeCommunityReport {
  const rawStatus = reportData.status;
  const status: 'open' | 'resolved' | 'dismissed' =
    rawStatus === 'resolved' || rawStatus === 'dismissed' ? rawStatus : 'open';

  const body =
    typeof requestData?.body === 'string'
      ? requestData.body
      : typeof reportData.requestExcerpt === 'string'
        ? reportData.requestExcerpt
        : '';

  return {
    reportId,
    circleId: typeof reportData.circleId === 'string' ? reportData.circleId : '',
    requestId: typeof reportData.requestId === 'string' ? reportData.requestId : '',
    reason: typeof reportData.reason === 'string' ? reportData.reason : '',
    status,
    reporterUid: typeof reportData.reporterUid === 'string' ? reportData.reporterUid : '',
    requestExcerpt: body.slice(0, 280),
    requestHidden: requestData?.hidden === true || reportData.requestHidden === true,
    isAnonymousRequest: requestData?.isAnonymous !== false,
    createdAt: toIsoStringOrNull(reportData.createdAt),
    resolvedAt: toIsoStringOrNull(reportData.resolvedAt),
    resolvedByUid:
      typeof reportData.resolvedByUid === 'string' ? reportData.resolvedByUid : null,
    resolutionAction:
      typeof reportData.resolutionAction === 'string'
        ? reportData.resolutionAction
        : null,
    resolutionNote:
      typeof reportData.resolutionNote === 'string' ? reportData.resolutionNote : null,
  };
}

/**
 * Validates curated content payloads and enforces the KJV 1769 immutability invariant.
 */
export function validateCuratedContentInput(
  raw: Record<string, unknown>,
): ValidatedCuratedInput {
  for (const forbidden of FORBIDDEN_SCRIPTURE_TEXT_FIELDS) {
    if (forbidden in raw && raw[forbidden] !== undefined) {
      throw new HttpsError(
        'invalid-argument',
        `Field "${forbidden}" is forbidden: KJV 1769 Scripture text is immutable and cannot be edited.`,
      );
    }
  }

  const collectionRaw = typeof raw.collection === 'string' ? raw.collection.trim() : '';
  if (!ALLOWED_CURATED_COLLECTIONS.has(collectionRaw)) {
    throw new HttpsError('invalid-argument', 'Unsupported curated content collection.');
  }
  const collection = collectionRaw as CuratedCollectionId;

  const title = typeof raw.title === 'string' ? raw.title.trim() : '';
  if (title.length < 2 || title.length > 120) {
    throw new HttpsError('invalid-argument', 'Title must be between 2 and 120 characters.');
  }

  const summary = typeof raw.summary === 'string' ? raw.summary.trim() : '';
  if (summary.length < 8 || summary.length > 500) {
    throw new HttpsError(
      'invalid-argument',
      'Editorial summary must be between 8 and 500 characters.',
    );
  }

  const scriptureReferenceRaw =
    typeof raw.scriptureReference === 'string' ? raw.scriptureReference.trim() : '';

  if (collection !== 'announcements') {
    if (!scriptureReferenceRaw || !CANONICAL_REFERENCE_REGEX.test(scriptureReferenceRaw)) {
      throw new HttpsError(
        'invalid-argument',
        'A canonical KJV reference is required (e.g. Psalm 23:1-6 or 1 John 4:18).',
      );
    }
  } else if (
    scriptureReferenceRaw.length > 0 &&
    !CANONICAL_REFERENCE_REGEX.test(scriptureReferenceRaw)
  ) {
    throw new HttpsError(
      'invalid-argument',
      'Optional Scripture reference must use canonical Book Chapter:Verse format.',
    );
  }

  const reason = validateAuditReason(raw.reason);
  const id =
    typeof raw.id === 'string' && raw.id.trim().length > 0 ? raw.id.trim() : null;
  if (id !== null && !/^[a-zA-Z0-9_-]{2,80}$/.test(id)) {
    throw new HttpsError(
      'invalid-argument',
      'Document ID must be 2–80 alphanumeric, dash, or underscore characters.',
    );
  }

  const tag =
    typeof raw.tag === 'string' && raw.tag.trim().length > 0
      ? raw.tag.trim().slice(0, 48)
      : null;

  const orderIndex =
    typeof raw.orderIndex === 'number' && Number.isFinite(raw.orderIndex)
      ? Math.max(0, Math.min(9999, Math.round(raw.orderIndex)))
      : 0;

  return {
    id,
    collection,
    title,
    summary,
    published: raw.published !== false,
    scriptureReference: scriptureReferenceRaw.length > 0 ? scriptureReferenceRaw : null,
    translation: 'KJV',
    tag,
    orderIndex,
    reason,
  };
}

export function buildAuditLogEntry(input: AuditLogPayload): AuditLogPayload & {
  timestamp: FieldValue;
} {
  return {
    actorUid: input.actorUid,
    actorRole: input.actorRole,
    action: input.action,
    targetType: input.targetType,
    targetId: input.targetId,
    reason: validateAuditReason(input.reason),
    metadata: input.metadata,
    timestamp: FieldValue.serverTimestamp(),
  };
}

export function toIsoStringOrNull(value: unknown): string | null {
  if (!value) return null;
  if (typeof value === 'string') {
    const parsed = Date.parse(value);
    return Number.isNaN(parsed) ? null : new Date(parsed).toISOString();
  }
  if (value instanceof Date) {
    return value.toISOString();
  }
  if (value instanceof Timestamp) {
    return value.toDate().toISOString();
  }
  if (typeof (value as { toDate?: () => Date }).toDate === 'function') {
    return (value as { toDate: () => Date }).toDate().toISOString();
  }
  return null;
}

// =============================================================================
// Firestore + Firebase Auth Admin Handlers
// =============================================================================

async function writeAuditLog(payload: AuditLogPayload): Promise<string> {
  const db = getFirestore();
  const ref = await db.collection('audit_logs').add(buildAuditLogEntry(payload));
  return ref.id;
}

export async function handleAdminGetDashboardMetrics(caller: AdminCaller) {
  const db = getFirestore();
  const [
    usersAgg,
    circlesAgg,
    openReportsAgg,
    scriptureAgg,
    moodAgg,
    fastingAgg,
    announcementsAgg,
    auditAgg,
  ] = await Promise.all([
    db.collection('users').count().get(),
    db.collection('circles').count().get(),
    db.collection('community_reports').where('status', '==', 'open').count().get(),
    db.collection('scripture_catalog').count().get(),
    db.collection('mood_recommendations').count().get(),
    db.collection('fasting_themes').count().get(),
    db.collection('announcements').count().get(),
    db.collection('audit_logs').count().get(),
  ]);

  return {
    usersCount: usersAgg.data().count,
    activeCirclesCount: circlesAgg.data().count,
    openReportsCount: openReportsAgg.data().count,
    curatedItemsCount:
      scriptureAgg.data().count +
      moodAgg.data().count +
      fastingAgg.data().count +
      announcementsAgg.data().count,
    recentAuditCount: auditAgg.data().count,
    environment: process.env.QAVAH_ENV ?? 'dev',
    requestedByRole: caller.role,
    generatedAt: new Date().toISOString(),
  };
}

export async function handleAdminListUsers(params: {
  query?: unknown;
  limit?: unknown;
}) {
  const auth = getAuth();
  const db = getFirestore();
  const query = typeof params.query === 'string' ? params.query.trim().toLowerCase() : '';
  const maxResults =
    typeof params.limit === 'number'
      ? Math.max(1, Math.min(100, Math.round(params.limit)))
      : 50;

  const listResult = await auth.listUsers(maxResults);
  const users = await Promise.all(
    listResult.users.map(async (record) => {
      const profileSnap = await db.collection('users').doc(record.uid).get();
      const profile = profileSnap.exists ? (profileSnap.data() ?? {}) : {};
      return projectSafeUserMetadata({
        uid: record.uid,
        displayName: record.displayName ?? profile.displayName,
        email: record.email ?? profile.email,
        role: record.customClaims?.role,
        disabled: record.disabled,
        accountStatus: profile.accountStatus,
        createdAt: record.metadata.creationTime ?? profile.createdAt,
        lastSignInAt: record.metadata.lastSignInTime,
      });
    }),
  );

  const filtered =
    query.length === 0
      ? users
      : users.filter(
          (u) =>
            u.uid.toLowerCase().includes(query) ||
            u.displayName.toLowerCase().includes(query) ||
            u.email.toLowerCase().includes(query) ||
            u.role.includes(query),
        );

  return { users: filtered };
}

export async function handleAdminSetUserStatus(params: {
  caller: AdminCaller;
  targetUid: unknown;
  suspended: unknown;
  reason: unknown;
}) {
  const targetUid = typeof params.targetUid === 'string' ? params.targetUid.trim() : '';
  if (!targetUid) {
    throw new HttpsError('invalid-argument', 'targetUid is required.');
  }
  if (typeof params.suspended !== 'boolean') {
    throw new HttpsError('invalid-argument', 'suspended boolean is required.');
  }
  if (targetUid === params.caller.uid && params.suspended) {
    throw new HttpsError(
      'failed-precondition',
      'Administrators cannot suspend their own account.',
    );
  }
  const reason = validateAuditReason(params.reason);

  const auth = getAuth();
  const db = getFirestore();
  await auth.updateUser(targetUid, { disabled: params.suspended });
  if (params.suspended) {
    await auth.revokeRefreshTokens(targetUid);
  }

  const accountStatus = params.suspended ? 'suspended' : 'active';
  await db.collection('users').doc(targetUid).set(
    {
      accountStatus,
      suspendedAt: params.suspended ? FieldValue.serverTimestamp() : null,
      updatedAt: FieldValue.serverTimestamp(),
    },
    { merge: true },
  );

  const auditLogId = await writeAuditLog({
    actorUid: params.caller.uid,
    actorRole: params.caller.role,
    action: params.suspended ? 'user.suspend' : 'user.unsuspend',
    targetType: 'user',
    targetId: targetUid,
    reason,
    metadata: { accountStatus },
  });

  return { uid: targetUid, accountStatus, auditLogId };
}

export async function handleAdminSetUserRole(params: {
  caller: AdminCaller;
  targetUid: unknown;
  role: unknown;
  reason: unknown;
}) {
  const targetUid = typeof params.targetUid === 'string' ? params.targetUid.trim() : '';
  if (!targetUid) {
    throw new HttpsError('invalid-argument', 'targetUid is required.');
  }
  const nextRole = parseRoleClaim(params.role);
  if (
    params.role !== 'admin' &&
    params.role !== 'moderator' &&
    params.role !== 'user'
  ) {
    throw new HttpsError(
      'invalid-argument',
      'role must be one of "admin", "moderator", or "user".',
    );
  }
  if (targetUid === params.caller.uid && nextRole !== 'admin') {
    throw new HttpsError(
      'failed-precondition',
      'Administrators cannot revoke their own admin claim.',
    );
  }
  const reason = validateAuditReason(params.reason);

  const auth = getAuth();
  const existing = await auth.getUser(targetUid);
  const existingClaims = { ...(existing.customClaims ?? {}) };
  if (nextRole === 'user') {
    delete existingClaims.role;
  } else {
    existingClaims.role = nextRole;
  }
  await auth.setCustomUserClaims(targetUid, existingClaims);
  await auth.revokeRefreshTokens(targetUid);

  const auditLogId = await writeAuditLog({
    actorUid: params.caller.uid,
    actorRole: params.caller.role,
    action: 'user.set_role',
    targetType: 'user',
    targetId: targetUid,
    reason,
    metadata: { nextRole },
  });

  return { uid: targetUid, role: nextRole, auditLogId };
}

export async function handleAdminListReports(params: {
  status?: unknown;
  limit?: unknown;
}) {
  const db = getFirestore();
  const statusFilter =
    params.status === 'open' ||
    params.status === 'resolved' ||
    params.status === 'dismissed'
      ? params.status
      : null;
  const maxResults =
    typeof params.limit === 'number'
      ? Math.max(1, Math.min(100, Math.round(params.limit)))
      : 50;

  const baseQuery = statusFilter
    ? db
        .collection('community_reports')
        .where('status', '==', statusFilter)
        .orderBy('createdAt', 'desc')
        .limit(maxResults)
    : db.collection('community_reports').orderBy('createdAt', 'desc').limit(maxResults);

  const snap = await baseQuery.get();
  const reports = await Promise.all(
    snap.docs.map(async (doc) => {
      const data = doc.data();
      let requestData: Record<string, unknown> | null = null;
      if (typeof data.circleId === 'string' && typeof data.requestId === 'string') {
        const reqSnap = await db
          .collection('circles')
          .doc(data.circleId)
          .collection('requests')
          .doc(data.requestId)
          .get();
        if (reqSnap.exists) {
          requestData = reqSnap.data() ?? null;
        }
      }
      return projectSafeCommunityReport(doc.id, data, requestData);
    }),
  );

  return { reports };
}

export async function handleAdminResolveReport(params: {
  caller: AdminCaller;
  reportId: unknown;
  action: unknown;
  reason: unknown;
}) {
  const reportId = typeof params.reportId === 'string' ? params.reportId.trim() : '';
  if (!reportId) {
    throw new HttpsError('invalid-argument', 'reportId is required.');
  }
  if (params.action !== 'dismiss' && params.action !== 'hide_request') {
    throw new HttpsError(
      'invalid-argument',
      'action must be "dismiss" or "hide_request".',
    );
  }
  const reason = validateAuditReason(params.reason);

  const db = getFirestore();
  const reportRef = db.collection('community_reports').doc(reportId);
  const reportSnap = await reportRef.get();
  if (!reportSnap.exists) {
    throw new HttpsError('not-found', 'Community report not found.');
  }

  const reportData = reportSnap.data() ?? {};
  const nextStatus = params.action === 'dismiss' ? 'dismissed' : 'resolved';

  const batch = db.batch();
  batch.update(reportRef, {
    status: nextStatus,
    resolvedAt: FieldValue.serverTimestamp(),
    resolvedByUid: params.caller.uid,
    resolutionAction: params.action,
    resolutionNote: reason,
  });

  if (
    params.action === 'hide_request' &&
    typeof reportData.circleId === 'string' &&
    typeof reportData.requestId === 'string'
  ) {
    const reqRef = db
      .collection('circles')
      .doc(reportData.circleId)
      .collection('requests')
      .doc(reportData.requestId);
    batch.set(
      reqRef,
      {
        hidden: true,
        moderatedAt: FieldValue.serverTimestamp(),
        moderationReason: reason,
      },
      { merge: true },
    );
  }

  const auditRef = db.collection('audit_logs').doc();
  batch.set(
    auditRef,
    buildAuditLogEntry({
      actorUid: params.caller.uid,
      actorRole: params.caller.role,
      action:
        params.action === 'hide_request'
          ? 'moderation.hide_request'
          : 'moderation.dismiss_report',
      targetType: 'community_report',
      targetId: reportId,
      reason,
      metadata: {
        circleId: reportData.circleId ?? null,
        requestId: reportData.requestId ?? null,
        status: nextStatus,
      },
    }),
  );

  await batch.commit();

  return {
    reportId,
    status: nextStatus,
    action: params.action,
    auditLogId: auditRef.id,
  };
}

export async function handleAdminListCuratedContent(params: {
  collection: unknown;
}) {
  const collection =
    typeof params.collection === 'string' ? params.collection.trim() : '';
  if (!ALLOWED_CURATED_COLLECTIONS.has(collection)) {
    throw new HttpsError('invalid-argument', 'Unsupported curated collection.');
  }

  const db = getFirestore();
  const snap = await db.collection(collection).orderBy('orderIndex', 'asc').limit(100).get();
  const items = snap.docs.map((doc) => {
    const data = doc.data();
    return {
      id: doc.id,
      collection,
      title: typeof data.title === 'string' ? data.title : '',
      summary: typeof data.summary === 'string' ? data.summary : '',
      published: data.published !== false,
      scriptureReference:
        typeof data.scriptureReference === 'string' ? data.scriptureReference : null,
      translation: 'KJV',
      tag: typeof data.tag === 'string' ? data.tag : null,
      orderIndex: typeof data.orderIndex === 'number' ? data.orderIndex : 0,
      updatedAt: toIsoStringOrNull(data.updatedAt),
      updatedByUid: typeof data.updatedByUid === 'string' ? data.updatedByUid : null,
    };
  });

  return { items };
}

export async function handleAdminUpsertCuratedContent(params: {
  caller: AdminCaller;
  data: Record<string, unknown>;
}) {
  const validated = validateCuratedContentInput(params.data);
  const db = getFirestore();
  const colRef = db.collection(validated.collection);
  const docRef = validated.id ? colRef.doc(validated.id) : colRef.doc();

  const batch = db.batch();
  batch.set(
    docRef,
    {
      title: validated.title,
      summary: validated.summary,
      published: validated.published,
      scriptureReference: validated.scriptureReference,
      translation: 'KJV',
      tag: validated.tag,
      orderIndex: validated.orderIndex,
      updatedAt: FieldValue.serverTimestamp(),
      updatedByUid: params.caller.uid,
    },
    { merge: true },
  );

  const auditRef = db.collection('audit_logs').doc();
  batch.set(
    auditRef,
    buildAuditLogEntry({
      actorUid: params.caller.uid,
      actorRole: params.caller.role,
      action: 'curated.upsert',
      targetType: validated.collection,
      targetId: docRef.id,
      reason: validated.reason,
      metadata: {
        title: validated.title,
        scriptureReference: validated.scriptureReference,
        published: validated.published,
      },
    }),
  );

  await batch.commit();

  return {
    id: docRef.id,
    collection: validated.collection,
    auditLogId: auditRef.id,
  };
}

export async function handleAdminDeleteCuratedContent(params: {
  caller: AdminCaller;
  collection: unknown;
  id: unknown;
  reason: unknown;
}) {
  const collection =
    typeof params.collection === 'string' ? params.collection.trim() : '';
  if (!ALLOWED_CURATED_COLLECTIONS.has(collection)) {
    throw new HttpsError('invalid-argument', 'Unsupported curated collection.');
  }
  const id = typeof params.id === 'string' ? params.id.trim() : '';
  if (!id) {
    throw new HttpsError('invalid-argument', 'Document id is required.');
  }
  const reason = validateAuditReason(params.reason);

  const db = getFirestore();
  const docRef = db.collection(collection).doc(id);
  const batch = db.batch();
  batch.delete(docRef);

  const auditRef = db.collection('audit_logs').doc();
  batch.set(
    auditRef,
    buildAuditLogEntry({
      actorUid: params.caller.uid,
      actorRole: params.caller.role,
      action: 'curated.delete',
      targetType: collection,
      targetId: id,
      reason,
      metadata: { collection },
    }),
  );

  await batch.commit();
  return { deleted: true, id, collection, auditLogId: auditRef.id };
}

export async function handleAdminListAuditLogs(params: {
  action?: unknown;
  actorUid?: unknown;
  limit?: unknown;
}) {
  const db = getFirestore();
  const maxResults =
    typeof params.limit === 'number'
      ? Math.max(1, Math.min(200, Math.round(params.limit)))
      : 50;

  let query: FirebaseFirestore.Query = db.collection('audit_logs');
  if (typeof params.action === 'string' && params.action.trim().length > 0) {
    query = query.where('action', '==', params.action.trim());
  } else if (typeof params.actorUid === 'string' && params.actorUid.trim().length > 0) {
    query = query.where('actorUid', '==', params.actorUid.trim());
  }

  const snap = await query.orderBy('timestamp', 'desc').limit(maxResults).get();
  const logs = snap.docs.map((doc) => {
    const data = doc.data();
    return {
      logId: doc.id,
      actorUid: typeof data.actorUid === 'string' ? data.actorUid : '',
      actorRole: parseRoleClaim(data.actorRole),
      action: typeof data.action === 'string' ? data.action : '',
      targetType: typeof data.targetType === 'string' ? data.targetType : '',
      targetId: typeof data.targetId === 'string' ? data.targetId : '',
      reason: typeof data.reason === 'string' ? data.reason : '',
      timestamp: toIsoStringOrNull(data.timestamp) ?? new Date().toISOString(),
      metadata:
        data.metadata && typeof data.metadata === 'object'
          ? (data.metadata as Record<string, unknown>)
          : {},
    };
  });

  return { logs };
}
