import { describe, expect, it } from "vitest";
import {
  buildUnsubscribeUrl,
  signUnsubscribe,
  verifyUnsubscribe,
} from "../unsubscribe";

const SECRET = "x".repeat(32);

describe("取消訂閱簽章", () => {
  it("正確的簽章可驗證(不分大小寫)", async () => {
    const t = await signUnsubscribe(SECRET, "A@b.com");
    expect(await verifyUnsubscribe(SECRET, "a@b.com", t)).toBe(true);
  });
  it("換 email 或竄改 token 都會失敗", async () => {
    const t = await signUnsubscribe(SECRET, "a@b.com");
    expect(await verifyUnsubscribe(SECRET, "c@d.com", t)).toBe(false);
    expect(
      await verifyUnsubscribe(SECRET, "a@b.com", t.slice(0, -1) + "0"),
    ).toBe(false);
  });
  it("沒有金鑰或 token 一律失敗", async () => {
    expect(await verifyUnsubscribe("", "a@b.com", "abc")).toBe(false);
    expect(await verifyUnsubscribe(SECRET, "a@b.com", "")).toBe(false);
  });
  it("連結含 email 與 token", async () => {
    const u = await buildUnsubscribeUrl("https://x.test", SECRET, "a+b@c.com");
    expect(u).toContain("https://x.test/unsubscribe?e=a%2Bb%40c.com&t=");
  });
});
