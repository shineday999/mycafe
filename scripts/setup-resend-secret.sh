#!/usr/bin/env bash
# 設定本站(Cloudflare Pages 專案 mycafe)的 Resend 寄信金鑰。
# 做法:先用金鑰實際寄一封測試信,成功才存成 Pages 密鑰;金鑰用隱藏輸入,不會顯示、
# 不會出現在指令參數(行程列表)或 shell 歷史中。
# 用法:  bash scripts/setup-resend-secret.sh
set -euo pipefail

PROJECT=mycafe
# 寄件網域必須已在 Resend 驗證(與 wrangler.jsonc 的 EMAIL_FROM 相同網域)
FROM='喝三杯咖啡 <weider@0061qwen.cc.cd>'
TO='weider@0061qwen.cc.cd'

cd "$(dirname "$0")/.."
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# 1) 確認目前登入的 Cloudflare 帳號擁有本專案(帳號對不上時,後面的指令會寫到錯的地方)
pnpm exec wrangler pages project list >"$TMP/projects.txt" 2>&1 || true
if ! grep -qw "$PROJECT" "$TMP/projects.txt"; then
  echo "✗ 找不到 Pages 專案「$PROJECT」。目前登入的 Cloudflare 帳號沒有它。" >&2
  echo "  請改用擁有此專案的帳號登入:pnpm exec wrangler logout && pnpm exec wrangler login" >&2
  exit 1
fi

# 2) 已經設定過就不要覆蓋(要更換請先到 Cloudflare 後台刪除舊的)
pnpm exec wrangler pages secret list --project-name="$PROJECT" >"$TMP/secrets.txt" 2>&1 || true
if grep -q "RESEND_API_KEY" "$TMP/secrets.txt"; then
  echo "✓ $PROJECT 已經有 RESEND_API_KEY,不重複設定。"
  echo "  要更換金鑰:先在 Cloudflare 後台 Pages → $PROJECT → 設定 → 變數與密鑰 刪除舊的,再重跑本腳本。"
  exit 0
fi

# 3) 輸入金鑰(隱藏)。請到 https://resend.com/api-keys 為本站「另外建立」一把,
#    權限選 Sending access,不要重複使用其他網站的金鑰。
read -rsp "Resend API Key(re_...): " KEY
echo
KEY="$(printf '%s' "$KEY" | tr -d '[:space:]')"
case "$KEY" in
  re_*) ;;
  *) echo "✗ 這不像 Resend 金鑰(應以 re_ 開頭)" >&2; exit 1 ;;
esac

# 4) 實際寄一封測試信;-H @<(...) 讓金鑰不出現在指令參數裡
CODE="$(curl -sS -o "$TMP/resend.json" -w '%{http_code}' https://api.resend.com/emails \
  -H @<(printf 'Authorization: Bearer %s' "$KEY") \
  -H 'Content-Type: application/json' \
  -d "{\"from\":\"$FROM\",\"to\":[\"$TO\"],\"subject\":\"mycafe 寄信測試\",\"text\":\"這封是 setup-resend-secret.sh 的寄信測試。\"}")"
if [ "$CODE" != "200" ]; then
  echo "✗ Resend 測試寄信失敗(HTTP $CODE):" >&2
  cat "$TMP/resend.json" >&2
  echo >&2
  echo "  常見原因:403 = 寄件網域尚未在 Resend 驗證;401 = 金鑰錯誤。沒有寫入任何設定。" >&2
  exit 1
fi
echo "✓ Resend 測試寄信成功(請確認 $TO 收得到)"

# 5) 存成 Pages 密鑰
printf '%s' "$KEY" | pnpm exec wrangler pages secret put RESEND_API_KEY --project-name="$PROJECT"
echo "✓ 已設定 RESEND_API_KEY。密鑰只對新的部署生效,請重新部署一次(或推一個 commit)。"
