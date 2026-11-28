import { describe, it, expect, vi, afterEach } from "vitest";
import { cleanHeader, isEmail, isValidFrom, sendViaResend } from "../resend";

const ENV = { RESEND_API_KEY: "re_testkey123" };
const MSG = {
  from: "喝三杯咖啡 <weider@0061qwen.cc.cd>",
  to: "buyer@example.com",
  subject: "預訂單確認 #123",
  html: "<p>感謝您的預訂</p>",
  text: "感謝您的預訂",
  replyTo: "weider@0061qwen.cc.cd",
};
const ok = () => new Response(JSON.stringify({ id: "re-1" }), { status: 200 });

afterEach(() => {
  vi.unstubAllGlobals();
  vi.restoreAllMocks();
});

describe("驗證與清理", () => {
  it("信箱格式", () => {
    expect(isEmail("a@b.tw")).toBe(true);
    for (const bad of [
      "a@b.tw\r\nBcc: x@y.z",
      "a@b.tw,c@d.tw",
      "<a@b.tw>",
      "a b@c.tw",
      "a@b",
    ])
      expect(isEmail(bad)).toBe(false);
  });
  it("寄件人可為「名稱 <信箱>」或純信箱", () => {
    expect(isValidFrom("喝三杯咖啡 <a@b.tw>")).toBe(true);
    expect(isValidFrom("a@b.tw")).toBe(true);
    expect(isValidFrom("喝三杯咖啡 <not-an-email>")).toBe(false);
    expect(isValidFrom("")).toBe(false);
  });
  it("cleanHeader 移除換行", () => {
    expect(cleanHeader("a\r\nBcc: x@y.z")).toBe("a Bcc: x@y.z");
  });
});

describe("sendViaResend", () => {
  it("沒有金鑰:不發出請求", async () => {
    const f = vi.fn();
    vi.stubGlobal("fetch", f);
    expect(await sendViaResend({}, MSG)).toEqual({
      ok: false,
      error: "no_credentials",
    });
    expect(await sendViaResend({ RESEND_API_KEY: "  " }, MSG)).toEqual({
      ok: false,
      error: "no_credentials",
    });
    expect(f).not.toHaveBeenCalled();
  });

  it("送出正確的 Resend 請求(網址、驗證、欄位)", async () => {
    const f = vi.fn(async () => ok());
    vi.stubGlobal("fetch", f);
    const r = await sendViaResend({ RESEND_API_KEY: " re_testkey123\n" }, MSG);
    expect(r).toEqual({ ok: true, id: "re-1" });
    const [url, init] = f.mock.calls[0] as unknown as [string, RequestInit];
    expect(url).toBe("https://api.resend.com/emails");
    expect(init.method).toBe("POST");
    expect((init.headers as Record<string, string>).Authorization).toBe(
      "Bearer re_testkey123",
    );
    expect(JSON.parse(String(init.body))).toEqual({
      from: "喝三杯咖啡 <weider@0061qwen.cc.cd>",
      to: ["buyer@example.com"],
      subject: "預訂單確認 #123",
      html: "<p>感謝您的預訂</p>",
      text: "感謝您的預訂",
      reply_to: "weider@0061qwen.cc.cd",
    });
  });

  it("沒有純文字或回覆地址時省略該欄位", async () => {
    const f = vi.fn(async () => ok());
    vi.stubGlobal("fetch", f);
    const { text: _t, replyTo: _r, ...rest } = MSG;
    void _t;
    void _r;
    await sendViaResend(ENV, rest);
    const body = JSON.parse(
      String((f.mock.calls[0] as unknown as [string, RequestInit])[1].body),
    );
    expect(body).not.toHaveProperty("text");
    expect(body).not.toHaveProperty("reply_to");
  });

  it("標頭注入:主旨夾帶換行會被清掉;不合法的回覆地址被略過", async () => {
    const f = vi.fn(async () => ok());
    vi.stubGlobal("fetch", f);
    await sendViaResend(ENV, {
      ...MSG,
      subject: "新聯絡表單:王\r\nBcc: attacker@evil.com",
      replyTo: "x@y.z\r\nBcc: a@b.c",
    });
    const body = JSON.parse(
      String((f.mock.calls[0] as unknown as [string, RequestInit])[1].body),
    );
    expect(body.subject).not.toMatch(/[\r\n]/);
    expect(body).not.toHaveProperty("reply_to");
  });

  it("收件人或寄件人不合法:不發出請求", async () => {
    const f = vi.fn();
    vi.stubGlobal("fetch", f);
    expect(await sendViaResend(ENV, { ...MSG, to: "bad" })).toEqual({
      ok: false,
      error: "invalid_to",
    });
    expect(await sendViaResend(ENV, { ...MSG, from: "名稱 <bad>" })).toEqual({
      ok: false,
      error: "invalid_from",
    });
    expect(f).not.toHaveBeenCalled();
  });

  it("網域未驗證(403)等錯誤:回傳狀態碼並記錄說明,但不記錄金鑰", async () => {
    const log = vi.spyOn(console, "error").mockImplementation(() => {});
    vi.stubGlobal(
      "fetch",
      vi.fn(
        async () =>
          new Response(
            JSON.stringify({
              name: "validation_error",
              message: "The domain is not verified",
            }),
            { status: 403 },
          ),
      ),
    );
    expect(await sendViaResend(ENV, MSG)).toEqual({
      ok: false,
      error: "resend_403",
    });
    const logged = JSON.stringify(log.mock.calls);
    expect(logged).toContain("not verified");
    expect(logged).not.toContain("re_testkey123");
  });

  it("429 會依 retry-after 等待後重試一次", async () => {
    let n = 0;
    const f = vi.fn(async () => {
      n++;
      return n === 1
        ? new Response("{}", { status: 429, headers: { "retry-after": "0" } })
        : ok();
    });
    vi.stubGlobal("fetch", f);
    expect(await sendViaResend(ENV, MSG)).toEqual({ ok: true, id: "re-1" });
    expect(f).toHaveBeenCalledTimes(2);
  });

  it("連續 429 只重試一次就放棄", async () => {
    vi.spyOn(console, "error").mockImplementation(() => {});
    const f = vi.fn(
      async () =>
        new Response("{}", { status: 429, headers: { "retry-after": "0" } }),
    );
    vi.stubGlobal("fetch", f);
    expect(await sendViaResend(ENV, MSG)).toEqual({
      ok: false,
      error: "resend_429",
    });
    expect(f).toHaveBeenCalledTimes(2);
  });
});
