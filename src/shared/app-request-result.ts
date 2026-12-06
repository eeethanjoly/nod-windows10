export function appRequestSucceeded(action: string, value: unknown): boolean {
  if (!value || typeof value !== 'object') return true;
  if (action === 'CONNECTED_HTTP' && 'status' in value)
    return typeof value.status === 'number' && value.status >= 200 && value.status < 300;
  if (action === 'CONNECTED_CLI' && 'exitCode' in value) return value.exitCode === 0;
  return !('isError' in value && value.isError === true);
}

export function completedWorkResult(action: string, value: unknown): boolean {
  if (!value || typeof value !== 'object' || !Object.keys(value).length) return false;
  if ('isError' in value && value.isError === true) return false;
  if ('exitCode' in value && value.exitCode !== 0) return false;
  if ('failed' in value && Array.isArray(value.failed) && value.failed.length) return false;
  if (action === 'CONNECTED_CLI' && !('exitCode' in value)) return false;
  if (action === 'CONNECTED_HTTP' && !('status' in value)) return false;
  return appRequestSucceeded(action, value);
}
