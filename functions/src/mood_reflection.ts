import { HttpsError } from 'firebase-functions/v2/https';

export interface MoodReflectionPayload {
  encouragement: string;
  usedAi: boolean;
  scriptureRef: string;
}

const CURATED_FALLBACKS: Record<string, string> = {
  anxious:
    'Bring each specific worry into prayer with gratitude—peace guards the mind before circumstances even shift.',
  weary:
    'Rest is offered by Christ as a gift, not earned after everything is finished. Breathe slowly and sit with His word.',
  grateful:
    'Anchor today’s thankfulness by naming specific mercies before God in stillness.',
  peaceful:
    'Receive this quiet peace with open hands and pray for someone carrying a heavy load today.',
  seeking:
    'Ask plainly for clarity on the very next step—God gives wisdom generously without reproach.',
  grieving:
    'God draws nearest to the brokenhearted. No polished words are needed in His presence today.',
  hopeful:
    'Hold fast to God’s faithful character—Christian hope rests on His promises rather than shifting news.',
  conflicted:
    'Invite God’s steady peace to unite your heart; He leads gently without condemnation.',
};

/**
 * Pure guardrail builder for Layer-2 optional Mood Reflection.
 *
 * Strictly enforces:
 * - Never returns AI-generated Scripture text (only pairs with an already-verified
 *   Layer-1 KJV reference).
 * - Sanitizes and caps encouragement length (<= 280 chars).
 * - Gracefully falls back to curated pastoral encouragement when AI is disabled
 *   or unconfigured.
 */
export function buildMoodReflectionPayload(params: {
  moodKey: string;
  intensity: number;
  scriptureRef: string;
  aiEnabled: boolean;
  aiCandidateText?: string | null;
}): MoodReflectionPayload {
  const key = params.moodKey.trim().toLowerCase();
  const fallback = CURATED_FALLBACKS[key] ?? CURATED_FALLBACKS.peaceful;
  const ref = params.scriptureRef.trim();
  if (!ref) {
    throw new HttpsError('invalid-argument', 'Verified scriptureRef is required.');
  }

  if (params.aiEnabled && params.aiCandidateText) {
    const cleaned = params.aiCandidateText
      .replace(/[\r\n]+/g, ' ')
      .replace(/\s+/g, ' ')
      .trim()
      .slice(0, 280);
    if (cleaned.length >= 20) {
      return {
        encouragement: cleaned,
        usedAi: true,
        scriptureRef: ref,
      };
    }
  }

  return {
    encouragement: fallback,
    usedAi: false,
    scriptureRef: ref,
  };
}
