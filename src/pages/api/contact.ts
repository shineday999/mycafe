import type { APIRoute } from "astro";
import { env } from "cloudflare:workers";
import { createRateLimiter } from "../../lib/rate-limit";
import { getDB, genId } from "../../lib/db";
import {
  sendEmailSafely,
  emailEnvFromContext,
  contactNotificationEmail,
} from "../../lib/email";

// 防濫用:同一個 IP 每小時最多 5 則留言(留言會觸發寄信通知)
const limiter = createRateLimiter({
  prefix: "contact-rl",
  maxAttempts: 5,
  windowMs: 60 * 60 * 1000,
  lockoutMs: 60 * 60 * 1000,
});

export const POST: APIRoute = async (ctx) => {
  const ip = ctx.request.headers.get("CF-Connecting-IP") ?? "unknown";
  const gate = await limiter.check(env?.RATE_LIMIT, ip);
  if (!gate.allowed) {
    return new Response("Too many requests", {
      status: 429,
      headers: { "Retry-After": String(gate.retryAfter ?? 3600) },
    });
  }

  const form = await ctx.request.formData();
  const name = String(form.get("name") ?? "");
  const email = String(form.get("email") ?? "");
  const phone = String(form.get("phone") ?? "") || null;
  const subject = String(form.get("subject") ?? "") || null;
  const message = String(form.get("message") ?? "");

  if (!name || !email || !message) {
    return new Response("Missing required fields", { status: 400 });
  }

  if (message.length > 5000) {
    return new Response("Message too long", { status: 400 });
  }
  if (!email.includes("@") || email.length > 254) {
    return new Response("Invalid email", { status: 400 });
  }

  // 每次有效的送出都計次
  await limiter.recordFailure(env?.RATE_LIMIT, ip);

  const db = getDB();
  const id = genId("inq");
  await db
    .prepare(
      "INSERT INTO inquiries (id, name, email, phone, subject, message, locale, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?)",
    )
    .bind(
      id,
      name,
      email,
      phone,
      subject,
      message,
      ctx.locals.locale,
      Math.floor(Date.now() / 1000),
    )
    .run();

  // 寄通知給管理員。留言已先存進資料庫,所以寄信失敗也不會遺失(後台「留言」頁可看到)
  const template = contactNotificationEmail(name, email, message);
  await sendEmailSafely(
    emailEnvFromContext(),
    {
      to: "weider@0061qwen.cc.cd",
      subject: template.subject,
      html: template.html,
      text: template.text,
      replyTo: email,
    },
    "contact notification",
  );

  return ctx.redirect("/contact?ok=1", 303);
};
