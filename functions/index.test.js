const test = require('node:test');
const assert = require('node:assert/strict');

const { _internal } = require('./index');

test('parseBearerToken returns token for valid header', () => {
  const token = _internal.parseBearerToken('Bearer abc123');
  assert.equal(token, 'abc123');
});

test('parseBearerToken returns null for invalid header', () => {
  const token = _internal.parseBearerToken('Basic abc123');
  assert.equal(token, null);
});

test('validatePayload returns true for Gemini style payload', () => {
  const validPayload = {
    contents: [
      {
        parts: [{ text: 'hello' }],
      },
    ],
  };
  assert.equal(_internal.validatePayload(validPayload), true);
});

test('validatePayload returns false when contents are missing', () => {
  assert.equal(_internal.validatePayload({}), false);
});

test('resolveRateLimitState limits after threshold', () => {
  const now = Date.now();
  let state = { windowStartMs: now, count: 0 };

  for (let i = 0; i < 21; i += 1) {
    const next = _internal.resolveRateLimitState({
      windowStartMs: state.windowStartMs,
      count: state.count,
      now,
    });
    state = { windowStartMs: next.windowStartMs, count: next.count };
    if (i < 20) {
      assert.equal(next.limited, false);
    } else {
      assert.equal(next.limited, true);
    }
  }
});

function fakeResponses(list) {
  let calls = 0;
  const fetchImpl = async () => {
    const [status, body] = list[Math.min(calls, list.length - 1)];
    calls += 1;
    return { ok: status < 400, status, text: async () => body };
  };
  return { fetchImpl, count: () => calls };
}

test('shouldRetryUpstream retries only transient statuses', () => {
  for (const s of [429, 500, 502, 503]) assert.equal(_internal.shouldRetryUpstream(s), true);
  for (const s of [200, 400, 401, 403, 404, 504]) assert.equal(_internal.shouldRetryUpstream(s), false);
});

test('summarizeUpstreamError extracts Gemini status and message', () => {
  const body = JSON.stringify({ error: { code: 503, status: 'UNAVAILABLE', message: 'The model is overloaded.' } });
  assert.equal(_internal.summarizeUpstreamError(body), 'UNAVAILABLE The model is overloaded.');
  assert.equal(_internal.summarizeUpstreamError('not json'), 'not json');
});

test('callGeminiWithRetry recovers from a transient 503', async () => {
  const fake = fakeResponses([[503, '{"error":{"status":"UNAVAILABLE"}}'], [200, '{"ok":true}']]);
  const result = await _internal.callGeminiWithRetry('http://x', {}, { fetchImpl: fake.fetchImpl, delays: [1] });
  assert.equal(result.status, 200);
  assert.equal(fake.count(), 2);
});

test('callGeminiWithRetry does not retry a 400', async () => {
  const fake = fakeResponses([[400, '{"error":{"status":"INVALID_ARGUMENT"}}']]);
  const result = await _internal.callGeminiWithRetry('http://x', {}, { fetchImpl: fake.fetchImpl, delays: [1, 1] });
  assert.equal(result.status, 400);
  assert.equal(fake.count(), 1);
});

test('callGeminiWithRetry gives up after the retry delays run out', async () => {
  const fake = fakeResponses([[503, '{}']]);
  const result = await _internal.callGeminiWithRetry('http://x', {}, { fetchImpl: fake.fetchImpl, delays: [1, 1] });
  assert.equal(result.status, 503);
  assert.equal(fake.count(), 3);
});
