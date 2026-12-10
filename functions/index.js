const { onRequest } = require('firebase-functions/v2/https');
const admin = require('firebase-admin');

admin.initializeApp();

const GEMINI_API_KEY = process.env.GEMINI_API_KEY || '';
const GEMINI_MODEL = process.env.GEMINI_MODEL || 'gemini-2.5-flash';
const ALLOWED_ORIGINS = (process.env.ALLOWED_ORIGINS || '')
  .split(',')
  .map((origin) => origin.trim())
  .filter(Boolean);
const MAX_PAYLOAD_BYTES = Number(process.env.MAX_PAYLOAD_BYTES || 200000);
const RATE_LIMIT_PER_MINUTE = Number(process.env.RATE_LIMIT_PER_MINUTE || 20);
const RATE_LIMIT_WINDOW_MS = 60 * 1000;
const UPSTREAM_TIMEOUT_MS = 45 * 1000;
const RATE_LIMIT_COLLECTION = 'rate_limits';
// Gemini'nin geçici hataları (model aşırı yüklü, kota dalgalanması, 5xx).
const RETRYABLE_UPSTREAM_STATUSES = new Set([429, 500, 502, 503]);
const UPSTREAM_RETRY_DELAYS_MS = [1000, 2500];
// Function'ın 60 sn varsayılan süresini aşmamak için toplam üst sınır.
const UPSTREAM_TOTAL_BUDGET_MS = 50 * 1000;
const firestore = admin.firestore();

function setCors(req, res) {
  const origin = req.headers.origin;

  if (ALLOWED_ORIGINS.length > 0 && origin && ALLOWED_ORIGINS.includes(origin)) {
    res.set('Access-Control-Allow-Origin', origin);
    res.set('Vary', 'Origin');
  }

  res.set('Access-Control-Allow-Headers', 'Authorization, Content-Type, X-Firebase-AppCheck');
  res.set('Access-Control-Allow-Methods', 'POST, OPTIONS');
}

function parseBearerToken(authHeader) {
  if (typeof authHeader !== 'string' || !authHeader.startsWith('Bearer ')) {
    return null;
  }
  const token = authHeader.substring('Bearer '.length).trim();
  return token.length > 0 ? token : null;
}

function parseAppCheckToken(appCheckHeader) {
  if (typeof appCheckHeader !== 'string') {
    return null;
  }
  const token = appCheckHeader.trim();
  return token.length > 0 ? token : null;
}

function validatePayload(payload) {
  if (!payload || typeof payload !== 'object' || Array.isArray(payload)) {
    return false;
  }

  if (!Array.isArray(payload.contents) || payload.contents.length !== 1) {
    return false;
  }

  const content = payload.contents[0];
  if (!content || typeof content !== 'object' || Array.isArray(content)) return false;
  if (!Array.isArray(content.parts) || content.parts.length < 1 || content.parts.length > 3) return false;

  const hasPrompt = content.parts.some((part) =>
    part && typeof part === 'object' && typeof part.text === 'string' && part.text.trim().length > 0
  );
  if (!hasPrompt) return false;

  return content.parts.every((part) => {
    if (!part || typeof part !== 'object' || Array.isArray(part)) return false;
    if (typeof part.text === 'string') return part.text.length <= 10000;

    const image = part.inline_data || part.inlineData;
    if (!image || typeof image !== 'object') return false;
    if (!['image/jpeg', 'image/png', 'image/webp'].includes(image.mime_type || image.mimeType)) return false;
    return typeof image.data === 'string' && /^[A-Za-z0-9+/]+={0,2}$/.test(image.data);
  });
}

function resolveRateLimitState({ windowStartMs, count, now }) {
  let nextWindowStartMs = Number(windowStartMs) || now;
  let nextCount = Number(count) || 0;

  if (now - nextWindowStartMs >= RATE_LIMIT_WINDOW_MS) {
    nextWindowStartMs = now;
    nextCount = 0;
  }

  const limited = nextCount >= RATE_LIMIT_PER_MINUTE;
  if (!limited) {
    nextCount += 1;
  }

  return {
    limited,
    windowStartMs: nextWindowStartMs,
    count: nextCount,
  };
}

function shouldRetryUpstream(status) {
  return RETRYABLE_UPSTREAM_STATUSES.has(status);
}

function summarizeUpstreamError(body) {
  try {
    const parsed = JSON.parse(body);
    const err = parsed && parsed.error;
    if (err && typeof err === 'object') {
      return `${err.status || ''} ${err.message || ''}`.trim().slice(0, 300);
    }
  } catch (_) {
    // JSON değilse ham gövdenin başını logla.
  }
  return String(body).slice(0, 300);
}

const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

/**
 * Gemini'yi çağırır; geçici hatalarda toplam süre bütçesi içinde tekrar dener.
 * Son yanıtı `{ status, body }` olarak döndürür, zaman aşımında hata fırlatır.
 */
async function callGeminiWithRetry(url, payload, { fetchImpl = fetch, delays = UPSTREAM_RETRY_DELAYS_MS } = {}) {
  const deadline = Date.now() + UPSTREAM_TOTAL_BUDGET_MS;
  for (let attempt = 0; ; attempt++) {
    const remaining = deadline - Date.now();
    const response = await fetchImpl(url, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(payload),
      signal: AbortSignal.timeout(Math.max(1000, Math.min(UPSTREAM_TIMEOUT_MS, remaining))),
    });
    const body = await response.text();
    if (response.ok) return { status: response.status, body };

    console.warn('Gemini upstream error', {
      status: response.status,
      attempt: attempt + 1,
      detail: summarizeUpstreamError(body),
    });

    const delay = delays[attempt];
    const canRetry =
      shouldRetryUpstream(response.status) &&
      delay !== undefined &&
      deadline - Date.now() > delay + 5000;
    if (!canRetry) return { status: response.status, body };
    await sleep(delay);
  }
}

async function isRateLimited(uid, now = Date.now()) {
  const docRef = firestore.collection(RATE_LIMIT_COLLECTION).doc(uid);

  return firestore.runTransaction(async (tx) => {
    const snap = await tx.get(docRef);
    const data = snap.exists ? snap.data() : {};
    const next = resolveRateLimitState({
      windowStartMs: data.windowStartMs,
      count: data.count,
      now,
    });

    tx.set(
      docRef,
      {
        uid,
        windowStartMs: next.windowStartMs,
        count: next.count,
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      },
      { merge: true }
    );

    return next.limited;
  });
}

exports.generateContent = onRequest(
  { cors: false, region: 'europe-west1', secrets: ['GEMINI_API_KEY'] },
  async (req, res) => {
    setCors(req, res);

    if (req.method === 'OPTIONS') {
      res.status(204).send('');
      return;
    }

    if (req.method !== 'POST') {
      res.status(405).json({ error: 'Method not allowed' });
      return;
    }

    if (!GEMINI_API_KEY) {
      res.status(500).json({ error: 'Server is missing GEMINI_API_KEY' });
      return;
    }

    try {
      const appCheckToken = parseAppCheckToken(req.headers['x-firebase-appcheck']);
      if (!appCheckToken) {
        res.status(401).json({ error: 'Missing App Check token' });
        return;
      }

      try {
        await admin.appCheck().verifyToken(appCheckToken);
      } catch (err) {
        console.error('App Check verification failed', err);
        res.status(401).json({ error: 'Invalid App Check token' });
        return;
      }

      const token = parseBearerToken(req.headers.authorization || '');
      if (!token) {
        res.status(401).json({ error: 'Unauthorized' });
        return;
      }

      let decoded;
      try {
        decoded = await admin.auth().verifyIdToken(token);
      } catch (err) {
        res.status(401).json({ error: 'Unauthorized' });
        return;
      }
      if (!decoded?.uid) {
        res.status(401).json({ error: 'Unauthorized' });
        return;
      }

      const payload = req.body || {};
      const payloadBytes = Buffer.byteLength(JSON.stringify(payload), 'utf8');

      if (payloadBytes > MAX_PAYLOAD_BYTES) {
        res.status(413).json({ error: 'Payload too large' });
        return;
      }

      if (!validatePayload(payload)) {
        res.status(400).json({ error: 'Invalid request payload' });
        return;
      }

      if (await isRateLimited(decoded.uid)) {
        res.status(429).json({ error: 'Too many requests' });
        return;
      }

      const url = `https://generativelanguage.googleapis.com/v1/models/${GEMINI_MODEL}:generateContent?key=${GEMINI_API_KEY}`;
      let result;
      try {
        result = await callGeminiWithRetry(url, payload);
      } catch (err) {
        if (err.name === 'TimeoutError' || err.name === 'AbortError') {
          console.warn('Gemini upstream timed out');
          res.status(504).json({ error: 'AI request timed out' });
          return;
        }
        throw err;
      }

      res.status(result.status).type('application/json').send(result.body);
    } catch (error) {
      console.error('generateContent failed', error);
      res.status(500).json({ error: 'Proxy request failed' });
    }
  }
);

module.exports._internal = {
  parseBearerToken,
  parseAppCheckToken,
  validatePayload,
  resolveRateLimitState,
  UPSTREAM_TIMEOUT_MS,
  isRateLimited,
  shouldRetryUpstream,
  summarizeUpstreamError,
  callGeminiWithRetry,
};
