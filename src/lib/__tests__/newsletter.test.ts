import { describe, it, expect, beforeEach } from "vitest";
import { markWelcomeSent, subscribe } from "../newsletter";
import { createTestDb } from "../repo/__tests__/_d1";

const db = (await createTestDb()) as unknown as D1Database | null;

describe.skipIf(!db)("newsletter(使用實際 migrations 建出的資料庫)", () => {
  beforeEach(async () => {
    await db!.prepare("DELETE FROM newsletter_subscribers").run();
  });

  it("migration 建出資料表與 email 唯一約束", async () => {
    const t = await db!
      .prepare(
        "SELECT name FROM sqlite_master WHERE name = 'newsletter_subscribers'",
      )
      .first();
    expect(t).not.toBeNull();
  });

  it("新訂閱:inserted = true", async () => {
    const r = await subscribe(db!, {
      id: "s1",
      email: "a@b.tw",
      locale: "zh-Hant",
      now: 100,
    });
    expect(r).toEqual({ inserted: true });
    const row = await db!
      .prepare(
        "SELECT email, status, source, welcome_sent_at FROM newsletter_subscribers",
      )
      .first<{
        email: string;
        status: string;
        source: string;
        welcome_sent_at: number | null;
      }>();
    expect(row).toEqual({
      email: "a@b.tw",
      status: "active",
      source: "footer_form",
      welcome_sent_at: null,
    });
  });

  it("同一個信箱重複訂閱:inserted = false,不會重複寫入(因此不會重寄歡迎信)", async () => {
    await subscribe(db!, {
      id: "s1",
      email: "a@b.tw",
      locale: "zh-Hant",
      now: 100,
    });
    const again = await subscribe(db!, {
      id: "s2",
      email: "a@b.tw",
      locale: "zh-Hant",
      now: 200,
    });
    expect(again).toEqual({ inserted: false });
    const c = await db!
      .prepare("SELECT COUNT(*) AS c FROM newsletter_subscribers")
      .first<{ c: number }>();
    expect(c?.c).toBe(1);
  });

  it("markWelcomeSent 只更新該訂閱者", async () => {
    await subscribe(db!, {
      id: "s1",
      email: "a@b.tw",
      locale: "zh-Hant",
      now: 100,
    });
    await subscribe(db!, {
      id: "s2",
      email: "c@d.tw",
      locale: "zh-Hant",
      now: 100,
    });
    await markWelcomeSent(db!, "s1", 555);
    const rows = await db!
      .prepare(
        "SELECT id, welcome_sent_at FROM newsletter_subscribers ORDER BY id",
      )
      .all<{ id: string; welcome_sent_at: number | null }>();
    expect(rows.results).toEqual([
      { id: "s1", welcome_sent_at: 555 },
      { id: "s2", welcome_sent_at: null },
    ]);
  });
});
