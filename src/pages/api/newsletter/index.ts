import type { APIRoute } from "astro";
import { env } from "cloudflare:workers";
import { getDB, genId } from "../../../lib/db";
import {
  emailEnvFromContext,
  sendEmailSafely,
  welcomeNewsletterEmail,
} from "../../../lib/email";
import { markWelcomeSent, subscribe } from "../../../lib/newsletter";
import { createRateLimiter } from "../../../lib/rate-limit";

const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const ALLOWED_LOCALES = new Set(["zh-Hant"]);

// 防濫用:這個表單會「對任意信箱寄信」,必須限流,否則可被拿來對陌生人狂寄信、
// 耗盡寄信額度並傷害寄件網域信譽。同一個 IP 每小時最多 5 次。
const limiter = createRateLimiter({
  prefix: "newsletter-rl",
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
  const email = String(form.get("email") ?? "")
    .trim()
    .toLowerCase();
  const localeRaw = String(
    form.get("locale") ?? ctx.locals.locale ?? "zh-Hant",
  );
  const locale = ALLOWED_LOCALES.has(localeRaw) ? localeRaw : "zh-Hant";

  if (!EMAIL_RE.test(email) || email.length > 254) {
    return new Response("Invalid email", { status: 400 });
  }

  // 每次有效的嘗試都計次(不只是失敗)
  await limiter.recordFailure(env?.RATE_LIMIT, ip);

  const db = getDB();
  const id = genId("sub");
  let inserted = false;
  try {
    ({ inserted } = await subscribe(db, {
      id,
      email,
      locale,
      now: Math.floor(Date.now() / 1000),
    }));
  } catch (e) {
    console.error("[newsletter] insert failed", e);
    return new Response("DB error", { status: 500 });
  }

  // 只有「新訂閱」才即時寄歡迎信;寄成功才記錄 welcome_sent_at(失敗不影響訂閱)
  if (inserted) {
    const siteName =
      ctx.locals.siteSettings?.siteName?.[locale] ??
      ctx.locals.siteSettings?.siteName?.["zh-Hant"] ??
      "喝三杯咖啡";
    const t = welcomeNewsletterEmail(email, locale, siteName);
    const r = await sendEmailSafely(
      emailEnvFromContext(),
      { to: email, subject: t.subject, html: t.html, text: t.text },
      "newsletter welcome",
    );
    if (r.ok) {
      try {
        await markWelcomeSent(db, id, Math.floor(Date.now() / 1000));
      } catch (e) {
        console.error("[newsletter] mark welcome_sent_at failed", e);
      }
    }
  }

  // 303 redirect 回首頁帶 subscribed=1 → Footer 顯示成功訊息
  return ctx.redirect("/?subscribed=1", 303);
};
