import { createHash, randomBytes } from 'node:crypto';
import { FieldValue, getFirestore } from 'firebase-admin/firestore';
import { HttpsError } from 'firebase-functions/v2/https';

export interface BuiltRequestDocument {
  publicDoc: {
    body: string;
    isAnonymous: boolean;
    authorDisplayName: string;
    authorUid?: string;
    prayedCount: number;
    reportCount: number;
    hidden: boolean;
    createdDateIso: string;
  };
  authorMappingDoc: {
    authorUid: string;
    isAnonymous: boolean;
  };
}

export function normalizeInviteCode(raw: string): string {
  return raw.trim().toUpperCase().replace(/[^A-Z0-9]/g, '');
}

export function hashInviteCode(raw: string): string {
  return createHash('sha256').update(normalizeInviteCode(raw)).digest('hex');
}

export function generateInviteCode(): string {
  const alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  const bytes = randomBytes(8);
  let out = '';
  for (let i = 0; i < 8; i++) {
    out += alphabet[bytes[i] % alphabet.length];
  }
  return `QAV-${out.slice(0, 4)}-${out.slice(4, 8)}`;
}

export function validatePrayerRequestBody(raw: unknown): string {
  if (typeof raw !== 'string') {
    throw new HttpsError('invalid-argument', 'Prayer request text is required.');
  }
  const trimmed = raw.trim();
  if (trimmed.length < 3) {
    throw new HttpsError(
      'invalid-argument',
      'Prayer request must be at least 3 characters.',
    );
  }
  if (trimmed.length > 600) {
    throw new HttpsError(
      'invalid-argument',
      'Prayer request must be 600 characters or fewer.',
    );
  }
  return trimmed;
}

export function isWithinRateLimit(params: {
  recentTimestampsMs: number[];
  nowMs: number;
  windowMs?: number;
  maxAllowed?: number;
}): boolean {
  const windowMs = params.windowMs ?? 3_600_000;
  const maxAllowed = params.maxAllowed ?? 10;
  const cutoff = params.nowMs - windowMs;
  const count = params.recentTimestampsMs.filter((ts) => ts >= cutoff).length;
  return count < maxAllowed;
}

/**
 * Builds the client-readable request document and server-only author mapping.
 *
 * Security invariant: When `isAnonymous === true`, the public document MUST NOT
 * contain `authorUid`, email, or real display name. Only server-only
 * `circles/{circleId}/request_authors/{reqId}` stores the author UID for abuse
 * moderation.
 */
export function buildPublicRequestDocument(params: {
  body: string;
  isAnonymous: boolean;
  authorUid: string;
  authorDisplayName: string;
  todayIso: string;
}): BuiltRequestDocument {
  const safeName = params.authorDisplayName.trim() || 'Believer';
  const publicDoc: BuiltRequestDocument['publicDoc'] = {
    body: params.body,
    isAnonymous: params.isAnonymous,
    authorDisplayName: params.isAnonymous ? 'Anonymous' : safeName,
    prayedCount: 0,
    reportCount: 0,
    hidden: false,
    createdDateIso: params.todayIso,
  };
  if (!params.isAnonymous) {
    publicDoc.authorUid = params.authorUid;
  }

  return {
    publicDoc,
    authorMappingDoc: {
      authorUid: params.authorUid,
      isAnonymous: params.isAnonymous,
    },
  };
}

export function computeNextCircleStreak(params: {
  previousLastActiveDateIso: string | null;
  previousStreakDays: number;
  todayIso: string;
}): { streakDays: number; lastActiveDateIso: string } {
  const { previousLastActiveDateIso, previousStreakDays, todayIso } = params;
  if (!previousLastActiveDateIso) {
    return { streakDays: 1, lastActiveDateIso: todayIso };
  }
  if (previousLastActiveDateIso === todayIso) {
    return {
      streakDays: Math.max(1, previousStreakDays),
      lastActiveDateIso: todayIso,
    };
  }

  const prev = new Date(`${previousLastActiveDateIso}T00:00:00Z`).getTime();
  const curr = new Date(`${todayIso}T00:00:00Z`).getTime();
  const dayDiff = Math.round((curr - prev) / 86_400_000);
  if (dayDiff === 1) {
    return {
      streakDays: Math.max(1, previousStreakDays) + 1,
      lastActiveDateIso: todayIso,
    };
  }
  return { streakDays: 1, lastActiveDateIso: todayIso };
}

function todayUtcIso(): string {
  return new Date().toISOString().slice(0, 10);
}

export async function handleCreateCircle(params: {
  uid: string;
  displayName: string;
  name: unknown;
  description: unknown;
  visibility: unknown;
}): Promise<{ circleId: string; visibility: 'private' | 'public' }> {
  const name = typeof params.name === 'string' ? params.name.trim() : '';
  if (name.length < 2 || name.length > 60) {
    throw new HttpsError(
      'invalid-argument',
      'Circle name must be between 2 and 60 characters.',
    );
  }
  const description =
    typeof params.description === 'string'
      ? params.description.trim().slice(0, 240)
      : '';
  const visibility = params.visibility === 'public' ? 'public' : 'private';

  const db = getFirestore();
  const circleRef = db.collection('circles').doc();
  const batch = db.batch();

  batch.set(circleRef, {
    name,
    description,
    visibility,
    ownerUid: params.uid,
    memberCount: 1,
    streakDays: 0,
    lastActiveDateIso: null,
    prayingTodayCount: 0,
    createdAt: FieldValue.serverTimestamp(),
    updatedAt: FieldValue.serverTimestamp(),
  });

  batch.set(circleRef.collection('members').doc(params.uid), {
    uid: params.uid,
    displayName: params.displayName.trim() || 'Member',
    role: 'owner',
    joinedAt: FieldValue.serverTimestamp(),
  });

  await batch.commit();
  return { circleId: circleRef.id, visibility };
}

export async function handleCreateCircleInvite(params: {
  uid: string;
  circleId: unknown;
  expiresInHours?: unknown;
}): Promise<{ inviteCode: string; expiresAtIso: string }> {
  const circleId =
    typeof params.circleId === 'string' ? params.circleId.trim() : '';
  if (!circleId) {
    throw new HttpsError('invalid-argument', 'circleId is required.');
  }

  const db = getFirestore();
  const memberSnap = await db
    .collection('circles')
    .doc(circleId)
    .collection('members')
    .doc(params.uid)
    .get();
  if (!memberSnap.exists) {
    throw new HttpsError(
      'permission-denied',
      'Only circle members can create invite codes.',
    );
  }

  const hours =
    typeof params.expiresInHours === 'number'
      ? Math.min(168, Math.max(1, params.expiresInHours))
      : 72;
  const inviteCode = generateInviteCode();
  const tokenHash = hashInviteCode(inviteCode);
  const expiresAtMs = Date.now() + hours * 3_600_000;

  await db.collection('circle_invitations').doc(tokenHash).set({
    circleId,
    createdByUid: params.uid,
    expiresAtMs,
    maxUses: 25,
    usesCount: 0,
    revoked: false,
    createdAt: FieldValue.serverTimestamp(),
  });

  return {
    inviteCode,
    expiresAtIso: new Date(expiresAtMs).toISOString(),
  };
}

export async function handleRedeemCircleInvite(params: {
  uid: string;
  displayName: string;
  inviteCode: unknown;
}): Promise<{ circleId: string }> {
  const rawCode =
    typeof params.inviteCode === 'string' ? params.inviteCode : '';
  if (normalizeInviteCode(rawCode).length < 6) {
    throw new HttpsError('invalid-argument', 'Enter a valid invite code.');
  }

  const db = getFirestore();
  const tokenHash = hashInviteCode(rawCode);
  const inviteRef = db.collection('circle_invitations').doc(tokenHash);

  const circleId = await db.runTransaction(async (tx) => {
    const inviteSnap = await tx.get(inviteRef);
    if (!inviteSnap.exists) {
      throw new HttpsError('not-found', 'Invite code not recognized.');
    }
    const data = inviteSnap.data()!;
    if (data.revoked === true) {
      throw new HttpsError('failed-precondition', 'Invite code was revoked.');
    }
    if (typeof data.expiresAtMs === 'number' && Date.now() > data.expiresAtMs) {
      throw new HttpsError('failed-precondition', 'Invite code has expired.');
    }
    if (
      typeof data.maxUses === 'number' &&
      typeof data.usesCount === 'number' &&
      data.usesCount >= data.maxUses
    ) {
      throw new HttpsError(
        'failed-precondition',
        'Invite code usage limit reached.',
      );
    }

    const targetCircleId = String(data.circleId);
    const circleRef = db.collection('circles').doc(targetCircleId);
    const memberRef = circleRef.collection('members').doc(params.uid);
    const memberSnap = await tx.get(memberRef);

    if (!memberSnap.exists) {
      tx.set(memberRef, {
        uid: params.uid,
        displayName: params.displayName.trim() || 'Member',
        role: 'member',
        joinedAt: FieldValue.serverTimestamp(),
      });
      tx.update(circleRef, {
        memberCount: FieldValue.increment(1),
        updatedAt: FieldValue.serverTimestamp(),
      });
      tx.update(inviteRef, {
        usesCount: FieldValue.increment(1),
      });
    }
    return targetCircleId;
  });

  return { circleId };
}

export async function handleJoinPublicCircle(params: {
  uid: string;
  displayName: string;
  circleId: unknown;
}): Promise<{ joined: boolean }> {
  const circleId =
    typeof params.circleId === 'string' ? params.circleId.trim() : '';
  if (!circleId) {
    throw new HttpsError('invalid-argument', 'circleId is required.');
  }

  const db = getFirestore();
  const circleRef = db.collection('circles').doc(circleId);
  const memberRef = circleRef.collection('members').doc(params.uid);

  await db.runTransaction(async (tx) => {
    const circleSnap = await tx.get(circleRef);
    if (!circleSnap.exists || circleSnap.data()?.visibility !== 'public') {
      throw new HttpsError(
        'permission-denied',
        'Only public communities can be joined without an invite code.',
      );
    }
    const memberSnap = await tx.get(memberRef);
    if (!memberSnap.exists) {
      tx.set(memberRef, {
        uid: params.uid,
        displayName: params.displayName.trim() || 'Member',
        role: 'member',
        joinedAt: FieldValue.serverTimestamp(),
      });
      tx.update(circleRef, {
        memberCount: FieldValue.increment(1),
        updatedAt: FieldValue.serverTimestamp(),
      });
    }
  });

  return { joined: true };
}

export async function handleLeaveCircle(params: {
  uid: string;
  circleId: unknown;
}): Promise<{ left: boolean }> {
  const circleId =
    typeof params.circleId === 'string' ? params.circleId.trim() : '';
  if (!circleId) {
    throw new HttpsError('invalid-argument', 'circleId is required.');
  }
  const db = getFirestore();
  const circleRef = db.collection('circles').doc(circleId);
  const memberRef = circleRef.collection('members').doc(params.uid);

  await db.runTransaction(async (tx) => {
    const memberSnap = await tx.get(memberRef);
    if (!memberSnap.exists) return;
    tx.delete(memberRef);
    tx.update(circleRef, {
      memberCount: FieldValue.increment(-1),
      updatedAt: FieldValue.serverTimestamp(),
    });
  });

  return { left: true };
}

export async function handlePostPrayerRequest(params: {
  uid: string;
  displayName: string;
  circleId: unknown;
  body: unknown;
  isAnonymous: unknown;
}): Promise<{ requestId: string }> {
  const circleId =
    typeof params.circleId === 'string' ? params.circleId.trim() : '';
  if (!circleId) {
    throw new HttpsError('invalid-argument', 'circleId is required.');
  }
  const body = validatePrayerRequestBody(params.body);
  const isAnonymous = params.isAnonymous === true;

  const db = getFirestore();
  const circleRef = db.collection('circles').doc(circleId);
  const memberSnap = await circleRef.collection('members').doc(params.uid).get();
  if (!memberSnap.exists) {
    throw new HttpsError(
      'permission-denied',
      'Join this prayer circle before sharing a request.',
    );
  }

  // Per-user hourly rate limiting via private server rate-limit record
  const rateRef = db
    .collection('users')
    .doc(params.uid)
    .collection('private')
    .doc('prayer_circle_rate_limit');
  const nowMs = Date.now();
  const rateSnap = await rateRef.get();
  const recentMs = Array.isArray(rateSnap.data()?.timestampsMs)
    ? (rateSnap.data()!.timestampsMs as number[])
    : [];
  if (!isWithinRateLimit({ recentTimestampsMs: recentMs, nowMs })) {
    throw new HttpsError(
      'resource-exhausted',
      'Too many prayer requests in the last hour. Please pause and try again shortly.',
    );
  }

  const todayIso = todayUtcIso();
  const built = buildPublicRequestDocument({
    body,
    isAnonymous,
    authorUid: params.uid,
    authorDisplayName: params.displayName,
    todayIso,
  });

  const reqRef = circleRef.collection('requests').doc();
  const authorRef = circleRef.collection('request_authors').doc(reqRef.id);
  const nextTimestamps = [
    ...recentMs.filter((t) => t >= nowMs - 3_600_000),
    nowMs,
  ];

  await db.runTransaction(async (tx) => {
    const circleSnap = await tx.get(circleRef);
    const streak = computeNextCircleStreak({
      previousLastActiveDateIso:
        (circleSnap.data()?.lastActiveDateIso as string | null) ?? null,
      previousStreakDays: Number(circleSnap.data()?.streakDays ?? 0),
      todayIso,
    });

    tx.set(reqRef, {
      ...built.publicDoc,
      createdAt: FieldValue.serverTimestamp(),
      updatedAt: FieldValue.serverTimestamp(),
    });
    tx.set(authorRef, {
      ...built.authorMappingDoc,
      createdAt: FieldValue.serverTimestamp(),
    });
    tx.update(circleRef, {
      streakDays: streak.streakDays,
      lastActiveDateIso: streak.lastActiveDateIso,
      updatedAt: FieldValue.serverTimestamp(),
    });
    tx.set(rateRef, { timestampsMs: nextTimestamps }, { merge: true });
  });

  return { requestId: reqRef.id };
}

export async function handleTogglePrayedForRequest(params: {
  uid: string;
  circleId: unknown;
  requestId: unknown;
}): Promise<{ prayed: boolean }> {
  const circleId =
    typeof params.circleId === 'string' ? params.circleId.trim() : '';
  const requestId =
    typeof params.requestId === 'string' ? params.requestId.trim() : '';
  if (!circleId || !requestId) {
    throw new HttpsError(
      'invalid-argument',
      'circleId and requestId are required.',
    );
  }

  const db = getFirestore();
  const circleRef = db.collection('circles').doc(circleId);
  const reqRef = circleRef.collection('requests').doc(requestId);
  const prayedRef = reqRef.collection('prayers').doc(params.uid);
  const todayIso = todayUtcIso();

  const prayed = await db.runTransaction(async (tx) => {
    const circleSnap = await tx.get(circleRef);
    if (!circleSnap.exists) {
      throw new HttpsError('not-found', 'Prayer circle not found.');
    }
    const isPublic = circleSnap.data()?.visibility === 'public';
    if (!isPublic) {
      const mem = await tx.get(circleRef.collection('members').doc(params.uid));
      if (!mem.exists) {
        throw new HttpsError('permission-denied', 'Membership required.');
      }
    }

    const existing = await tx.get(prayedRef);
    if (existing.exists) {
      tx.delete(prayedRef);
      tx.update(reqRef, {
        prayedCount: FieldValue.increment(-1),
        updatedAt: FieldValue.serverTimestamp(),
      });
      return false;
    }

    const streak = computeNextCircleStreak({
      previousLastActiveDateIso:
        (circleSnap.data()?.lastActiveDateIso as string | null) ?? null,
      previousStreakDays: Number(circleSnap.data()?.streakDays ?? 0),
      todayIso,
    });

    tx.set(prayedRef, {
      uid: params.uid,
      dateIso: todayIso,
      prayedAt: FieldValue.serverTimestamp(),
    });
    tx.update(reqRef, {
      prayedCount: FieldValue.increment(1),
      updatedAt: FieldValue.serverTimestamp(),
    });
    tx.update(circleRef, {
      streakDays: streak.streakDays,
      lastActiveDateIso: streak.lastActiveDateIso,
      updatedAt: FieldValue.serverTimestamp(),
    });
    return true;
  });

  return { prayed };
}

export async function handleReportPrayerRequest(params: {
  uid: string;
  circleId: unknown;
  requestId: unknown;
  reason: unknown;
}): Promise<{ reportId: string; hidden: boolean }> {
  const circleId =
    typeof params.circleId === 'string' ? params.circleId.trim() : '';
  const requestId =
    typeof params.requestId === 'string' ? params.requestId.trim() : '';
  const reason =
    typeof params.reason === 'string' ? params.reason.trim().slice(0, 200) : '';
  if (!circleId || !requestId || !reason) {
    throw new HttpsError(
      'invalid-argument',
      'circleId, requestId, and reason are required.',
    );
  }

  const db = getFirestore();
  const reqRef = db
    .collection('circles')
    .doc(circleId)
    .collection('requests')
    .doc(requestId);
  const reportRef = db.collection('community_reports').doc();

  const hidden = await db.runTransaction(async (tx) => {
    const reqSnap = await tx.get(reqRef);
    if (!reqSnap.exists) {
      throw new HttpsError('not-found', 'Prayer request not found.');
    }
    const nextReportCount = Number(reqSnap.data()?.reportCount ?? 0) + 1;
    const shouldHide = nextReportCount >= 3;

    tx.set(reportRef, {
      reporterUid: params.uid,
      circleId,
      requestId,
      reason,
      status: 'open',
      createdAt: FieldValue.serverTimestamp(),
    });
    tx.update(reqRef, {
      reportCount: nextReportCount,
      hidden: shouldHide || reqSnap.data()?.hidden === true,
      updatedAt: FieldValue.serverTimestamp(),
    });
    return shouldHide;
  });

  return { reportId: reportRef.id, hidden };
}
