import { describe, it, expect } from "vitest";
import { readFileSync } from "node:fs";

// wrangler.jsonc 允許註解與尾隨逗號;這裡只取出 kv_namespaces 的 binding 名稱
const raw = readFileSync("wrangler.jsonc", "utf8");
const block = raw.match(/"kv_namespaces"\s*:\s*\[([\s\S]*?)\]/)?.[1] ?? "";
const noComments = block.replace(/^\s*\/\/.*$/gm, "");
const bindings = [...noComments.matchAll(/"binding"\s*:\s*"([^"]+)"/g)].map(
  (m) => m[1],
);

describe("wrangler.jsonc KV 綁定", () => {
  it("有限流用的 RATE_LIMIT", () => {
    expect(bindings).toContain("RATE_LIMIT");
  });
  it("不可再使用 SESSION 這個名稱(建置後處理會把它刪掉,限流就會靜默失效)", () => {
    expect(bindings).not.toContain("SESSION");
  });
  it("程式碼不可再讀 env.SESSION", () => {
    const files = [
      "src/pages/api/admin/login.ts",
      "src/pages/api/admin/change-password.ts",
      "src/pages/api/contact.ts",
      "src/pages/api/newsletter/index.ts",
    ];
    for (const f of files) {
      expect(readFileSync(f, "utf8")).not.toMatch(/env\??\.SESSION\b(?!_)/);
    }
  });
});
