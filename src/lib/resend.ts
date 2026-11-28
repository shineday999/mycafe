// 以 Resend 寄信(https://resend.com/docs/api-reference/emails/send-email)。
//
// 設定:
//   RESEND_API_KEY   Resend 的 API Key(wrangler pages secret put,不要 commit)
//   EMAIL_FROM       寄件人,例如「喝三杯咖啡 <hello@mycafe.de5.net>」;
//                    網域必須已在 Resend 驗證(SPF / DKIM)
// Resend 預設每秒最多 2 次請求,遇到 429 會依 retry-after 等一下重試一次。

export interface ResendEnv {
  RESEND_API_KEY?: string | undefined;
}

export interface ResendMessage {
  /** 例如「喝三杯咖啡 <hello@mycafe.de5.net>」或單純的信箱 */
  from: string;
  to: string;
  subject: string;
  html: string;
  text?: string | undefined;
  replyTo?: string | undefined;
}

export type ResendResult = {
  ok: boolean;
  id?: string | undefined;
  error?: string | undefined;
};

const ENDPOINT = "https://api.resend.com/emails";
const ADDRESS =
  /^[^\s<>"',;:\\()[\]]+@[^\s<>"',;:\\()[\]]+\.[^\s<>"',;:\\()[\]]+$/;

/** 標頭類文字一律去掉換行與控制字元,防止標頭注入 */
export function cleanHeader(value: string): string {
  return value.replace(/[\u0000-\u001f\u007f\u2028\u2029]+/g, " ").trim();
}

export function isEmail(addr: string): boolean {
  return addr.length <= 254 && ADDRESS.test(addr);
}

/** 寄件人可以是「名稱 <信箱>」或單純信箱;檢查信箱部分 */
export function isValidFrom(from: string): boolean {
  const m = from.match(/^[^<>]*<([^<>]+)>\s*$/);
  return isEmail((m ? m[1] : from)?.trim() ?? "");
}

function sleep(ms: number): Promise<void> {
  return new Promise((r) => setTimeout(r, ms));
}

export async function sendViaResend(
  env: ResendEnv,
  msg: ResendMessage,
): Promise<ResendResult> {
  const key = env.RESEND_API_KEY?.trim();
  if (!key) return { ok: false, error: "no_credentials" };

  const from = cleanHeader(msg.from);
  if (!isValidFrom(from)) return { ok: false, error: "invalid_from" };
  if (!isEmail(msg.to)) return { ok: false, error: "invalid_to" };

  const body = JSON.stringify({
    from,
    to: [msg.to],
    subject: cleanHeader(msg.subject),
    html: msg.html,
    ...(msg.text ? { text: msg.text } : {}),
    // 回覆地址不合法就略過,不讓整封信失敗
    ...(msg.replyTo && isEmail(msg.replyTo) ? { reply_to: msg.replyTo } : {}),
  });

  for (const attempt of [0, 1]) {
    const res = await fetch(ENDPOINT, {
      method: "POST",
      headers: {
        Authorization: `Bearer ${key}`,
        "Content-Type": "application/json",
      },
      body,
    });

    if (res.status === 429 && attempt === 0) {
      const wait = Number(res.headers.get("retry-after"));
      await sleep(
        Math.min(Number.isFinite(wait) && wait >= 0 ? wait : 1, 2) * 1000,
      );
      continue;
    }

    if (!res.ok) {
      const err = (await res.json().catch(() => ({}))) as {
        name?: string;
        message?: string;
      };
      // 只記錄 Resend 回的錯誤說明(例如網域尚未驗證),不記錄金鑰
      console.error(
        `[resend] 寄送失敗 ${res.status} ${err.name ?? ""}: ${err.message ?? ""}`,
      );
      return { ok: false, error: `resend_${res.status}` };
    }
    const data = (await res.json().catch(() => ({}))) as { id?: string };
    return data.id ? { ok: true, id: data.id } : { ok: true };
  }
  return { ok: false, error: "resend_429" };
}
