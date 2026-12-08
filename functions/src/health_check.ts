export interface HealthCheckInput {
  uid: string;
  appCheckVerified: boolean;
  environment: string;
  now?: Date;
}

export interface HealthCheckResponse {
  status: 'ok';
  uid: string;
  environment: string;
  appCheckVerified: boolean;
  serverTimeIso: string;
}

export function buildHealthCheckPayload(
  input: HealthCheckInput,
): HealthCheckResponse {
  const normalizedEnv = input.environment.trim().toLowerCase() === 'prod'
    ? 'prod'
    : 'dev';

  return {
    status: 'ok',
    uid: input.uid,
    environment: normalizedEnv,
    appCheckVerified: input.appCheckVerified,
    serverTimeIso: (input.now ?? new Date()).toISOString(),
  };
}
