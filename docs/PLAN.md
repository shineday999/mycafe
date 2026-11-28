# MyCafe — 專案計畫與進度看板

**網站:** https://mycafe.de5.net(DNS 由 Cloudflare 管理)
**主題:** 精品咖啡 — 知識(產地、處理法、烘焙、沖煮)+ 產品(咖啡豆、器具)
**來源:** 技術骨架複製自另一個私有專案,再完整改造品牌。

## 語言規則

**所有溝通、文件、commit 說明一律使用繁體中文(TC)。** 程式碼與指令維持英文。

## 鐵則

1. 本 repo 與原專案**沒有任何 git 關聯**(無共同歷史、無 remote、非 fork)。
2. **絕對不可**修改、推送或部署到原 repo / 原網站 / 原 Cloudflare 資源。
3. **絕對不可**沿用原專案的 D1 / R2 / KV ID、Pages 專案名稱、網域、Email 或 API 金鑰。
4. **公開**(public repo / 正式上線)前,`bash scripts/check-no-original-refs.sh` 必須顯示 `CLEAN`。第一次推到 **Private** repo 作為協作基地可以例外(目前尚有舊品牌字樣,待 S07、S12 清除)。

## 同事使用方式

- 只認領**一個** ⬜ 步驟,改成 🟨 並寫上姓名與日期,完成後改 ✅ 並在「紀錄」補一行。
- 步驟刻意切小(約 15–60 分鐘),一個 commit 只做一個步驟。
- commit 格式(專案有 commitlint 檢查,不符會被擋):`類型(步驟): 說明`,類型限 feat/fix/docs/chore/refactor/perf/test/build/ci/style,例如 `feat(S07): 重寫繁體中文首頁與導覽`
- 狀態:⬜ 待辦 · 🟨 進行中 · ✅ 完成 · 🟥 卡住(寫明原因)
- 標籤:🤖 任何人可做的程式/內容工作 · 👤 需要網站擁有者(帳號、密碼、決策)

## 已確認的決策(擁有者 2026-11-21)

| #   | 項目                | 決定                                         |
| --- | ------------------- | -------------------------------------------- |
| D1  | 品牌名稱            | **喝三杯咖啡**                               |
| D2  | 語言                | **保留 4 語言(繁中、英、馬來、印尼)**        |
| D3  | 購買方式            | **保留預訂制**;未來會串接物流,讓用戶直接下單 |
| D4  | 聯絡信箱            | **weider@0061qwen.cc.cd**(暫定)              |
| D5  | 新 GitHub repo 名稱 | **mycafe**                                   |

## 仍待擁有者提供

- 新品牌的社群帳號(小紅書/IG/LINE 等);目前聯絡頁已自動隱藏空欄位。
- 咖啡產品照片(自有或有授權)。
- 品牌 LOGO / favicon / 192、512 圖示(目前仍是舊品牌圖,見 S13)。

## 步驟

### A 階段 — 隔離與安全

| ID  | 標籤 | 步驟                                                                                  | 狀態 | 負責人 |
| --- | ---- | ------------------------------------------------------------------------------------- | ---- | ------ |
| S00 | 🤖   | 建立隔離副本、全新 `git init`、無 remote                                              | ✅   | Claude |
| S01 | 🤖   | wrangler.jsonc ID 換成佔位符;修正 deploy.yml、launch.json、lighthouserc、package.json | ✅   | Claude |
| S02 | 🤖   | 刪除舊品牌文件/報告(含舊 ID 與 Email)                                                 | ✅   | Claude |
| S03 | 🤖   | 完成原專案檢查腳本、改寫 LICENSE 與 README                                            | ✅   | Claude |

### B 階段 — 程式碼層改造(尚不寫文案)

| ID   | 標籤  | 步驟                                                                                                                                                                                                                                                              | 狀態 | 負責人 |
| ---- | ----- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---- | ------ |
| S04  | 🤖    | 取代寫死的 Email;歡迎信改寫;移除舊品牌小紅書/微信欄位(`social.ts`、`contact.astro`)                                                                                                                                                                               | ✅   | Claude |
| S05  | 🤖    | Cookie/快取/網址/站名改為新品牌(`Layout`、`sw.js`、`robots`、`offline`、`manifest` 等)                                                                                                                                                                            | ✅   | Claude |
| S05b | 🤖    | 語系改為只有繁體中文:`zh-Hans`→`zh-Hant`;移除 en/ms-MY/id-ID 語系檔與程式分支;刪除語言切換器與未使用的翻譯元件/API;`/zh-Hant/*` 301 轉到無前綴網址;後台新增商品不再要求英文說明(英文名稱保留,僅用於產生網址)                                                      | ✅   | Claude |
| S05c | 🤖/👤 | **幣別改為新台幣 TWD**(需先確認 D6)。目前價格以人民幣 CNY 為基準(`lib/format.ts`、`lib/rates.ts`、`exchange_rates.per_cny`、`product_prices` 的 CNY 列、後台「售價(人民幣)」字樣、`schemas/product.ts`)。評估是否直接把基準幣別換成 TWD、移除匯率換算與匯率後台頁 | ✅   |        |
| S05d | 🤖    | 後台介面文字簡體→繁體(後台頁面與 API 錯誤訊息寫死為簡體,非語系檔;可用 OpenCC 轉換後人工校對)。含 `admin/**`、`lib/admin-products.ts`、`lib/auth.ts` 等                                                                                                            | ✅   |        |
| S06  | 🤖    | 路由與分類改名:amber→`beans`、incense→`brewing`、materials→`origins`、craft→`roasting`;問答改為 `quiz/brew-method`、`quiz/taste`;更新 `categories.ts`、`category-kind.ts`、`quiz.ts`、`MobileNav` 等                                                              | ✅   | Claude |

### C 階段 — 內容(一步一種語言)

| ID   | 標籤 | 步驟                                                                                                                                   | 狀態 | 負責人 |
| ---- | ---- | -------------------------------------------------------------------------------------------------------------------------------------- | ---- | ------ |
| S07  | 🤖   | 重寫 `zh-Hant.json`(咖啡內容;需先完成 S05b,並處理 `site_name`、`hero_title`、`faq_a2_a`、後台 `brand` 等舊品牌鍵)                      | ✅   |        |
| S10  | 🤖   | 品牌頁:story、beans、brewing、origins、roasting、vision、more、about                                                                   | ✅   | Claude |
| S11  | 🤖   | 知識文章種子(產地、水洗 vs 日曬、研磨度、V60、義式、保存)                                                                              | ✅   |        |
| S12  | 🤖   | 資料庫種子:新 `scripts/seed*.sql`、商品 FAQ、migrations 0007/0009/0011/0014 的站名與分類                                               | ✅   |        |
| S13  | 🤖   | 更換 `public/images/**`(舊圖屬舊品牌),僅用自有或有授權的照片                                                                           | ⬜   |        |
| S13b | 🤖   | 配色/設計 token 由「森林綠」改為咖啡色系(`tailwind.config.cjs`、`global.css`,class 名稱 `forest-*` 可保留或改名);重新製作 favicon/圖示 | ✅   |        |
| S14  | 🤖   | SEO:sitemap、`llms.txt`、`llms-full.txt`、結構化資料                                                                                   | ✅   | Claude |
| S26  | 🤖   | 重新啟用 en / ms-MY / id-ID:語言檔(本機模型翻譯,**待母語者校對**)、語言切換器、`/<lang>/...` 路由、幣別對應                            | ✅   | Claude |

### D 階段 — 驗證

| ID  | 標籤 | 步驟                                                             | 狀態 | 負責人 |
| --- | ---- | ---------------------------------------------------------------- | ---- | ------ |
| S15 | 🤖   | `pnpm install && pnpm check && pnpm test && pnpm build` 全部通過 | ✅   |        |
| S16 | 🤖   | 檢查腳本顯示 `CLEAN`;搜尋「琥珀/香品/牛马」殘留 = 0              | ✅   |        |

### E 階段 — 上線(需擁有者)

| ID  | 標籤  | 步驟                                                                                                                                                                                                                                                         | 狀態 | 負責人 |
| --- | ----- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ---- | ------ |
| S17 | 👤    | 建立**全新空白 Public** GitHub repo `mycafe`(不要勾 README/.gitignore/授權檔)。若要讓 Claude 代為推送:建立 **Fine-grained token,Repository access 只選 mycafe**,權限 Contents: Read and write,效期 7 天,用完撤銷。**不要用能存取原專案的 token**(違反鐵則 2) | ✅   |        |
| S18 | 👤/🤖 | 推送:`git remote add origin https://github.com/shineday999/mycafe.git` → `git push -u origin main`(Claude 沙盒無 GitHub 憑證,擁有者在本機執行即可)                                                                                                           | ✅   |        |
| S19 | 👤    | Cloudflare 建立新 D1 `mycafe`、R2 `mycafe-images`、2 個 KV;ID 填入 `wrangler.jsonc`                                                                                                                                                                          | ✅   |        |
| S20 | 👤    | 套用 migrations:`npx wrangler d1 migrations apply mycafe --remote`,再匯入種子                                                                                                                                                                                | ✅   |        |
| S21 | 👤    | Cloudflare Pages 建立新專案 `mycafe` 連接新 repo;GitHub secrets 設定**新的**受限權限 API Token                                                                                                                                                               | ✅   |        |
| S22 | 👤    | Pages → 自訂網域 → 新增 `mycafe.de5.net`(自動建立 CNAME → `mycafe.pages.dev`)                                                                                                                                                                                | ✅   |        |
| S23 | 👤    | 建立管理員帳號與金鑰(管理密碼、JWT secret、Resend key),全部用新值                                                                                                                                                                                            | ✅   |        |
| S25 | 🤖    | 【未來】物流串接與直接下單(取代預訂制):先調查物流商 API、金流、運費規則,另開計畫                                                                                                                                                                             | ⬜   |        |
| S24 | 🤖/👤 | 手機/桌面最終 QA:表單、後台登入、Email                                                                                                                                                                                                                       | ⬜   |        |

### F 階段 — 品牌重塑與 SEO / GEO / AEO(擁有者 2026-11-26 要求)

目標:形象專業但親民,一般大眾容易接受;用詞白話、具體、可被搜尋引擎與 AI 引用。**每完成一步,務必更新本表與「紀錄」。**

| ID   | 標籤  | 步驟                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             | 狀態 | 負責人 |
| ---- | ----- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ---- | ------ |
| S28  | 🤖    | 舊資料盤點與清理:程式碼、種子檔、資料庫(商品 FAQ、文章 FAQ、橫幅、設定)、公開檔案中的琥珀/香品/森林/OxHorse 等字樣;新增 migration。進度 2026-11-26:已刪除舊種子檔、清除 DB quiz_rules、程式內舊分類改名碼與 SVG 舊名;待辦:歡迎信腳本、舊圖片檔名(見 S13)                                                                                                                                                                                                                                         | ✅   | Claude |
| S29  | 🤖    | 品牌定位與用詞重寫:重寫 `zh-Hant.json` 全部前台文字(導覽、首頁、品牌頁、聯絡、結帳、錯誤頁、頁尾),專業、白話、少文青腔;並把語言檔鍵名 amber / incense / materials / craft 改為 beans / brewing / origins / roasting                                                                                                                                                                                                                                                                              | ✅   | Claude |
| S30  | 🤖    | 依新用詞重新翻譯 en / ms-MY / id-ID(母語者校對另記)                                                                                                                                                                                                                                                                                                                                                                                                                                              | ✅   | Claude |
| S31  | 🤖    | 新增 `/faq` 問答中心:分主題 20–30 題,答案先給結論再補充,附 FAQPage JSON-LD,各語言                                                                                                                                                                                                                                                                                                                                                                                                                | ✅   | Claude |
| S32  | 🤖    | 知識文章擴充(接 S11):每篇有摘要、FAQ、更新日期、Article JSON-LD;主題含產地、處理法、烘焙度、研磨、沖煮、保存、器具選購                                                                                                                                                                                                                                                                                                                                                                           | ✅   | Claude |
| S33  | 🤖    | 商品頁:FAQ、Product / Offer 結構化資料、麵包屑、Organization 資訊(不得捏造評價或評分)                                                                                                                                                                                                                                                                                                                                                                                                            | ✅   | Claude |
| S34  | 🤖    | GEO / AEO 收尾:llms.txt、答案式標題與摘要段、hreflang 與結構化資料驗證                                                                                                                                                                                                                                                                                                                                                                                                                           | ✅   | Claude |
| S35  | 👤    | 擁有者提供:社群帳號網址(Instagram 等)與門市/聯絡資訊,用於頁尾連結與 Organization sameAs(目前頁尾社群連結是通用網址、小紅書連結為空)                                                                                                                                                                                                                                                                                                                                                              | ⬜   |        |
| S36  | 🤖/👤 | **網站分析(GTM + GA4)**:程式已完成(`src/lib/analytics.ts`、`components/Analytics.astro`)。**目前採用直接 GA4**(`GA_MEASUREMENT_ID` 已填本站專屬 ID,`GTM_CONTAINER_ID` 留空,部署後立即收資料);要改走 GTM 時把 `GTM_CONTAINER_ID` 填 `GTM-WMBGGQ8J` 並完成 GTM 後台設定。事件:`view_item`、`add_to_cart`、`begin_checkout`、`generate_lead`(預訂送出 / 聯絡表單)、`newsletter_subscribe`、`quiz_complete`;後台與 API 不追蹤;尊重 DNT / GPC。**待擁有者:GA4 後台的關鍵事件與自訂維度設定(見 C 區)** | 🟨   | Claude |
| S36b | 🤖    | 隱私權政策頁(說明 GA 與 Cookie、DNT/GPC、聯絡方式)+ 頁尾連結 + 四語言;評估是否需要同意橫幅(台灣個資法、馬來西亞 PDPA、印尼 PDP 法)                                                                                                                                                                                                                                                                                                                                                               | ⬜   |        |
| S37  | 🤖/👤 | **聯絡表單與寄信可靠化**:(1) 聯絡頁送出後顯示成功訊息(原本完全沒顯示,使用者以為沒送出);(2) 寄信改為等待結果(最多 8 秒)並記錄失敗,不再用 `void` 背景送出(回應送出後可能被中斷);(3) 訂單的管理員通知信跳脫顧客輸入(原本直接塞進 HTML);(4) 新增後台「內容 > 留言」頁,可看留言、回信、標記已處理。程式已完成。**寄信改用 Resend(見 S38),S37 的 Cloudflare 寄信設定僅作備援**                                                                                                                         | 🟨   | Claude |
| S38  | 🤖/👤 | **Resend 寄信**:Worker 直接呼叫 Resend HTTPS API(基本串接由協作者先提交,見 `feat: 寄信改用 Resend`)。本步補強 `src/lib/resend.ts`:驗證收件人/寄件人、清除標頭換行(防標頭注入)、429(每秒 2 次上限)自動重試一次、錯誤只記說明不記金鑰、金鑰自動去空白;並修正 `main` 上已壞掉的型別檢查與寄信測試。**待擁有者:確認線上已設定 `RESEND_API_KEY`(可用 `scripts/setup-resend-secret.sh`,已設定會自動略過)並重新部署**                                                                                   | 🟨   | Claude |
| S38b | 🤖/👤 | **電子報即時歡迎信 + 補上資料表**:`newsletter_subscribers` 先前**沒有 migration**(新環境訂閱會 500),新增 `0024_newsletter_subscribers.sql`(email UNIQUE,否則「重複訂閱不重寄」不成立);新訂閱即時寄歡迎信,寄成功才寫 `welcome_sent_at`;訂閱邏輯抽成 `lib/newsletter.ts` 並有測試。**待擁有者在線上資料庫套用 migration**                                                                                                                                                                          | 🟨   | Claude |
| S38c | 🤖    | 電子報退訂:歡迎信與日後的電子報加上退訂連結與 `unsubscribed` 狀態;之後 `scripts/send-newsletter-welcome.mjs`(舊的 SMTP 批次寄信)已不需要,可刪除                                                                                                                                                                                                                                                                                                                                                  | ⬜   |        |
| S39  | 🤖    | **修復限流從未生效**:建置後處理會刪除所有名為 `SESSION` 的 KV 綁定,而限流用的正是 `SESSION`,所以 `env.SESSION` 一直是空的,**後台登入、改密碼限流自上線以來都沒作用**(可無限次嘗試密碼),限流工具又是「靜默放行」。改名為 `RATE_LIMIT`;缺綁定時留下警告;建置結果缺 `RATE_LIMIT` 會直接失敗;新增設定檔測試。同時替聯絡表單、電子報加上限流(每 IP 每小時 5 次)                                                                                                                                       | ✅   | Claude |

## 紀錄

- 2026-11-27 Claude:發現協作者已先提交「寄信改用 Resend」及訂單信改版,因此將本步改為「補強 + 其他修復」,不重複實作。**`main` 當時型別檢查有 6 個錯誤**(S37 的測試仍使用已移除的 Cloudflare 設定,另有 2 個在訂單程式的 `image` 型別),已一併修好。合併後重新實測:電子報、聯絡表單、後台登入的限流都在第 6 次回 429。提醒:多人同時開發時,開工前先 `git pull --rebase`、做完立刻推送,避免重複做同一件事。

- 2026-11-27 Claude:擁有者要求寄信比照原站的 Resend 做法。**注意:原站的 `step-resend-mail.sh` 會修改並部署原站專案,不可對本站執行**;只參考其做法(Worker 內 HTTPS 寄信、先測試金鑰再存密鑰、寄成功才標記)。實作新站版本(S38、S38b)。過程中發現並修復:(1) `newsletter_subscribers` 無 migration;(2) **限流因 KV 綁定被建置後處理刪除而從未生效**(S39)。驗證:`pnpm test` 84/84、check、lint、`prettier --check .`、build;本機實測電子報/聯絡表單第 6 次回 429,後台登入錯誤密碼第 6 次回 429。

- 2026-11-27 Claude:擁有者回報聯絡表單送出兩次「沒反應」、沒收到信。查證:留言有存進資料庫;頁面沒顯示成功訊息;寄信因 `CF_API_TOKEN` / `CF_ACCOUNT_ID` 未設定而被靜默跳過(只留一行 log);寄信採 `void` 背景送出,即使設定好也可能被中斷;後台原本沒有可看留言的頁面。已修正(S37)。驗證:`pnpm test` 59/59、check 0 錯誤、lint、`prettier --check .`、build 通過;本機實際送出表單確認轉址、成功訊息、寫入資料庫、後台未登入被擋、寄信失敗有紀錄。

- 2026-11-27 Claude:擁有者提供本站專屬 GA4 衡量 ID(已確認非原站所有)。為了不必先設定 GTM 就能收資料,改為**直接 GA4**:`GA_MEASUREMENT_ID` 已填、`GTM_CONTAINER_ID` 暫時留空。GTM 容器保留日後使用。

- 2026-11-27 Claude:擁有者提供 GTM 容器 `GTM-WMBGGQ8J`(已確認非原站所有)。S36 擴充為支援 GTM(優先)與直接 GA4,二選一不重複;事件改以 `dataLayer.push` 送出。驗證:`pnpm check` 0 錯誤、`pnpm test` 53/53(含以假瀏覽器實際執行指令碼)、lint、`prettier --check .`、build 通過;本機實測四種設定組合,後台頁面不載入。

- 2026-11-27 Claude:**事故**:S00 複製時,舊版 `Layout.astro` 內寫死的 **原站 GA 衡量 ID** 被一併帶進新站(守衛腳本當時沒有檢查 GA ID),新站上線後的瀏覽資料一直送進**原站的 GA 資源**。已移除(`fix(S36)`),並把該 ID 加進 `scripts/check-no-original-refs.sh`。原站網站本身沒有被修改,但原站 GA 資料裡混入了新站的流量,**擁有者可在原站 GA 以日期或主機名稱篩選排除**(主機名稱 `mycafe.de5.net`)。新站 GA 在擁有者提供新 ID 前保持關閉。

- 2026-11-26 Claude:完成 S33、S34。商品頁新增可見的 FAQ 區塊(資料庫無 FAQ 時用通用問答),FAQPage 無內容時不輸出,Offer 無價格時不輸出;llms.txt / llms-full.txt 加入問答中心與知識文章。**不含評價或評分**。Organization sameAs 待 S35(擁有者提供社群網址)。

- 2026-11-26 Claude:完成 S32(含 S11):新增 7 篇知識文章(產地、處理法、烘焙度、研磨、手沖、保存、器具選購,四語言,各 3 題 FAQ);文章頁新增重點摘要、更新日期、Article JSON-LD(migration 0023)。en / ms-MY / id-ID 由本機模型翻譯,待母語者校對。

- 2026-11-26 Claude:完成 S31(`/faq` 問答中心 5 主題 25 題、FAQPage JSON-LD、四語言)。

- 2026-11-26 Claude:完成 S29(zh-Hant 前台文字全面改為專業、白話、親民的用語;語言檔鍵名 amber / incense / craft / materials 改為 beans / brewing / roasting / origins;修正文章頁 FAQ 標題鍵名錯誤(原本會直接顯示鍵名);新增 `pnpm check:i18n` 檢查語言檔)。en / ms-MY / id-ID 目前仍是舊用詞,待 S30 重新翻譯。測驗的 tea 舊鍵與後台文字未動。

- 2026-11-26 Claude:完成 S28。歡迎信腳本已改寫為新用詞、分類預設圖改名為 cat-beans / cat-brewing;測試資料字串清理。**仍待處理**:語言檔鍵名 amber / incense 等(併入 S29)、未使用的舊圖片 bamboo*.jpg、IMG_0139.jpg、slide-3*.jpg 已確認橫幅未使用並刪除;預設社群分享圖 slide-1.jpg 是否為舊品牌照片,請擁有者確認(S13)。

- 2026-11-26 Claude:S28 進行中。盤點結果:線上頁面與資料庫已無舊品牌字樣(僅「卡法森林」為真實產地名稱,保留);已刪除 `seed.sql`、`seed-blog.sql`、`seed-products.sql`、`update-images.sql`、根目錄 `seed-coffee.sh`;新增 migration 0022 清除 `quiz_rules`。

- 2026-11-22 Claude:完成 S26(推翻 S05b 的「只做繁中」):語言檔由本機模型翻譯,尚未人工校對;後台仍只有繁中。

- 2026-11-22 Claude:完成 S06(測驗改咖啡口味題,網址為 `/quiz/beans`、`/quiz/brewing`,舊網址 301;資料庫分類代碼改為 `beans`/`brewing`,migration 0020)與 S10(品牌頁文案重寫)。

- 2026-11-21 Claude:嘗試建立 repo,沙盒沒有 GitHub 憑證,無法代建/推送。已改寫 S17/S18 交接說明與鐵則 4(Private 首次推送可例外)。

- 2026-11-21 Claude:完成 S05b。驗證:`pnpm check` 0 錯誤、`pnpm test` 37/37 通過、`pnpm build` 成功。順帶發現專案有 husky + commitlint,commit 必須符合 `類型(步驟): 說明`。新增 S05c(幣別)、S05d(後台簡轉繁)。

- 2026-11-21 Claude:完成 S03–S05(各自獨立 commit)。收到決策 D1–D4。新增 S05b(語系改繁中)、S13b(咖啡色系)、S25(未來物流下單);S08/S09 因只做繁中而移除。守衛腳本目前仍為 NOT CLEAN,剩餘殘留僅在語系檔(S07)與 SQL/腳本(S12)。
- 2026-11-21 Claude:完成 S00–S02。移除指向原專案 D1/KV/R2 的 ID、deploy.yml 中的原 Pages 專案名稱、lighthouserc 的原網域,並刪除舊文件。
- 2026-11-21 Claude:改為繁體中文文件,新增語言規則。

## S36 擁有者設定(GTM + GA4)

網站只負責把事件推進 `dataLayer`,**標記要在 GTM 後台設定**(網站已載入容器 `GTM-WMBGGQ8J`)。請依序做:

**A. 取得 GA4 衡量 ID**

1. https://analytics.google.com 建立**新的**資源(名稱:喝三杯咖啡;時區:台北;幣別:新台幣 TWD)。**不要使用原站的 GA 資源。**
2. 新增「網站」資料串流,網址 `https://mycafe.de5.net`,複製「衡量 ID」(`G-XXXXXXXXXX`)。

**B. 在 GTM(https://tagmanager.google.com,容器 GTM-WMBGGQ8J)建立**

1. 變數 > 內建變數:勾選 **Event**。新增 3 個「資料層變數」:`lead_source`、`quiz_type`、`site_language`(名稱同資料層鍵)。
2. 標記 1:類型「Google 代碼」,代碼 ID 填 A 的 `G-…`,觸發條件 **Initialization - All Pages**。在「要設定的設定」加入使用者屬性 `site_language` = `{{site_language}}`。
3. 觸發條件:類型「自訂事件」,事件名稱勾「使用規則運算式比對」,填 `^(view_item|add_to_cart|begin_checkout|generate_lead|newsletter_subscribe|quiz_complete)$`。
4. 標記 2:類型「Google Analytics:GA4 事件」,衡量 ID 填 `G-…`,事件名稱 `{{Event}}`;事件參數 `lead_source` = `{{lead_source}}`、`quiz_type` = `{{quiz_type}}`;展開「更多設定」勾選「傳送電子商務資料」來源選「資料層」;觸發條件用上一步的自訂事件。
5. 按「預覽」,輸入 `https://mycafe.de5.net`,實際操作:看商品、加入購物車、進結帳、送出聯絡表單,確認事件都有觸發。
6. 確認無誤後「提交」並發布。

**C. 在 GA4 後台**

1. 管理 > 事件:把 `generate_lead` 標記為**關鍵事件**。
2. 資料保留設為 14 個月;確認「加強型評估」為開啟。
3. 設定自訂維度 `site_language`(範圍:使用者)、`lead_source`、`quiz_type`(範圍:事件),報表才看得到。
4. (建議)定義內部流量並排除自己與同事的 IP;連結 Search Console。

**注意**

- 使用 GTM 時,**不要**再把 `G-…` 填進 `wrangler.jsonc` 的 `GA_MEASUREMENT_ID`,否則程式雖然只會載入 GTM,但 GTM 內若又手動貼了 gtag 會重複計算。兩者只能選一種。
- 網站有內容安全政策(`src/middleware.ts`),只允許 Google 分析相關網域。若要在 GTM 加入其他廠商標記(廣告、熱度圖等),會被擋下,需先請工程協作者調整。

## S37 擁有者設定(寄信)

網站用 Cloudflare 的寄信 API 寄出「聯絡表單通知」與「訂單確認信」。需要兩個密鑰(存在 Cloudflare Pages,**不要寫進程式或 commit**):

1. 查目前有哪些密鑰(只會列名稱,不會顯示內容):`pnpm exec wrangler pages secret list --project-name mycafe`。若沒有 `CF_API_TOKEN`、`CF_ACCOUNT_ID`,表示信一封都沒寄出過。
2. `CF_ACCOUNT_ID`:Cloudflare 後台任一頁面右側的「帳戶 ID」。`pnpm exec wrangler pages secret put CF_ACCOUNT_ID --project-name mycafe`。
3. `CF_API_TOKEN`:到 https://dash.cloudflare.com/profile/api-tokens 建立**新的**權限最小的 Token(只給寄信相關權限),`pnpm exec wrangler pages secret put CF_API_TOKEN --project-name mycafe`。
4. 在 Cloudflare 後台確認寄件網域 `0061qwen.cc.cd` 已啟用寄信功能並通過驗證(SPF/DKIM),且 `wrangler.jsonc` 的 `EMAIL_FROM` 位址屬於該網域。
5. 密鑰只對**新的部署**生效:設定後到 Pages 專案重新部署一次(或推一個 commit)。
6. 驗證:送一次聯絡表單;若沒收到信,即時看日誌找 `[email]` 開頭的行:`pnpm exec wrangler pages deployment tail --project-name mycafe`。
7. 留言一律會存進資料庫,不論信有沒有寄成功。查詢:`pnpm exec wrangler d1 execute mycafe --remote --command "SELECT name,email,subject,message FROM inquiries ORDER BY created_at DESC LIMIT 5"`,或登入後台看「內容 > 留言」。

## S38 擁有者設定(Resend 寄信)

**不要執行原站的 `step-resend-mail.sh`**(它會改動並部署原站專案)。本站用自己的腳本:

1. 到 https://resend.com/api-keys 為本站**另外建立**一把金鑰(權限 Sending access,可限制只能用網域 `0061qwen.cc.cd`)。不要重複使用原站的金鑰。寄件網域 `0061qwen.cc.cd` 需已在 Resend 驗證(SPF / DKIM)。
2. 在專案資料夾執行(會隱藏輸入金鑰、先實際寄一封測試信到 `weider@0061qwen.cc.cd`,成功才寫入密鑰):
   ```bash
   cd /home/abc/projects/mycafe
   bash scripts/setup-resend-secret.sh
   ```
3. 套用電子報資料表的 migration 到線上資料庫:`pnpm exec wrangler d1 migrations apply mycafe --remote`
4. 重新部署(密鑰只對新的部署生效)。
5. 驗證:用一個新信箱訂閱電子報,應收到歡迎信;送一則聯絡表單,`weider@0061qwen.cc.cd` 應收到通知。可在 Resend 後台 Logs 看到每封信;失敗時用 `pnpm exec wrangler pages deployment tail --project-name mycafe` 看 `[resend]` 開頭的日誌(例如 `403` = 網域未驗證)。

**注意**

- `EMAIL_FROM`(`wrangler.jsonc`)的網域必須是 Resend 已驗證的網域。
- Resend 免費方案有每日 / 每月寄信上限;API 預設每秒 2 次請求(程式遇到 429 會自動重試一次)。
- **S39 之後後台登入限流真的生效了**:同一個 IP 連續 5 次密碼錯誤會被鎖 15 分鐘,請小心輸入。
- 電子報目前沒有退訂連結(S38c),正式大量寄送前請先補上。

## 程式碼背景(給新同事)

- Astro SSR + React islands + Tailwind;Cloudflare Pages + D1 + R2 + KV;pnpm(Node ≥ 20)。
- 約 98 個檔案含舊品牌字眼(琥珀飾品/香品),可用下列指令搜尋:
  `grep -rIlE "cnamber|牛馬|牛马|OxHorse|oxsupport|ccwu|0061qwen|shineday999|琥珀|amber|香品|incense" --exclude-dir=.git --exclude=pnpm-lock.yaml .`
- 商品與分類邏輯在 `src/lib/categories.ts`、`category-kind.ts`、`quiz.ts`。
- 2026-11-21 Claude:完成 S05c(新台幣)、S05d(後台繁體)、S12(咖啡種子資料,4 語言)、S19–S23(D1、Pages 自動部署、網域、後台帳號)。
- 2026-11-21 Claude:新增商品試算表雙向同步(網站端 /api/sync/products + Apps Script),說明見 docs/PRODUCT-SHEET-SYNC.md。
- 2026-11-21 Claude:新增商品試算表雙向同步(網站端 /api/sync/products + Apps Script),說明見 docs/PRODUCT-SHEET-SYNC.md。
- 2026-11-22 Claude:S06 測驗改咖啡口味題、移除選茶測驗(/quiz/tea 轉到 /quiz)、結果依分數排序。
- 2026-11-22 Claude:校正看板,標記完成:S07 S13b S17 S18 S15。
- 2026-11-22 Claude:S16 驗收:線上資料庫無舊品牌字樣,migrations/ 內的舊字樣屬已套用的歷史檔,不修改。
