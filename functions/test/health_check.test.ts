import assert from 'node:assert/strict';
import { describe, it } from 'node:test';
import { buildHealthCheckPayload } from '../src/health_check';

describe('buildHealthCheckPayload', () => {
  it('normalizes dev environment and preserves server timestamp', () => {
    const fixedDate = new Date('2026-12-08T00:00:00.000Z');
    const result = buildHealthCheckPayload({
      uid: 'user-123',
      appCheckVerified: true,
      environment: 'dev',
      now: fixedDate,
    });

    assert.equal(result.status, 'ok');
    assert.equal(result.uid, 'user-123');
    assert.equal(result.environment, 'dev');
    assert.equal(result.appCheckVerified, true);
    assert.equal(result.serverTimeIso, '2026-12-08T00:00:00.000Z');
  });

  it('normalizes prod environment and defaults unknown values to dev', () => {
    const prod = buildHealthCheckPayload({
      uid: 'user-1',
      appCheckVerified: false,
      environment: 'PROD',
    });
    const unknown = buildHealthCheckPayload({
      uid: 'user-2',
      appCheckVerified: false,
      environment: 'staging',
    });

    assert.equal(prod.environment, 'prod');
    assert.equal(unknown.environment, 'dev');
  });
});
