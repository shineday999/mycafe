// 電子報取消訂閱連結:HMAC 簽章(不依賴 cloudflare:workers,方便測試)

const enc = new TextEncoder();

async function hmacHex(secret: string, message: string): Promise<string> {
  const key = await crypto.subtle.importKey(
    "raw",
    enc.encode(secret),
    { name: "HMAC", hash: "SHA-256" },
    false,
    ["sign"],
  );
  const sig = await crypto.subtle.sign("HMAC", key, enc.encode(message));
  return Array.from(new Uint8Array(sig))
    .map((b) => b.toString(16).padStart(2, "0"))
    .join("");
}

export async function signUnsubscribe(
  secret: string,
  email: string,
): Promise<string> {
  return hmacHex(
    secret,
    `newsletter-unsubscribe:${email.trim().toLowerCase()}`,
  );
}

export async function verifyUnsubscribe(
  secret: string,
  email: string,
  token: string,
): Promise<boolean> {
  if (!secret || !token) return false;
  const expected = await signUnsubscribe(secret, email);
  if (expected.length !== token.length) return false;
  let diff = 0;
  for (let i = 0; i < expected.length; i++) {
    diff |= expected.charCodeAt(i) ^ token.charCodeAt(i);
  }
  return diff === 0;
}

export async function buildUnsubscribeUrl(
  origin: string,
  secret: string,
  email: string,
): Promise<string> {
  const e = email.trim().toLowerCase();
  const t = await signUnsubscribe(secret, e);
  return `${origin}/unsubscribe?e=${encodeURIComponent(e)}&t=${t}`;
}
