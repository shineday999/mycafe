// Email integration — Resend HTTPS API(實際寄送在 ./resend.ts)
// 寄件網域(EMAIL_FROM 的網域,目前 0061qwen.cc.cd)必須已在 Resend 驗證(SPF / DKIM)。
// F-05: universal safe() HTML escape for email templates

import { env } from "cloudflare:workers";
import { sendViaResend } from "./resend";

interface EmailEnv {
  RESEND_API_KEY?: string;
  EMAIL_FROM?: string;
  EMAIL_REPLY_TO?: string;
}

export interface EmailParams {
  to: string;
  subject: string;
  html: string;
  text?: string;
  replyTo?: string;
}

const DEFAULT_FROM = "喝三杯咖啡 <weider@0061qwen.cc.cd>";
const DEFAULT_REPLY_TO = "weider@0061qwen.cc.cd";

// F-05: universal HTML escape — 所有 email template 插值都過 safe()
const HTML_ESCAPE_MAP: Record<string, string> = {
  "&": "&amp;",
  "<": "&lt;",
  ">": "&gt;",
  '"': "&quot;",
  "'": "&#39;",
};
export function safe(value: unknown): string {
  if (value === null || value === undefined) return "";
  return String(value).replace(/[&<>"']/g, (ch) => HTML_ESCAPE_MAP[ch] ?? ch);
}

export type EmailResult = {
  ok: boolean;
  id?: string | undefined;
  error?: string | undefined;
};

export async function sendEmail(
  env: EmailEnv,
  params: EmailParams,
): Promise<EmailResult> {
  if (!env.RESEND_API_KEY) {
    console.warn("[email] RESEND_API_KEY not set, skipping send");
    console.log(`[email] To: ${params.to}`);
    console.log(`[email] Subject: ${params.subject}`);
    return { ok: false, error: "no_credentials" };
  }

  // 實際寄送交給 sendViaResend:驗證收件人/寄件人、清除標頭換行(防標頭注入)、
  // 遇到 429(Resend 每秒 2 次上限)自動重試一次
  return sendViaResend(env, {
    from: env.EMAIL_FROM ?? DEFAULT_FROM,
    to: params.to,
    subject: params.subject,
    html: params.html,
    text: params.text,
    replyTo: params.replyTo ?? env.EMAIL_REPLY_TO ?? DEFAULT_REPLY_TO,
  });
}

/**
 * 寄信並「等到結果」(最多 timeoutMs 毫秒),任何錯誤都只記錄、絕不拋出:
 * 寄信失敗不能讓表單或訂單失敗。
 *
 * 為什麼不用 `void sendEmail(...)` 背景送出:Cloudflare 在回應送出後,
 * 沒有被等待的工作可能被中斷,信就寄不出去,而且完全沒有錯誤訊息。
 */
export async function sendEmailSafely(
  env: EmailEnv,
  params: EmailParams,
  label: string,
  timeoutMs = 8000,
): Promise<EmailResult> {
  let timer: ReturnType<typeof setTimeout> | undefined;
  try {
    const timeout = new Promise<EmailResult>((resolve) => {
      timer = setTimeout(
        () => resolve({ ok: false, error: "timeout" }),
        timeoutMs,
      );
    });
    const result = await Promise.race([sendEmail(env, params), timeout]);
    if (!result.ok) {
      console.error(`[email] ${label} 寄送失敗: ${result.error}`);
    }
    return result;
  } catch (e) {
    console.error(`[email] ${label} 發生例外`, e);
    return { ok: false, error: "exception" };
  } finally {
    if (timer) clearTimeout(timer);
  }
}

export function emailEnvFromContext(): EmailEnv {
  return env ?? {};
}

export interface OrderEmailRow {
  name: string;
  sku?: string | undefined;
  qty: number;
  unit: string;
  line: string;
  image?: string | undefined;
}

export function orderConfirmationEmail(
  orderId: string,
  customerName: string,
  itemsSummary: string,
  rows: OrderEmailRow[] = [],
  total = "",
): { subject: string; html: string; text: string } {
  const subject = `預訂單確認 #${safe(orderId)}`;
  const rowsHtml = rows
    .map(
      (r) => `
      <tr>
        <td style="padding:12px 12px 12px 0;border-bottom:1px solid #e7dfda;width:84px;vertical-align:top;">
          ${r.image ? `<img src="${safe(r.image)}" width="72" height="72" alt="${safe(r.name)}" style="display:block;width:72px;height:72px;object-fit:cover;border-radius:8px;" />` : ""}
        </td>
        <td style="padding:12px 0;border-bottom:1px solid #e7dfda;vertical-align:top;">
          <div style="font-weight:600;color:#322216;">${safe(r.name)}</div>
          ${r.sku ? `<div style="font-size:12px;color:#8A938A;margin-top:2px;">${safe(r.sku)}</div>` : ""}
          <div style="font-size:13px;color:#5b4e44;margin-top:4px;">${safe(r.unit)} × ${r.qty}</div>
        </td>
        <td style="padding:12px 0;border-bottom:1px solid #e7dfda;text-align:right;vertical-align:top;white-space:nowrap;color:#322216;">${safe(r.line)}</td>
      </tr>`,
    )
    .join("");
  const table = rows.length
    ? `<table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="border-collapse:collapse;margin:16px 0;">${rowsHtml}
        <tr>
          <td colspan="2" style="padding:12px 0;text-align:right;color:#5b4e44;">小計</td>
          <td style="padding:12px 0;text-align:right;font-weight:600;color:#322216;white-space:nowrap;">${safe(total)}</td>
        </tr>
      </table>`
    : `<p>${safe(itemsSummary)}</p>`;
  const html = `
    <div style="font-family: -apple-system,'Segoe UI','Noto Sans TC','PingFang TC','Microsoft JhengHei',Arial,sans-serif; line-height: 1.8; max-width: 600px; margin: 0 auto; padding: 20px;">
      <h2 style="margin:0 0 14px;color:#322216;font-family:Georgia,'Noto Serif TC','Songti TC',serif;font-size:26px;line-height:1.35;font-weight:600;">感謝您的預訂</h2>
      <p>${safe(customerName)} 您好,</p>
      <p>我們已收到您的預訂單 <strong>${safe(orderId)}</strong>,內容如下:</p>
      ${table}
      <p>運費將於確認後另行通知。客服將在 1-2 個工作天內與您聯絡,確認運費與付款方式。</p>
      <hr style="border: none; border-top: 1px solid #e7dfda; margin: 24px 0;" />
      <p style="color: #8A938A; font-size: 12px;">
        喝三杯咖啡 · 精品咖啡 · weider@0061qwen.cc.cd
      </p>
    </div>
  `;
  const lines = rows.length
    ? rows.map((r) => `- ${r.name} × ${r.qty}  ${r.line}`).join("\n") +
      `\n小計 ${total}`
    : itemsSummary;
  const text = `感謝您的預訂 #${orderId}。${customerName} 您好,我們已收到您的預訂單:\n${lines}\n客服將在 1-2 個工作天內與您聯絡。`;
  return { subject, html, text };
}

export function contactNotificationEmail(
  name: string,
  email: string,
  message: string,
): { subject: string; html: string; text: string } {
  const subject = `新聯絡表單:${safe(name)}`;
  // F-05: 先 safe() 再 replace \n → <br>,避免 \n 注入 HTML
  const safeMessage = safe(message).replace(/\n/g, "<br>");
  const html = `
    <div style="font-family: -apple-system,'Segoe UI','Noto Sans TC','PingFang TC','Microsoft JhengHei',Arial,sans-serif; line-height: 1.8; max-width: 600px; margin: 0 auto; padding: 20px;">
      <h2 style="margin:0 0 14px;color:#322216;font-family:Georgia,'Noto Serif TC','Songti TC',serif;font-size:26px;line-height:1.35;font-weight:600;">新訊息</h2>
      <p><strong>${safe(name)}</strong> (${safe(email)}) 留言:</p>
      <blockquote style="border-left: 3px solid #C9925B; padding-left: 12px; color: #5b4e44;">
        ${safeMessage}
      </blockquote>
      <p style="color: #8A938A; font-size: 12px;">Reply directly to this email to respond.</p>
    </div>
  `;
  const text = `新訊息 from ${name} (${email}): ${message}`;
  return { subject, html, text };
}

const WELCOME_ORIGIN = "https://mycafe.de5.net";

export function welcomeNewsletterEmail(
  email: string,
  locale: string,
  siteName: string,
  unsubscribeUrl?: string,
): { subject: string; html: string; text: string } {
  const safeName = safe(siteName);
  const safeEmail = safe(email);
  const subject = `歡迎訂閱 ${safeName}`;
  const quizUrl = `${WELCOME_ORIGIN}/quiz`;
  const shopUrl = `${WELCOME_ORIGIN}/products`;
  const sans =
    "-apple-system,'Segoe UI','Noto Sans TC','PingFang TC','Microsoft JhengHei',Arial,sans-serif";
  const serif = "Georgia,'Noto Serif TC','Songti TC',serif";

  const item = (icon: string, title: string, desc: string) => `
    <tr>
      <td width="48" valign="top" style="padding:0 14px 20px 0;">
        <div style="width:44px;height:44px;line-height:44px;border-radius:12px;background:#F3E4D3;text-align:center;font-size:22px;">${icon}</div>
      </td>
      <td valign="top" style="padding:0 0 20px 0;">
        <div style="font-size:16px;font-weight:600;color:#322216;margin:0 0 4px;">${title}</div>
        <div style="font-size:14px;line-height:1.7;color:#6b5a4d;">${desc}</div>
      </td>
    </tr>`;

  const unsubLine = unsubscribeUrl
    ? `不想再收到?<a href="${safe(unsubscribeUrl)}" style="color:#8A4B1F;text-decoration:underline;">點此取消訂閱</a>。`
    : "若不想再收到,直接回覆這封信告訴我們,我們會立即取消。";

  const html = `
<div lang="${safe(locale)}" style="margin:0;padding:0;background:#F3ECE2;font-family:${sans};">
  <div style="display:none;max-height:0;overflow:hidden;opacity:0;color:transparent;">新豆上架、沖煮小筆記與咖啡知識,我們會不定期寄給你。</div>
  <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#F3ECE2;">
    <tr>
      <td align="center" style="padding:28px 12px;">
        <table role="presentation" width="600" cellspacing="0" cellpadding="0" style="width:100%;max-width:600px;background:#ffffff;border-radius:16px;overflow:hidden;">
          <tr>
            <td align="center" bgcolor="#322216" style="background:#322216;padding:34px 32px 30px;">
              <div style="font-size:11px;letter-spacing:4px;color:#E7C3A0;text-transform:uppercase;margin:0 0 10px;">Coffee Newsletter</div>
              <div style="font-family:${serif};font-size:30px;line-height:1.2;color:#F7F1E8;letter-spacing:2px;">${safeName}</div>
            </td>
          </tr>
          <tr>
            <td style="padding:40px 36px 8px;">
              <h1 style="margin:0 0 14px;font-family:${serif};font-size:26px;line-height:1.35;color:#322216;font-weight:600;">歡迎加入,一起把咖啡喝懂</h1>
              <p style="margin:0 0 10px;font-size:15px;line-height:1.8;color:#4a3b30;">${safeEmail} 您好,</p>
              <p style="margin:0 0 6px;font-size:15px;line-height:1.8;color:#4a3b30;">感謝訂閱 ${safeName}。我們會不定期寄出實用又不囉嗦的內容,你會收到:</p>
            </td>
          </tr>
          <tr>
            <td style="padding:14px 36px 0;">
              <table role="presentation" width="100%" cellspacing="0" cellpadding="0">
                ${item("☕", "新豆上架", "第一時間知道哪些產地、哪些烘焙度的新豆到貨。")}
                ${item("🫖", "沖煮小筆記", "水溫、研磨、粉水比,一次講一個重點,新手也看得懂。")}
                ${item("📖", "咖啡知識", "從產區到風味,慢慢把咖啡喝懂。")}
              </table>
            </td>
          </tr>
          <tr>
            <td align="center" style="padding:6px 36px 12px;">
              <p style="margin:0 0 18px;font-size:15px;line-height:1.8;color:#4a3b30;">不知道從哪支豆子開始?先做個 1 分鐘的口味測驗吧。</p>
              <table role="presentation" cellspacing="0" cellpadding="0" style="margin:0 auto;">
                <tr>
                  <td align="center" bgcolor="#8A4B1F" style="border-radius:10px;background:#8A4B1F;">
                    <a href="${quizUrl}" style="display:inline-block;padding:15px 38px;font-size:16px;font-weight:600;color:#ffffff;text-decoration:none;border-radius:10px;">開始口味測驗 →</a>
                  </td>
                </tr>
              </table>
              <p style="margin:18px 0 0;font-size:14px;color:#6b5a4d;">或者,<a href="${shopUrl}" style="color:#8A4B1F;text-decoration:underline;">先逛逛商品</a></p>
            </td>
          </tr>
          <tr>
            <td style="padding:30px 36px 8px;">
              <div style="border-top:1px solid #E7DFDA;"></div>
            </td>
          </tr>
          <tr>
            <td align="center" style="padding:10px 36px 34px;">
              <p style="margin:0 0 8px;font-size:12px;line-height:1.8;color:#8A7B6E;">你收到這封信,是因為 ${safeEmail} 在 ${safeName} 訂閱了電子報。<br />${unsubLine}</p>
              <p style="margin:0;font-size:12px;color:#8A7B6E;">${safeName} · 精品咖啡知識與產品 · weider@0061qwen.cc.cd</p>
            </td>
          </tr>
        </table>
      </td>
    </tr>
  </table>
</div>`;

  const text = [
    `${email} 您好,`,
    "",
    `感謝訂閱 ${siteName}!我們會不定期寄出:`,
    "- 新豆上架",
    "- 沖煮小筆記",
    "- 咖啡知識",
    "",
    `不知道從哪支豆子開始?做個口味測驗:${quizUrl}`,
    `逛逛商品:${shopUrl}`,
    "",
    unsubscribeUrl
      ? `不想再收到?取消訂閱:${unsubscribeUrl}`
      : "若不想再收到,直接回覆這封信告訴我們即可。",
    `—— ${siteName}`,
  ].join("\n");

  return { subject, html, text };
}
