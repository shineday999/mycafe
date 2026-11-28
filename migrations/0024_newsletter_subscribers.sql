-- 電子報訂閱者。
-- 先前這張表沒有 migration(只存在於手動建立的資料庫),新環境的訂閱會直接失敗。
-- email 必須 UNIQUE:API 以 INSERT OR IGNORE 去重,沒有唯一約束就會重複寫入、重複寄歡迎信。
-- 全部用 IF NOT EXISTS,已手動建過表的環境重跑也安全。
CREATE TABLE IF NOT EXISTS newsletter_subscribers (
  id TEXT PRIMARY KEY,
  email TEXT NOT NULL UNIQUE,
  locale TEXT NOT NULL DEFAULT 'zh-Hant',
  status TEXT NOT NULL DEFAULT 'active',
  source TEXT,
  welcome_sent_at INTEGER,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
);
CREATE UNIQUE INDEX IF NOT EXISTS idx_newsletter_email
  ON newsletter_subscribers (email);
CREATE INDEX IF NOT EXISTS idx_newsletter_pending_welcome
  ON newsletter_subscribers (status, welcome_sent_at);
