import { describe, it, expect, vi, afterEach } from "vitest";

// email.ts 會載入只有 Cloudflare 執行環境才有的模組,測試時換成假的
vi.mock("cloudflare:workers", () => ({ env: {} }));

import { sendEmail, sendEmailSafely, safe } from "../email";

const params = { to: "a@b.tw", subject: "s", html: "<p>x</p>" };

afterEach(() => vi.restoreAllMocks());

describe("sendEmailSafely", () => {
  it("沒有金鑰時不拋出,回傳 no_credentials", async () => {
    vi.spyOn(console, "warn").mockImplementation(() => {});
    vi.spyOn(console, "log").mockImplementation(() => {});
    const err = vi.spyOn(console, "error").mockImplementation(() => {});
    const r = await sendEmailSafely({}, params, "test");
    expect(r).toEqual({ ok: false, error: "no_credentials" });
    expect(err).toHaveBeenCalled(); // 失敗一定會留下錯誤紀錄
  });

  it("寄信 API 失敗時不拋出,並記錄狀態碼", async () => {
    const err = vi.spyOn(console, "error").mockImplementation(() => {});
    vi.stubGlobal(
      "fetch",
      vi.fn(async () => new Response("denied", { status: 403 })),
    );
    const r = await sendEmailSafely({ RESEND_API_KEY: "re_t" }, params, "test");
    expect(r).toEqual({ ok: false, error: "resend_403" });
    expect(err).toHaveBeenCalledWith(expect.stringContaining("resend_403"));
  });

  it("網路例外時不拋出", async () => {
    vi.spyOn(console, "error").mockImplementation(() => {});
    vi.stubGlobal(
      "fetch",
      vi.fn(async () => {
        throw new Error("boom");
      }),
    );
    const r = await sendEmailSafely({ RESEND_API_KEY: "re_t" }, params, "test");
    expect(r).toEqual({ ok: false, error: "exception" });
  });

  it("逾時會放棄等待,不卡住使用者", async () => {
    vi.spyOn(console, "error").mockImplementation(() => {});
    vi.stubGlobal(
      "fetch",
      vi.fn(() => new Promise(() => {})),
    );
    const r = await sendEmailSafely(
      { RESEND_API_KEY: "re_t" },
      params,
      "test",
      20,
    );
    expect(r).toEqual({ ok: false, error: "timeout" });
  });

  it("成功時回傳 ok", async () => {
    vi.stubGlobal(
      "fetch",
      vi.fn(
        async () =>
          new Response(JSON.stringify({ id: "m1" }), {
            status: 200,
          }),
      ),
    );
    const r = await sendEmailSafely({ RESEND_API_KEY: "re_t" }, params, "test");
    expect(r).toEqual({ ok: true, id: "m1" });
  });
});

describe("safe(跳脫)", () => {
  it("跳脫 HTML 特殊字元", () => {
    expect(safe('<img src=x onerror="a()">')).toBe(
      "&lt;img src=x onerror=&quot;a()&quot;&gt;",
    );
  });
});

describe("寄信來源選擇", () => {
  afterEach(() => vi.unstubAllGlobals());

  it("有 RESEND_API_KEY 就走 Resend", async () => {
    const urls: string[] = [];
    vi.stubGlobal(
      "fetch",
      vi.fn(async (url: string) => {
        urls.push(url);
        return new Response(JSON.stringify({ id: "r1" }), { status: 200 });
      }),
    );
    const r = await sendEmail(
      {
        RESEND_API_KEY: "re_k",
        EMAIL_FROM: "喝三杯咖啡 <hello@mycafe.de5.net>",
      },
      params,
    );
    expect(r).toEqual({ ok: true, id: "r1" });
    expect(urls).toEqual(["https://api.resend.com/emails"]);
  });

  it("沒有 EMAIL_FROM 時使用預設寄件人,回覆地址預設為店主信箱", async () => {
    const f = vi.fn(
      async () => new Response(JSON.stringify({ id: "r2" }), { status: 200 }),
    );
    vi.stubGlobal("fetch", f);
    await sendEmail({ RESEND_API_KEY: "re_k" }, params);
    const body = JSON.parse(
      String((f.mock.calls[0] as unknown as [string, RequestInit])[1].body),
    );
    expect(body.from).toContain("喝三杯咖啡");
    expect(body.reply_to).toBe("weider@0061qwen.cc.cd");
  });
});

describe("寄信來源選擇", () => {
  afterEach(() => vi.unstubAllGlobals());

  it("有 RESEND_API_KEY 就走 Resend", async () => {
    const urls: string[] = [];
    vi.stubGlobal(
      "fetch",
      vi.fn(async (url: string) => {
        urls.push(url);
        return new Response(JSON.stringify({ id: "r1" }), { status: 200 });
      }),
    );
    const r = await sendEmail({ RESEND_API_KEY: "re_x" }, params);
    expect(r).toEqual({ ok: true, id: "r1" });
    expect(urls).toEqual(["https://api.resend.com/emails"]);
  });

  it("使用 EMAIL_FROM 與預設回覆地址", async () => {
    const f = vi.fn(
      async () => new Response(JSON.stringify({ id: "r1" }), { status: 200 }),
    );
    vi.stubGlobal("fetch", f);
    await sendEmail(
      { RESEND_API_KEY: "re_x", EMAIL_FROM: "店 <shop@example.com>" },
      params,
    );
    const body = JSON.parse(
      String((f.mock.calls[0] as unknown as [string, RequestInit])[1].body),
    );
    expect(body.from).toBe("店 <shop@example.com>");
    expect(body.reply_to).toBe("weider@0061qwen.cc.cd");
  });
});
