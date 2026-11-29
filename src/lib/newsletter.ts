// 電子報訂閱(不依賴 cloudflare:workers,方便測試)

export interface SubscribeInput {
  id: string;
  email: string;
  locale: string;
  source?: string;
  /** 秒(Unix time) */
  now: number;
}

/**
 * 新增訂閱者。同一個 email 只會有一筆(INSERT OR IGNORE + UNIQUE)。
 * inserted = true 代表這是「新訂閱」,才需要寄歡迎信;重複訂閱回傳 false,不會重寄。
 */
export async function subscribe(
  db: D1Database,
  input: SubscribeInput,
): Promise<{ inserted: boolean }> {
  const r = await db
    .prepare(
      "INSERT OR IGNORE INTO newsletter_subscribers (id, email, locale, status, source, created_at, updated_at) VALUES (?, ?, ?, 'active', ?, ?, ?)",
    )
    .bind(
      input.id,
      input.email,
      input.locale,
      input.source ?? "footer_form",
      input.now,
      input.now,
    )
    .run();
  return { inserted: (r.meta?.changes ?? 0) > 0 };
}

/** 歡迎信寄成功後才標記;寄失敗就保持 NULL,日後可補寄 */
export async function markWelcomeSent(
  db: D1Database,
  id: string,
  now: number,
): Promise<void> {
  await db
    .prepare(
      "UPDATE newsletter_subscribers SET welcome_sent_at = ? WHERE id = ?",
    )
    .bind(now, id)
    .run();
}

/** 取消訂閱;回傳是否真的有改到(已取消過則為 false) */
export async function unsubscribe(
  db: D1Database,
  email: string,
  now: number,
): Promise<boolean> {
  const r = await db
    .prepare(
      "UPDATE newsletter_subscribers SET status = 'unsubscribed', updated_at = ? WHERE email = ? AND status != 'unsubscribed'",
    )
    .bind(now, email)
    .run();
  return (r.meta?.changes ?? 0) > 0;
}

/** 曾取消的人重新訂閱:改回 active 並回傳 id(需要重寄歡迎信);沒有則回傳 null */
export async function reactivate(
  db: D1Database,
  email: string,
  now: number,
): Promise<string | null> {
  const row = await db
    .prepare(
      "SELECT id FROM newsletter_subscribers WHERE email = ? AND status = 'unsubscribed'",
    )
    .bind(email)
    .first<{ id: string }>();
  if (!row) return null;
  await db
    .prepare(
      "UPDATE newsletter_subscribers SET status = 'active', updated_at = ?, welcome_sent_at = NULL WHERE id = ?",
    )
    .bind(now, row.id)
    .run();
  return row.id;
}
