-- S40: 知識文章第二波(品種、萃取、義式、法壓、品嚐、咖啡因)+ 分類回填 + 去重 + 摘要/標題修正

-- 1. 分類回填(舊文章補 category,供 /blog 篩選)
UPDATE posts SET category = 'origins' WHERE slug = 'coffee-origins-guide';
UPDATE posts SET category = 'origins' WHERE slug = 'ethiopia-coffee-origin';
UPDATE posts SET category = 'processing' WHERE slug = 'washed-vs-natural-process';
UPDATE posts SET category = 'roasting' WHERE slug = 'roast-levels-explained';
UPDATE posts SET category = 'grinding' WHERE slug = 'grind-size-guide';
UPDATE posts SET category = 'brewing' WHERE slug = 'pour-over-v60-basics';
UPDATE posts SET category = 'storage' WHERE slug = 'storing-coffee-beans';
UPDATE posts SET category = 'equipment' WHERE slug = 'choosing-brewing-equipment';

-- 2. 與 kb 文章主題重複的舊種子文章下架
UPDATE posts SET status = 'draft' WHERE slug = 'washed-vs-natural';
UPDATE posts SET status = 'draft' WHERE slug = 'v60-pour-over-guide';

-- 3. ethiopia-coffee-origin 摘要過短修正
UPDATE post_translations SET excerpt = '衣索比亞是公認的咖啡故鄉:利姆帶花香與柑橘酸質,西達摩以莓果與桃子甜感著稱,罕貝拉則有明亮的檸檬與紅茶韻,產區差異值得慢慢比較。' WHERE post_id = (SELECT id FROM posts WHERE slug = 'ethiopia-coffee-origin') AND locale = 'zh-Hant';
UPDATE post_translations SET excerpt = 'Ethiopia ialah tempat asal kopi: Limu memaparkan aroma bunga dan sitrus yang cerah, Sidamo terkenal dengan rasa beri dan kemanisan buah, manakala Harrar menawarkan citarasa lemon dan teh hitam.' WHERE post_id = (SELECT id FROM posts WHERE slug = 'ethiopia-coffee-origin') AND locale = 'ms-MY';

-- 4. kb 文章西文標題過長修正(含站名 ≤60 字元)
UPDATE post_translations SET title = 'Coffee Origins Guide: Taste Map' WHERE post_id = (SELECT id FROM posts WHERE slug = 'coffee-origins-guide') AND locale = 'en';
UPDATE post_translations SET title = 'Panduan Asal Usul Kopi: Peta Rasa' WHERE post_id = (SELECT id FROM posts WHERE slug = 'coffee-origins-guide') AND locale = 'ms-MY';
UPDATE post_translations SET title = 'Panduan Asal Kopi: Peta Rasa' WHERE post_id = (SELECT id FROM posts WHERE slug = 'coffee-origins-guide') AND locale = 'id-ID';
UPDATE post_translations SET title = 'Washed vs Natural: Flavor Impact' WHERE post_id = (SELECT id FROM posts WHERE slug = 'washed-vs-natural-process') AND locale = 'en';
UPDATE post_translations SET title = 'Washed vs Natural: Kesan Rasa' WHERE post_id = (SELECT id FROM posts WHERE slug = 'washed-vs-natural-process') AND locale = 'ms-MY';
UPDATE post_translations SET title = 'Washed vs Natural: Dampak Rasa' WHERE post_id = (SELECT id FROM posts WHERE slug = 'washed-vs-natural-process') AND locale = 'id-ID';
UPDATE post_translations SET title = 'Roast Levels: Light to Dark' WHERE post_id = (SELECT id FROM posts WHERE slug = 'roast-levels-explained') AND locale = 'en';
UPDATE post_translations SET title = 'Tahap Sangrai: Ringan ke Gelap' WHERE post_id = (SELECT id FROM posts WHERE slug = 'roast-levels-explained') AND locale = 'ms-MY';
UPDATE post_translations SET title = 'Tingkat Sangrai: Ringan hingga Gelap' WHERE post_id = (SELECT id FROM posts WHERE slug = 'roast-levels-explained') AND locale = 'id-ID';
UPDATE post_translations SET title = 'Coffee Grind Size Guide' WHERE post_id = (SELECT id FROM posts WHERE slug = 'grind-size-guide') AND locale = 'en';
UPDATE post_translations SET title = 'Panduan Tahap Pengisar Kopi' WHERE post_id = (SELECT id FROM posts WHERE slug = 'grind-size-guide') AND locale = 'ms-MY';
UPDATE post_translations SET title = 'Panduan Ukuran Gilingan Kopi' WHERE post_id = (SELECT id FROM posts WHERE slug = 'grind-size-guide') AND locale = 'id-ID';

-- 5. 六篇新文章(四語言 + 每語 FAQ)
INSERT OR REPLACE INTO posts (id, slug, status, category, cover_image_url, author_email, published_at, created_at, updated_at, faq) VALUES ('kb-coffee-varieties-guide', 'kb-coffee-varieties-guide', 'published', 'origins', NULL, NULL, 1797123600, 1797123600, 1797123600, '{"zh-Hant": [{"q": "阿拉比卡一定比羅布斯塔好嗎?", "a": "不一定。阿拉比卡酸質與香氣較細膩,但羅布斯塔咖啡因高、醇厚度好,在義式配方豆與即溶咖啡中是必要角色,好壞取決於用途與品質。"}, {"q": "豆袋沒標品種代表不好嗎?", "a": "不一定。部分產區的豆子由多個品種混栽,業者難以標註單一品種;只要產區、處理法與烘焙日期清楚,仍然值得嘗試。"}, {"q": "藝伎為什麼這麼貴?", "a": "藝伎產量低、樹勢高難採收,加上巴拿馬 BOP 競賽的成功行銷,單價常是普通阿拉比卡的十倍以上;花香突出,但高價不代表每一支都耐沖。"}], "en": [{"q": "Is arabica always better than robusta?", "a": "Not necessarily. Arabica has finer acidity and aroma, but robusta carries about twice the caffeine and a heavier body, making it essential for espresso blends and instant coffee. Quality depends on use and processing."}, {"q": "Does an unlabeled variety mean poor quality?", "a": "Not always. Many farms grow mixed varieties, so roasters may not label one. If origin, process, and roast date are clear, the bag is still worth trying."}, {"q": "Why is Geisha so expensive?", "a": "Geisha yields are low, the trees grow tall and hard to harvest, and Panama''s Best of Panama contest put it on the map. Prices are often ten times typical arabica; the floral cup is striking, but high price does not guarantee every lot."}], "ms-MY": [{"q": "Adakah arabica sentiasa lebih baik daripada robusta?", "a": "Tidak semestinya. Arabica mempunyai keasidan dan aroma yang lebih halus, tetapi robusta mengandungi kira-kira dua kali ganda kafein dengan badan yang lebih tebal, penting untuk campuran espresso dan kopi segera."}, {"q": "Adakah varieti tidak dilabel bermaksud kualiti rendah?", "a": "Tidak semestinya. Banyak ladang menanam varieti bercampur, jadi penoreh sukar menandakan satu varieti. Jika asal, pemprosesan dan tarikh sangrai jelas, ia masih berbaloi dicuba."}, {"q": "Mengapa Geisha begitu mahal?", "a": "Hasil Geisha rendah, pokoknya tinggi sukar dituai, dan pertandingan Best of Panama mengangkat namanya. Harganya sering sepuluh kali arabica biasa; aroma bunganya menonjol tetapi harga tinggi tidak menjamin setiap lot."}], "id-ID": [{"q": "Apakah arabica selalu lebih baik dari robusta?", "a": "Tidak selalu. Arabica memiliki acidity dan aroma yang lebih halus, tetapi robusta mengandung kafein sekitar dua kali lipat dengan body lebih tebal, penting untuk blend espresso dan kopi instan."}, {"q": "Apakah varietas tanpa label berarti kualitas rendah?", "a": "Tidak selalu. Banyak kebun menanam varietas campuran sehingga roaster sulit memberi label tunggal. Jika asal, pengolahan, dan tanggal sangrai jelas, kopi tetap layak dicoba."}, {"q": "Mengapa Geisha begitu mahal?", "a": "Hasil Geisha rendah, pohonnya tinggi sulit dipanen, dan kontes Best of Panama mengangkat namanya. Harganya sering sepuluh kali lipat arabica biasa; aromanya menonjol tetapi harga tinggi tidak menjamin setiap lot."}]}');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-coffee-varieties-guide', 'zh-Hant', '咖啡品種入門:阿拉比卡、羅布斯塔與藝伎', '品種是風味的起點:阿拉比卡酸質明亮、羅布斯塔厚實帶苦、藝伎以花香著稱,認識品種才能看懂豆袋標示。', '豆袋標示裡的「品種」是最常被跳過、卻最影響風味的資訊。全球商業咖啡約六成是阿拉比卡,其餘多為羅布斯塔,外加藝伎、波旁、鐵比卡等少數精品品種。認識三大類,就能讀懂大部分豆袋標示。

## 阿拉比卡:酸質與香氣的主流

阿拉比卡適合高海拔、涼爽產區,酸質明亮、香氣細膩,精品咖啡幾乎全部是阿拉比卡。常見品種有波旁、鐵比卡、卡杜拉與藝伎,搭配水洗處理最能呈現乾淨的酸質與甜感。

## 羅布斯塔:厚實苦味與高咖啡因

羅布斯塔耐熱耐病、適合低海拔種植,豆質厚實、苦味較重,咖啡因約是阿拉比卡的兩倍。它常見於即溶咖啡與義式配方豆,角色是增加醇厚度與油脂;單喝時口感較粗獷。

## 藝伎:高價的花香品種

藝伎(Geisha)在 2004 年巴拿馬最佳巴拿馬(BOP)競賽一戰成名,特色是茉莉、柑橘與熱帶水果般的高揚花香,產量稀少,價格常是普通豆的十倍以上。

## 怎麼運用這些資訊

- 想喝花果香與明亮酸質:優先選標明品種的阿拉比卡、水洗處理
- 喜歡厚實醇感與高咖啡因:含羅布斯塔的配方豆會加分
- 想嘗鮮:找巴拿馬藝伎或哥斯大黎卡鐵比卡,單價高但香氣獨特

品種要和產區對照著看,建議搭配[咖啡產地入門](/blog/coffee-origins-guide)閱讀,產地加品種才是完整的風味地圖。想直接挑豆,可逛[咖啡豆專區](/beans)。');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-coffee-varieties-guide', 'en', 'Coffee Varieties: Arabica & Robusta', 'Variety is where flavor starts: arabica is bright and aromatic, robusta is heavy and bitter, and Geisha is famed for florals — read the bag and you can predict the cup.', 'The variety line on a coffee bag is the most often skipped detail, yet it shapes flavor more than almost anything else. Roughly 60% of the world''s commercial coffee is arabica, most of the rest is robusta, and a small group of specialty varieties — Geisha, Bourbon, Typica — accounts for the premium end of the market.

## Arabica: The Bright, Aromatic Mainstream

Arabica grows best at high elevation in cool climates. It delivers bright acidity and delicate aromas, and nearly all specialty coffee is arabica. Common varieties include Bourbon, Typica, Caturra, and Geisha; washed processing best preserves its clean acidity and sweetness.

## Robusta: Heavy Body, High Caffeine

Robusta tolerates heat and disease at low elevations. The bean is heavier, more bitter, and holds about twice the caffeine of arabica. It shows up in instant coffee and espresso blends to add body and crema; drunk neat, its cup is rougher.

## Geisha: The Expensive Floral One

Geisha rose to fame at the 2004 Best of Panama competition. It is known for jasmine, citrus, and tropical-fruit aromas with a distinctive floral body. Yields are low, so prices often run ten times higher than ordinary arabica.

## How to Use This Information

- For floral and fruity cups with bright acidity: pick washed arabica with a labeled variety
- For heavy body and a caffeine kick: blends containing robusta add punch
- For something new: try Panamanian Geisha or Costa Rican Typica — pricey but distinctive

Variety works together with origin. Read our [Coffee Origins Guide](/blog/coffee-origins-guide) alongside this one for the full flavor map, or browse the [beans section](/beans) to pick a bag directly.');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-coffee-varieties-guide', 'ms-MY', 'Varieti Kopi: Arabica & Robusta', 'Varieti adalah titik mula rasa: arabica cerah dan beraroma, robusta tebal dan pahit, Geisha terkenal dengan bunga — baca label dan anda boleh meneka cawan.', 'Baris varieti pada beg kopi ialah butiran paling kerap diabaikan, tetapi ia membentuk rasa lebih daripada hampir apa jua lain. Kira-kira 60% kopi komersial dunia ialah arabica, kebanyakannya robusta, dan segelintir varieti khas — Geisha, Bourbon, Typica — mewakili bahagian premium pasaran.

## Arabica: Arus Utama yang Cerah dan Beraroma

Arabica tumbuh terbaik di ketinggian dengan iklim sejuk. Ia memberi keasidan cerah dan aroma halus, dan hampir semua kopi khas ialah arabica. Varieti biasa termasuk Bourbon, Typica, Caturra, dan Geisha; pemprosesan washed paling menjaga keasidan bersih dan kemanisannya.

## Robusta: Badan Tebal, Kafein Tinggi

Robusta tahan panas dan penyakit di ketinggian rendah. Bijinya lebih tebal, lebih pahit, dan mengandungi kira-kira dua kali ganda kafein arabica. Ia muncul dalam kopi segera dan campuran espresso untuk menambah badan dan crema.

## Geisha: Varieti Bunga yang Mahal

Geisha terkenal selepas pertandingan Best of Panama 2004. Dikenali dengan aroma melati, sitrus, dan buah tropika, hasilnya rendah jadi harganya sering sepuluh kali arabica biasa.

## Cara Menggunakan Maklumat Ini

- Untuk cawan berbunga dan berbuah dengan keasidan cerah: pilih arabica washed berlabel varieti
- Untuk badan tebal dan efek kafein: campuran yang mengandungi robusta menambah pukulan
- Untuk mencuba sesuatu baharu: cuba Geisha Panama atau Typica Costa Rica

Varieti berkait dengan asal usul. Baca [Panduan Asal Usul Kopi](/blog/coffee-origins-guide) bersama artikel ini, atau layari [bahagian biji kopi](/beans) untuk terus memilih.');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-coffee-varieties-guide', 'id-ID', 'Varietas Kopi: Arabica & Robusta', 'Varietas adalah titik awal rasa: arabica cerah dan beraroma, robusta tebal dan pahit, Geisha terkenal dengan bunga — baca label dan Anda bisa menebak cawan.', 'Baris varietas pada kantong kopi adalah detail paling sering dilewatkan, padahal ia membentuk rasa lebih daripada hampir apa pun. Sekitar 60% kopi komersial dunia adalah arabica, sisanya mayoritas robusta, dan segelintir varietas khusus — Geisha, Bourbon, Typica — mewakili pasar premium.

## Arabica: Arus Utama yang Cerah dan Beraroma

Arabica tumbuh terbaik di ketinggian tinggi dengan iklim sejuk. Ia memberi acidity cerah dan aroma halus, dan hampir semua kopi khusus adalah arabica. Varietas umum termasuk Bourbon, Typica, Caturra, dan Geisha; proses washed paling menjaga acidity bersih dan rasa manisnya.

## Robusta: Body Tebal, Kafein Tinggi

Robusta tahan panas dan penyakit di ketinggian rendah. Bijinya lebih tebal, lebih pahit, dan mengandung sekitar dua kali lipat kafein arabica. Ia muncul di kopi instan dan blend espresso untuk menambah body dan crema.

## Geisha: Varietas Bunga yang Mahal

Geisha terkenal setelah kontes Best of Panama 2004. Dikenal dengan aroma melati, jeruk, dan buah tropika, hasilnya rendah sehingga harganya sering sepuluh kali lipat arabica biasa.

## Cara Menggunakan Informasi Ini

- Untuk cawan berbunga dan berbuah dengan acidity cerah: pilih arabica washed berlabel varietas
- Untuk body tebal dan efek kafein: blend dengan robusta menambah pukulan
- Untuk mencoba hal baru: coba Geisha Panama atau Typica Costa Rica

Varietas berkaitan dengan asal. Baca [Panduan Asal Kopi](/blog/coffee-origins-guide) bersama artikel ini, atau jelajahi [bagian biji kopi](/beans) untuk langsung memilih.');

INSERT OR REPLACE INTO posts (id, slug, status, category, cover_image_url, author_email, published_at, created_at, updated_at, faq) VALUES ('kb-extraction-golden-cup', 'kb-extraction-golden-cup', 'published', 'brewing', NULL, NULL, 1797121800, 1797121800, 1797121800, '{"zh-Hant": [{"q": "萃取率與濃度有什麼差別?", "a": "萃取率是從咖啡粉中溶出的物質佔粉重的百分比,建議 18–22%;濃度是咖啡液中溶解物質的百分比,金杯準則是 1.15–1.35%。兩個數字要一起看。"}, {"q": "沒有濃度計怎麼追蹤萃取?", "a": "用電子秤記錄粉量與液重即可近似:例如 15g 粉沖出 225g 液,稀釋倍數固定,沖煮參數穩定時濃度也會穩定。"}, {"q": "沖出來太酸或太苦代表什麼?", "a": "太酸偏薄通常是萃取不足:研磨太粗、時間太短或水溫太低;太苦澀則是過度萃取:研磨太細、時間太長或水溫過高。"}], "en": [{"q": "What is the difference between extraction yield and strength?", "a": "Extraction yield is the percentage of bean mass dissolved into the cup, ideally 18–22%. Strength (TDS) is the percentage of dissolved solids in the brew, 1.15–1.35% by the Golden Cup standard. Read both together."}, {"q": "How do I track extraction without a refractometer?", "a": "A kitchen scale is enough: for example 15g dose to 225g yield. With a fixed ratio and stable parameters, strength stays consistent without measuring TDS."}, {"q": "What does sour or bitter mean?", "a": "Sour and thin usually means under-extraction: grind too coarse, time too short, or water too cool. Bitter and astringent means over-extraction: grind too fine, time too long, or water too hot."}], "ms-MY": [{"q": "Apa bezanya kadar ekstraksi dan kepekatan?", "a": "Kadar ekstraksi ialah peratus jisim biji yang larut ke dalam cawan, ideal 18–22%. Kepekatan (TDS) ialah peratus bahan terlarut dalam minuman, 1.15–1.35% ikut standard Cawan Emas. Baca kedua-duanya bersama."}, {"q": "Bagaimana menjejak ekstraksi tanpa refraktometer?", "a": "Timbangan dapur memadai: contohnya 15g serbuk kepada 225g hasil. Dengan nisbah tetap dan parameter stabil, kepekatan kekal konsisten tanpa mengukur TDS."}, {"q": "Apa maksud rasa masam atau pahit?", "a": "Masam dan cair biasanya kurang ekstraksi: gilingan terlalu kasar, masa terlalu pendek, atau air terlalu sejuk. Pahit dan kesat berarti lebih ekstraksi: gilingan terlalu halus, masa terlalu lama, atau air terlalu panas."}], "id-ID": [{"q": "Apa bedanya yield ekstraksi dan kekuatan?", "a": "Yield ekstraksi adalah persentase massa biji yang larut ke cawan, ideal 18–22%. Kekuatan (TDS) adalah persentase padatan terlarut dalam seduhan, 1.15–1.35% menurut standar Golden Cup. Baca keduanya bersama."}, {"q": "Bagaimana melacak ekstraksi tanpa refraktometer?", "a": "Timbangan dapur cukup: misalnya 15g bubuk menjadi 225g hasil. Dengan rasio tetap dan parameter stabil, kekuatan tetap konsisten tanpa mengukur TDS."}, {"q": "Apa arti rasa asam atau pahit?", "a": "Asam dan tipis biasanya kurang ekstraksi: gilingan terlalu kasar, waktu terlalu singkat, atau air terlalu dingin. Pahit dan sepat berarti ekstraksi berlebih: gilingan terlalu halus, waktu terlalu lama, atau air terlalu panas."}]}');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-extraction-golden-cup', 'zh-Hant', '萃取與金杯準則:咖啡好不好喝,數字說了算', '萃取率與濃度是咖啡好喝的客觀指標:金杯準則建議萃取率 18–22%、濃度 1.15–1.35%,用電子秤就能在家追蹤。', '一杯咖啡好不好喝,有兩個可以量測的指標:**萃取率**(從咖啡粉溶出的物質佔粉重的比例,建議 18–22%)與**濃度**(咖啡液中溶解物質的比例,金杯準則為 1.15–1.35%)。懂這兩個數字,就能有系統地調整沖煮。

## 萃取不足與過度萃取

萃取不足時,只有酸與水果味先溶出,口感偏薄偏酸;過度萃取則把苦與澀味帶出來,口感呆板。兩者中間的 18–22% 區間,甜感與酸質最平衡。

## 在家追蹤的三個數字

- **粉水比**:手沖常見 1:15(15g 粉對 225g 水),先固定它再調其他變數
- **水溫**:淺焙建議 90–93°C,中深焙可降到 85–88°C
- **總時間**:V60 單壺約 2–3 分鐘,法壓壺約 4 分鐘

## 沒有濃度計也能調整

用電子秤記錄粉量與液重,固定粉水比與攪拌次數,就能讓每一壺穩定重現。想進一步理解研磨粗細如何影響流速,可讀[研磨粗細指南](/blog/grind-size-guide);注水流程則參考 [V60 手沖入門](/blog/pour-over-v60-basics)。

金杯準則不是教條,而是一個可重複的起跑點:先把數字固定,再依你的口味微調,這比盲目追逐配方更快上手。');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-extraction-golden-cup', 'en', 'Extraction & the Golden Cup Standard', 'Two numbers decide whether coffee tastes good: extraction yield of 18–22% and strength of 1.15–1.35%. A kitchen scale is enough to track both at home.', 'Whether a cup tastes good comes down to two measurable numbers: **extraction yield** — the share of the bean''s mass dissolved into the water, ideally 18–22% — and **strength** (TDS), the share of dissolved solids in the brew, 1.15–1.35% by the Golden Cup standard. Knowing these numbers turns brewing from guesswork into tuning.

## Under- and Over-Extraction

Under-extracted coffee releases only the fast-dissolving acids and fruit notes, so the cup tastes sour and thin. Over-extraction pulls out bitter and astringent compounds, making the cup flat and harsh. The 18–22% window in between is where sweetness and acidity balance best.

## Three Numbers to Track at Home

- **Brew ratio**: 1:15 is the common pour-over starting point (15g coffee to 225g water); fix it first, then adjust
- **Water temperature**: 90–93°C for light roasts, 85–88°C for medium-dark
- **Total time**: about 2–3 minutes for a V60, about 4 for a French press

## Tuning Without a Refractometer

Record dose and yield on a kitchen scale and keep ratio and stirring consistent — every brew then reproduces itself. For how grind size drives flow rate, read our [Grind Size Guide](/blog/grind-size-guide); for pouring technique, see the [V60 Basics](/blog/pour-over-v60-basics).

The Golden Cup standard is a starting line, not a law: fix the numbers first, then tune to your palate — faster than chasing recipes blindly.');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-extraction-golden-cup', 'ms-MY', 'Ekstraksi & Standard Cawan Emas', 'Dua nombor menentukan sama ada kopi sedap: kadar ekstraksi 18–22% dan kepekatan 1.15–1.35%. Timbangan dapur memadai untuk menjejak kedua-duanya di rumah.', 'Sedap atau tidaknya sesuatu cawan kopi datang daripada dua nombor boleh ukur: **kadar ekstraksi** — bahagian jisim biji yang larut ke dalam air, ideal 18–22% — dan **kepekatan** (TDS), bahagian bahan terlarut dalam minuman, 1.15–1.35% ikut standard Cawan Emas. Knowing these numbers turns brewing from guessing to tuning.

## Kurang dan Lebih Ekstraksi

Kopi yang kurang terekstrak hanya melepaskan asid dan nota buah yang cepat larut, jadi rasanya masam dan cair. Ekstraksi lebih menarik sebatian pahit dan kesat, menjadikan rasa rata dan kasar. Tetingkap 18–22% di antaranya mengimbangi kemanisan dan keasidan paling baik.

## Tiga Nombor untuk Dijejak di Rumah

- **Nisbah**: 1:15 adalah titik permulaan tuang biasa (15g kopi kepada 225g air); tetapkan dulu
- **Suhu air**: 90–93°C untuk sangrai ringan, 85–88°C untuk sederhana-gelap
- **Jumlah masa**: kira-kira 2–3 minit untuk V60, kira-kira 4 minit untuk French press

## Menala Tanpa Refractometer

Rekod dos dan hasil pada timbangan dapur dan kekalkan nisbah serta kacukan — setiap seduhan akan berulang sendiri. Untuk cara gilingan memacu aliran, baca [Panduan Tahap Gilingan](/blog/grind-size-guide); untuk teknik tuang, lihat [Dasar V60](/blog/pour-over-v60-basics).

Standard Cawan Emas ialah garis permulaan, bukan undang-undang: tetapkan nombor dulu, lalu laraskan ikut deria rasa anda.');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-extraction-golden-cup', 'id-ID', 'Ekstraksi & Standar Golden Cup', 'Dua angka menentukan apakah kopi enak: yield ekstraksi 18–22% dan kekuatan 1.15–1.35%. Timbangan dapur cukup untuk melacak keduanya di rumah.', 'Enak atau tidaknya secangkir kopi datang dari dua angka terukur: **yield ekstraksi** — porsi massa biji yang larut ke air, ideal 18–22% — dan **kekuatan** (TDS), porsi padatan terlarut dalam seduhan, 1.15–1.35% menurut standar Golden Cup. Memahami angka ini membuat menyeduh dari tebak-tebakan jadi penyetelan.

## Kurang dan Berlebih Ekstraksi

Kopi kurang terekstrak hanya melepas asam dan nota buah yang cepat larut, jadi rasanya asam dan tipis. Ekstraksi berlebih menarik senyawa pahit dan sepat sehingga rasa datar dan kasar. Jendela 18–22% di antaranya paling menyeimbangkan manis dan acidity.

## Tiga Angka untuk Dilacak di Rumah

- **Rasio**: 1:15 adalah titik mulai tuang biasa (15g kopi untuk 225g air); tetapkan lebih dulu
- **Suhu air**: 90–93°C untuk sangrai ringan, 85–88°C untuk sedang-gelap
- **Total waktu**: sekitar 2–3 menit untuk V60, sekitar 4 menit untuk French press

## Menyetel Tanpa Refractometer

Catat dosis dan hasil di timbangan dapur dan konsistenkan rasio serta adukan — setiap seduhan akan berulang sendiri. Untuk cara gilingan memengaruhi aliran, baca [Panduan Ukuran Gilingan](/blog/grind-size-guide); untuk teknik tuang, lihat [Dasar V60](/blog/pour-over-v60-basics).

Standar Golden Cup adalah garis mulai, bukan hukum: tetapkan angka dulu, lalu sesuaikan menurut lidah Anda.');

INSERT OR REPLACE INTO posts (id, slug, status, category, cover_image_url, author_email, published_at, created_at, updated_at, faq) VALUES ('kb-espresso-basics', 'kb-espresso-basics', 'published', 'brewing', NULL, NULL, 1797120000, 1797120000, 1797120000, '{"zh-Hant": [{"q": "義式濃縮的黃金參數是什麼?", "a": "常見起手式是粉量 18–20g、萃取液重 36g(粉水比約 1:2)、時間 25–30 秒、水溫 90–93°C、壓力 9 條大氣壓力。"}, {"q": "油脂(crema)顏色代表什麼?", "a": "crema 呈淺榛果色且可維持約一分鐘以上是健康表現;顏色過深偏紅可能過度萃取,過淡則可能萃取不足或豆太新鮮。"}, {"q": "義式濃縮一定要用昂貴的機器嗎?", "a": "不必。重點在磨豆機與布粉技術:一台能穩定細研磨的磨豆機,比天價義式機更能影響一杯咖啡的品質。"}], "en": [{"q": "What are the golden espresso parameters?", "a": "A common starting point: 18–20g dose, 36g yield (roughly 1:2), 25–30 seconds, 90–93°C water, 9 bar pressure."}, {"q": "What does crema color tell you?", "a": "A light hazel crema that lasts over a minute signals a healthy shot. Too dark or reddish suggests over-extraction; very pale suggests under-extraction or very fresh beans."}, {"q": "Do I need an expensive machine for espresso?", "a": "No. The grinder and puck prep matter most: a grinder that holds a stable fine grind influences cup quality more than a pricey machine does."}], "ms-MY": [{"q": "Apakah parameter emas espresso?", "a": "Titik permulaan biasa: dos 18–20g, hasil 36g (kira-kira 1:2), 25–30 detik, suhu air 90–93°C, tekanan 9 bar."}, {"q": "Apa yang warna crema beritahu?", "a": "Crema hazel cerah yang kekal lebih seminit menandakan shot sihat. Terlalu gelap atau kemerahan petunjuk ekstraksi lebih; sangat pucat petunjuk kurang ekstraksi atau biji terlalu baru."}, {"q": "Perlakah mesin mahal untuk espresso?", "a": "Tidak. Pengisar dan penyediaan puck paling penting: pengisar yang mengekalkan gilingan halus stabil memengaruhi kualiti cawan lebih daripada mesin mahal."}], "id-ID": [{"q": "Apa parameter emas espresso?", "a": "Titik mulai umum: dosis 18–20g, hasil 36g (kurang lebih 1:2), 25–30 detik, suhu air 90–93°C, tekanan 9 bar."}, {"q": "Apa arti warna crema?", "a": "Crema hazel terang yang bertahan lebih dari semenit menandakan shot sehat. Terlalu gelap atau kemerahan petunjuk ekstraksi berlebih; sangat pucat petunjuk kurang ekstraksi atau biji terlalu segar."}, {"q": "Perlukah mesin mahal untuk espresso?", "a": "Tidak. Grinder dan persiapan puck paling penting: grinder yang menjaga gilingan halus stabil memengaruhi kualitas cawan lebih daripada mesin mahal."}]}');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-espresso-basics', 'zh-Hant', '義式濃縮入門:濃縮、油脂與時間', '義式濃縮用 9 條大氣壓力在 25–30 秒內萃取精細咖啡:粉量 18–20g、液重 36g、水溫 90–93°C 是穩定重現的起手式。', '義式濃縮(espresso)是用約 9 條大氣壓力的熱水,在 25–30 秒內穿過壓實咖啡粉的萃取方式。粉量、液重與時間構成一個可調整的三角形,三個變數互相牽動。

## 黄金起手式

- **粉量**:18–20g(家庭單壺常見範圍)
- **液重**:36g,粉水比約 1:2
- **時間**:25–30 秒,含布粉與壓粉的前置時間
- **水溫**:90–93°C,淺焙可取上限

## 怎麼用時間調風味

時間是最好調的變數:流速太快(少於 20 秒)把研磨調細;太慢(多於 35 秒)調粗。每次只動一個變數,液重固定 36g,才能判斷每個變數的影響。

## 油脂(Crema)怎麼看

健康的 crema 是淺榛果色、可維持一分鐘以上。過深偏紅多半過度萃取,過淡則可能萃取不足或豆子太新鮮(烘焙後不足 3 天的豆容易過旺)。

## 入門順序

先解決磨豆:義式需要能穩定輸出細研磨的磨豆機,其次才是布粉、壓粉與機台。想認識器具預算怎麼配,可讀[沖煮器具選購](/blog/choosing-brewing-equipment);研磨粗細的基礎在[研磨粗細指南](/blog/grind-size-guide)。');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-espresso-basics', 'en', 'Espresso Basics: Crema & Timing', 'Espresso forces water at 9 bars through a packed puck in 25–30 seconds. A 18–20g dose, 36g yield, and 90–93°C water give you a reproducible starting point.', 'Espresso forces hot water at about 9 bars through a compacted coffee puck in 25–30 seconds. Dose, yield, and time form a triangle of variables that pull on each other.

## The Golden Starting Point

- **Dose**: 18–20g, the common home range
- **Yield**: 36g, roughly a 1:2 ratio
- **Time**: 25–30 seconds including prep
- **Water temperature**: 90–93°C; take the upper end for light roasts

## Tuning Flavor With Time

Time is the easiest lever: a fast shot (under 20 seconds) wants a finer grind; a slow one (over 35 seconds) wants coarser. Change one variable at a time and keep yield fixed at 36g so you can isolate what each change does.

## Reading Crema

Healthy crema is a light hazel color that lasts over a minute. Too dark or reddish usually means over-extraction; very pale can mean under-extraction or beans that are too fresh (under three days off roast tends to foam excessively).

## Suggested Order of Upgrades

Solve the grind first: espresso demands a grinder that holds a stable fine grind, then puck prep, then the machine. For budgeting gear, read our [Brewing Equipment Guide](/blog/choosing-brewing-equipment); grind fundamentals live in the [Grind Size Guide](/blog/grind-size-guide).');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-espresso-basics', 'ms-MY', 'Dasar Espresso: Crema & Masa', 'Espresso memaksa air pada 9 bar melalui puck padat dalam 25–30 detik. Dos 18–20g, hasil 36g, dan air 90–93°C memberi titik permulaan boleh ulang.', 'Espresso memaksa air panas pada kira-kira 9 bar melalui puck kopi padat dalam 25–30 detik. Dos, hasil, dan masa membentuk segi tiga pembolehubah yang saling menarik.

## Titik Permulaan Emas

- **Dos**: 18–20g, julat rumah biasa
- **Hasil**: 36g, kira-kira nisbah 1:2
- **Masa**: 25–30 detik termasuk penyediaan
- **Suhu air**: 90–93°C; ambil hujung atas untuk sangrai ringan

## Menala Rasa Dengan Masa

Masa ialah tuil paling mudah: shot laju (bawah 20 detik) mahu gilingan lebih halus; yang lambat (atas 35 detik) mahu lebih kasar. Tukar satu pembolehubah setiap kali dan kekalkan hasil 36g.

## Membaca Crema

Crema sihat berwarna hazel cerah dan kekal lebih seminit. Terlalu gelap atau kemerahan biasanya ekstraksi lebih; sangat pucat mungkin kurang ekstraksi atau biji terlalu baru (bawah tiga hari dari sangrai).

## Urutan Naik Taraf

Selesaikan gilingan dahulu: espresso memerlukan pengisar yang mengekalkan gilingan halus stabil, kemudian penyediaan puck, kemudian mesin. Untuk bajet peralatan, baca [Panduan Peralatan Menyeduh](/blog/choosing-brewing-equipment); asas gilingan ada dalam [Panduan Tahap Gilingan](/blog/grind-size-guide).');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-espresso-basics', 'id-ID', 'Dasar Espresso: Crema & Waktu', 'Espresso memaksa air pada 9 bar melalui puck padat dalam 25–30 detik. Dosis 18–20g, hasil 36g, dan air 90–93°C memberi titik mulai yang bisa diulang.', 'Espresso memaksa air panas pada sekitar 9 bar melalui puck kopi padat dalam 25–30 detik. Dosis, hasil, dan waktu membentuk segitiga variabel yang saling menarik.

## Titik Mulai Emas

- **Dosis**: 18–20g, rentang rumah umum
- **Hasil**: 36g, kira-kira rasio 1:2
- **Waktu**: 25–30 detik termasuk persiapan
- **Suhu air**: 90–93°C; ambil ujung atas untuk sangrai ringan

## Menyetel Rasa dengan Waktu

Waktu adalah tuas paling mudah: shot cepat (bawah 20 detik) butuh gilingan lebih halus; yang lambat (atas 35 detik) butuh lebih kasar. Ubah satu variabel setiap kali dan pertahankan hasil 36g.

## Membaca Crema

Crema sehat berwarna hazel terang dan bertahan lebih dari semenit. Terlalu gelap atau kemerahan biasanya ekstraksi berlebih; sangat pucat bisa kurang ekstraksi atau biji terlalu segar (bawah tiga hari dari sangrai).

## Urutan Upgrade

Selesaikan gilingan dulu: espresso butuh grinder yang menjaga gilingan halus stabil, lalu persiapan puck, lalu mesin. Untuk anggaran peralatan, baca [Panduan Peralatan Seduh](/blog/choosing-brewing-equipment); dasar gilingan ada di [Panduan Ukuran Gilingan](/blog/grind-size-guide).');

INSERT OR REPLACE INTO posts (id, slug, status, category, cover_image_url, author_email, published_at, created_at, updated_at, faq) VALUES ('kb-french-press-guide', 'kb-french-press-guide', 'published', 'brewing', NULL, NULL, 1797118200, 1797118200, 1797118200, '{"zh-Hant": [{"q": "法壓壺的粉水比是多少?", "a": "建議 1:15,例如 20g 粗研磨咖啡粉配 300g 水,浸泡 4 分鐘。這個比例醇厚度適中,新手最難失手。"}, {"q": "法壓壺沖出來為什麼會濁?", "a": "主要是細粉穿透濾網。改進做法:浸泡後攪拌並撇除浮渣,再緩慢下壓;想更乾淨可把咖啡液倒出到另一個容器,不讓粉繼續泡。"}, {"q": "法壓壺可以用深焙豆嗎?", "a": "可以,而且很適合。深焙豆配法壓的厚實口感是經典組合,苦甜低酸;喜歡明亮酸質則選淺焙配 1:16 略低粉量。"}], "en": [{"q": "What is the French press brew ratio?", "a": "Use 1:15 — for example 20g coarse grounds to 300g water — and steep for 4 minutes. The body stays balanced and it is hard to get wrong."}, {"q": "Why does French press coffee taste muddy?", "a": "Mostly fine particles passing the mesh. Stir and skim the crust after steeping, then press slowly; for a cleaner cup, decant the coffee so grounds stop steeping."}, {"q": "Can I use dark roast in a French press?", "a": "Yes, and it suits it. Dark roast plus press body is a classic pairing: bitter-sweet, low acid. For brighter acidity pick a light roast at a slightly leaner 1:16."}], "ms-MY": [{"q": "Apakah nisbah French press?", "a": "Guna 1:15 — contohnya 20g gilingan kasar kepada 300g air — dan rendam 4 minit. Badan seimbang dan sukar gagal."}, {"q": "Mengapa kopi French press rasa keruh?", "a": "Kebanyakan zarah halus lulus mesh. Kacau dan senden kerak selepas merendam, kemudian tekan perlahan; untuk cawan lebih bersih, tuang keluar supaya biji berhenti merendam."}, {"q": "Bolehkah guna sangrai gelap untuk French press?", "a": "Boleh dan sesuai. Sangrai gelap dengan badan press ialah paduan klasik: pahit-manis, asid rendah. Untuk keasidan lebih cerah pilih sangrai ringan pada 1:16 yang lebih cair."}], "id-ID": [{"q": "Apa rasio French press?", "a": "Pakai 1:15 — misalnya 20g gilingan kasar untuk 300g air — dan seduh 4 menit. Body seimbang dan sulit gagal."}, {"q": "Mengapa kopi French press terasa keruh?", "a": "Sebagian besar partikel halus lolos mesh. Aduk dan sendawakan kerak setelah seduh, lalu tekan perlahan; untuk cawan lebih bersih, tuang keluar agar bubuk berhenti menyeduh."}, {"q": "Bisakah pakai sangrai gelap untuk French press?", "a": "Bisa dan cocok. Sangrai gelap dengan body press adalah paduan klasik: pahit-manis, asam rendah. Untuk acidity lebih cerah pilih sangrai ringan di 1:16 yang lebih cair."}]}');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-french-press-guide', 'zh-Hant', '法壓壺指南:在家沖出乾淨好咖啡', '法壓壺只需要粗研磨、1:15 粉水比與 4 分鐘浸泡,浸泡後攪拌撇渣再緩慢下壓,就能在家沖出厚實好咖啡。', '法壓壺(French press)是最容錯的手沖替代品:沒有濾紙、沒有注水技巧,只要抓住研磨、比例與時間三件事。

## 基本參數

- **研磨**:粗研磨(接近粗砂糖顆粒),比手沖細不得
- **粉水比**:1:15,例如 20g 粉對 300g 水
- **水溫**:90–93°C,淺焙可略降
- **時間**:浸泡 4 分鐘

## 四步驟流程

1. 注水:一次倒入全部的水,稍微攪拌讓粉浸濕
2. 浸泡:4 分鐘後用湯匙攪拌表面、撇除浮渣
3. 下壓:緩慢匀速壓下濾網,太快會攪動細粉
4. 倒出:立即把咖啡倒進另一個容器,避免繼續萃取

## 為什麼會濁

混濁主要來自細粉穿透濾網。攪拌撇渣與緩慢下壓能改善;最後一步「倒出分離」最有效:留在壺裡繼續泡,苦澀會一路長出來。

## 豆子怎麼選

法壓的厚實口感適合中深焙與配方豆;想喝明亮酸質,選淺焙單源並把比例拉到 1:16。保存得當的豆子是好喝的底線,可讀[咖啡豆保存](/blog/storing-coffee-beans)。想換更乾淨的沖法,[V60 手沖入門](/blog/pour-over-v60-basics)是下一步。');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-french-press-guide', 'en', 'French Press Guide at Home', 'The French press needs only a coarse grind, a 1:15 ratio, and a 4-minute steep. Skim the crust, press slowly, and decant — that is the whole technique.', 'The French press is the most forgiving brewer there is: no paper filter, no pouring technique. Nail three things — grind, ratio, and time — and you have a full-bodied cup at home.

## The Basics

- **Grind**: coarse, close to coarse sugar; never finer than pour-over
- **Ratio**: 1:15 — for example 20g coffee to 300g water
- **Water temperature**: 90–93°C, slightly cooler for light roasts
- **Time**: a 4-minute steep

## Four Steps

1. Pour all the water at once and stir briefly so every ground is wet
2. After 4 minutes, stir the surface and skim off the crust
3. Press the filter down slowly and evenly — pressing fast stirs up fines
4. Decant immediately into another carafe so the grounds stop steeping

## Why It Tastes Muddy

Haze comes from fine particles passing the mesh. Stirring, skimming, and a slow press all help, but decanting is the most effective fix: coffee left sitting on grounds keeps extracting and turns bitter.

## Choosing Beans

The press''s heavy body suits medium-dark roasts and blends. For brighter acidity, pick a light-roast single origin and stretch the ratio to 1:16. Fresh, well-stored beans are the baseline — see [Storing Coffee Beans](/blog/storing-coffee-beans). Want a cleaner cup? The [V60 Basics](/blog/pour-over-v60-basics) are the next step.');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-french-press-guide', 'ms-MY', 'Panduan French Press di Rumah', 'French press hanya perlukan gilingan kasar, nisbah 1:15, dan rendaman 4 minit. Senden kerak, tekan perlahan, tuang keluar — itu seluruh tekniknya.', 'French press ialah penyeduh paling toleran: tiada filter kertas, tiada teknik tuang. Kuasai tiga perkara — gilingan, nisbah, dan masa — dan anda ada cawan berbadan tebal di rumah.

## Asas Asas

- **Gilingan**: kasar, hampir gula kasar; jangan lebih halus daripada tuang
- **Nisbah**: 1:15 — contohnya 20g kopi kepada 300g air
- **Suhu air**: 90–93°C, sedikit lebih sejuk untuk sangrai ringan
- **Masa**: rendaman 4 minit

## Empat Langkah

1. Tuang semua air sekali gus dan kacau sebentar supaya semua biji basah
2. Selepas 4 minit, kacau permukaan dan senden kerak
3. Tekan filter perlahan dan rata — tekan cepat mengacau zarah halus
4. Tuang keluar segera ke bejana lain supaya biji berhenti merendam

## Mengapa Rasanya Keruh

Kekaluh datang dari zarah halus lulus mesh. Mengacau, senden, dan menekan perlahan semua membantu, tetapi tuang keluar adalah pembaikan paling berkesan: kopi yang dibiarkan di atas biji terus terextrak dan menjadi pahit.

## Memilih Biji

Badan tebal press sesuai untuk sangrai sederhana-gelap dan campuran. Untuk keasidan lebih cerah, pilih single origin sangrai ringan dan regangkan nisbah ke 1:16. Biji segar yang disimpan baik adalah asas — lihat [Penyimpanan Biji Kopi](/blog/storing-coffee-beans). Mahu cawan lebih bersih? [Dasar V60](/blog/pour-over-v60-basics) langkah seterusnya.');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-french-press-guide', 'id-ID', 'Panduan French Press di Rumah', 'French press hanya butuh gilingan kasar, rasio 1:15, dan seduhan 4 menit. Sendawakan kerak, tekan perlahan, tuang keluar — itu seluruh tekniknya.', 'French press adalah penyeduh paling toleran: tanpa filter kertas, tanpa teknik tuang. Kuasai tiga hal — gilingan, rasio, dan waktu — dan Anda punya cawan berbody tebal di rumah.

## Dasar Dasar

- **Gilingan**: kasar, hampir gula kasar; jangan lebih halus dari tuang
- **Rasio**: 1:15 — misalnya 20g kopi untuk 300g air
- **Suhu air**: 90–93°C, sedikit lebih dingin untuk sangrai ringan
- **Waktu**: seduhan 4 menit

## Empat Langkah

1. Tuang semua air sekaligus dan aduk sebentar agar semua bubuk basah
2. Setelah 4 menit, aduk permukaan dan sendawakan kerak
3. Tekan filter perlahan dan merata — menekan cepat mengaduk partikel halus
4. Tuang keluar segera ke bule lain agar bubuk berhenti menyeduh

## Mengapa Terasa Keruh

Kekeruhan datang dari partikel halus lolos mesh. Mengaduk, sendawakan, dan menekan perlahan semua membantu, tetapi menuang keluar adalah perbaikan paling efektif: kopi yang dibiarkan di atas bubuk terus terekstrak dan jadi pahit.

## Memilih Biji

Body tebal press cocok untuk sangrai sedang-gelap dan blend. Untuk acidity lebih cerah, pilih single origin sangrai ringan dan regangkan rasio ke 1:16. Biji segar yang tersimpan baik adalah dasar — lihat [Penyimpanan Biji Kopi](/blog/storing-coffee-beans). Mau cawan lebih bersih? [Dasar V60](/blog/pour-over-v60-basics) langkah berikutnya.');

INSERT OR REPLACE INTO posts (id, slug, status, category, cover_image_url, author_email, published_at, created_at, updated_at, faq) VALUES ('kb-coffee-tasting-guide', 'kb-coffee-tasting-guide', 'published', 'tasting', NULL, NULL, 1797116400, 1797116400, 1797116400, '{"zh-Hant": [{"q": "喝不出花香果香正常嗎?", "a": "正常。香氣辨識需要練習,從兩類錨點開始最快:花香(茉莉)與水果(柑橘)。每次只找一個目標,兩週就能明顯進步。"}, {"q": "品嚐時要不要加牛奶和糖?", "a": "建議先喝黑咖啡練辨識,確定風味後再決定加不加。牛奶會壓低酸質感知,糖會掩蓋萃取缺陷。"}, {"q": "醇厚度(body)怎麼判斷?", "a": "讓咖啡液在舌面停留,感受像油或水的差別:法壓與深焙通常最厚,手沖淺焙最接近茶感的輕薄。"}], "en": [{"q": "Is it normal that I can''t taste florals and fruits?", "a": "Totally normal. Aroma recognition takes practice. Start with two anchors — floral (jasmine) and fruit (citrus) — and hunt for one at a time; most people improve within two weeks."}, {"q": "Should I taste with milk and sugar?", "a": "Practice black first to calibrate your palate, then decide. Milk dampens acidity perception and sugar masks extraction flaws."}, {"q": "How do I judge body?", "a": "Let the coffee coat your tongue and compare it to oil versus water. French press and dark roasts feel thickest; light-roast pour-over is closest to tea — thin and clean."}], "ms-MY": [{"q": "Adakah normal tidak dapat rasa bunga dan buah?", "a": "Sangat normal. Mengenal bau memerlukan latihan. Mula dengan dua titik acuan — bunga (melati) dan buah (sitrus) — dan buru satu demi satu; kebanyakannya bertambah baik dalam dua minggu."}, {"q": "Perlakah merasa dengan susu dan gula?", "a": "Latih hitam dahulu untuk menala deria, kemudian putuskan. Susu menekan persepsi keasidan dan gula menutupi kekurangan ekstraksi."}, {"q": "Bagaimana menilai badan?", "a": "Biarkan kopi melapisi lidah anda dan bandingkan dengan minyak lawan air. French press dan sangrai gelap paling tebal; tuang sangrai ringan paling hampir dengan teh."}], "id-ID": [{"q": "Apakah wajar tidak bisa merasakan bunga dan buah?", "a": "Sangat wajar. Mengenali aroma butuh latihan. Mulai dengan dua jangkar — bunga (melati) dan buah (jeruk) — dan berburu satu per satu; kebanyakan orang membaik dalam dua minggu."}, {"q": "Perlukah mencicipi dengan susu dan gula?", "a": "Latih hitam dulu untuk kalibrasi lidah, baru putuskan. Susu menekan persepsi acidity dan gula menutupi cacat ekstraksi."}, {"q": "Bagaimana menilai body?", "a": "Biarkan kopi melapisi lidah dan bandingkan dengan minyak versus air. French press dan sangrai gelap paling tebal; tuang sangrai ringan paling mendekati teh."}]}');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-coffee-tasting-guide', 'zh-Hant', '咖啡品嚐入門:怎麼喝出層次與風味', '品嚐咖啡三步:先聞乾香與濕香,再讓咖啡液布滿舌面,最後記錄酸、甜、苦與醇厚度,風味就能用幾個詞說清楚。', '「喝不出味道」不是天賦問題,是沒有方法。品評的順序固定:**先鼻子、再舌頭、後口感**,每一步都有明確的檢查項目。

## 第一步:聞

沖好後先聞濕香。乾香(研磨狀態)偏堅果與可可,濕香則開始出現花香與果酸。用兩個錨點練習:茉莉(花香)與柑橘(果酸),每次只找一個目標。

## 第二步:入口

吸一口咖啡液,讓它在舌面停留,不要急吞。酸質在兩側、甜感在中間、苦味在舌根——位置感會幫你分類味道。

## 第三步:記下四個詞

- **酸質**:明亮還是圓潤
- **甜感**:焦糖、蜂蜜或無
- **醇厚度**:像茶還是像油
- **尾韻**:吞後留在口中的香氣持續幾秒

## 練習節奏

每天同一支豆、同一種沖法,連續七天記錄四個詞,變化會自己浮現。烘焙度與沖法都會改變這些感受,可搭配[烘焙度怎麼選](/blog/roast-levels-explained)與[萃取與金杯準則](/blog/extraction-golden-cup)交叉理解。

先黑後奶:牛奶會壓低酸質感知,糖會蓋掉缺陷。練出辨識力之後,再加奶或糖也不遲。');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-coffee-tasting-guide', 'en', 'Coffee Tasting Guide for Beginners', 'Taste in a fixed order: nose first, then tongue, then mouthfeel. Log four words — acidity, sweetness, body, finish — and flavors become describable within weeks.', 'Not tasting flavors is not a talent issue — it is a method issue. Cupping follows a fixed order: **nose first, tongue second, mouthfeel third**, and each step has a clear checklist.

## Step One: Smell

Smear the wet aromas right after brewing. Dry grounds lean nutty and cocoa; wet aromas start showing florals and fruit acids. Train with two anchors — jasmine for floral, citrus for fruit — and hunt one at a time.

## Step Two: Sip

Slurp a spoonful so the coffee coats your tongue; do not swallow immediately. Acidity registers on the sides, sweetness in the middle, bitterness at the back. Position helps you classify taste.

## Step Three: Log Four Words

- **Acidity**: bright or rounded
- **Sweetness**: caramel, honey, or none
- **Body**: tea-like or oily
- **Finish**: how long the aroma lingers after swallowing

## A Practice Rhythm

Brew the same coffee the same way for seven days and log the four words; changes surface on their own. Roast level and brew method both reshape these perceptions — pair this with [Roast Levels Explained](/blog/roast-levels-explained) and [Extraction & the Golden Cup](/blog/extraction-golden-cup).

Black first, milk later: milk dampens acidity perception and sugar masks flaws. Train recognition first; add milk or sugar whenever you like afterwards.');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-coffee-tasting-guide', 'ms-MY', 'Panduan Merasa Kopi untuk Pemula', 'Merasa ikut urutan tetap: hidung dulu, lidah, kemudian tekstur. Catat empat perkataan — keasidan, kemanisan, badan, penamat — dan rasa menjadi boleh diterangkan dalam minggu.', 'Tidak dapat rasa bukan isu bakat — ia isu kaedah. Cupping ikut urutan tetap: **hidung dulu, lidah kedua, tekstur ketiga**, setiap langkah ada senarai semak jelas.

## Langkah Satu: Bau

Cium aroma basah sebaik sahaja menyeduh. Serbuk kering condong kepada kacang dan koko; aroma basah mula memaparkan bunga dan asid buah. Latih dengan dua titik acuan — melati untuk bunga, sitrus untuk buah.

## Langkah Dua: Seruput

Seruput supaya kopi melapisi lidah; jangan telan segera. Keasidan terasa di sisi, kemanisan di tengah, kepahitan di belakang. Kedudukan membantu mengklasifikasi rasa.

## Langkah Tiga: Catat Empat Perkataan

- **Keasidan**: cerah atau bulat
- **Kemanisan**: karamel, madu, atau tiada
- **Badan**: seperti teh atau seperti minyak
- **Penamat**: berapa lama aroma kekal setelah telan

## Rentak Latihan

Seduh kopi sama cara selama tujuh hari dan catat empat perkataan; perubahan akan muncul sendiri. Tahap sangrai dan kaedah seduhan membentuk persepsi ini — padankan dengan [Tahap Sangrai](/blog/roast-levels-explained) dan [Ekstraksi & Cawan Emas](/blog/extraction-golden-cup).

Hitam dulu, susu kemudian: susu menekan persepsi keasidan dan gula menyamar kecacatan.');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-coffee-tasting-guide', 'id-ID', 'Panduan Mencicipi Kopi untuk Pemula', 'Mencicipi dengan urutan tetap: hidung dulu, lidah, lalu tekstur. Catat empat kata — acidity, kemanisan, body, finish — dan rasa jadi bisa dijelaskan dalam hitungan minggu.', 'Tidak bisa merasakan rasa bukan isu bakat — ini isu metode. Cupping mengikuti urutan tetap: **hidung dulu, lidah kedua, tekstur ketiga**, tiap langkah ada checklist jelas.

## Langkah Satu: Cium

Cium aroma basah segera setelah menyeduh. Bubuk kering condong ke kacang dan cokelat; aroma basah mulai menampilkan bunga dan asam buah. Latih dengan dua jangkar — melati untuk bunga, jeruk untuk buah.

## Langkah Dua: Seruput

Seruput agar kopi melapisi lidah; jangan langsung telan. Acidity terasa di samping, kemanisan di tengah, kepahitan di belakang. Posisi membantu mengklasifikasi rasa.

## Langkah Tiga: Catat Empat Kata

- **Acidity**: cerah atau bulat
- **Kemanisan**: karamel, madu, atau tidak ada
- **Body**: seperti teh atau seperti minyak
- **Finish**: berapa lama aroma bertahan setelah telan

## Ritme Latihan

Seduh kopi yang sama dengan cara sama selama tujuh hari dan catat empat kata; perubahan akan muncul sendiri. Tingkat sangrai dan metode seduh membentuk persepsi ini — padukan dengan [Tingkat Sangrai](/blog/roast-levels-explained) dan [Ekstraksi & Golden Cup](/blog/extraction-golden-cup).

Hitam dulu, susu nanti: susu menekan persepsi acidity dan gula menutupi cacat.');

INSERT OR REPLACE INTO posts (id, slug, status, category, cover_image_url, author_email, published_at, created_at, updated_at, faq) VALUES ('kb-caffeine-and-coffee', 'kb-caffeine-and-coffee', 'published', 'tasting', NULL, NULL, 1797114600, 1797114600, 1797114600, '{"zh-Hant": [{"q": "一杯咖啡含有多少咖啡因?", "a": "依沖煮方式而異:手沖 V60 約 80–120mg、義式單份濃縮約 60mg、大杯美式(473ml)約 150mg。羅布斯塔豆的咖啡因約是阿拉比卡的兩倍。"}, {"q": "一天喝多少是安全範圍?", "a": "健康成人一般建議每天不超過 400mg,約當 3–4 杯手沖。懷孕建議降至 200mg 以下,敏感人群可再下調。"}, {"q": "下午還能喝咖啡嗎?", "a": "咖啡因半衰期約 5 小時,下午兩點後建議改低咖啡因或不含咖啡因;對咖啡因敏感的人,中午前喝完更保險。"}], "en": [{"q": "How much caffeine is in a cup of coffee?", "a": "It depends on the brew: pour-over V60 runs about 80–120mg, a single espresso about 60mg, and a 473ml americano around 150mg. Robusta beans carry roughly twice the caffeine of arabica."}, {"q": "How much is safe per day?", "a": "Healthy adults are generally advised to stay under 400mg a day — roughly 3–4 cups of pour-over. Pregnancy guidance drops this to 200mg, and sensitive people may want less."}, {"q": "Can I drink coffee in the afternoon?", "a": "Caffeine''s half-life is about 5 hours, so after 2 p.m. consider decaf or caffeine-free. If you are sensitive, finish before noon to protect sleep."}], "ms-MY": [{"q": "Berapa banyak kafein dalam secawan kopi?", "a": "Bergantung pada kaedah: tuang V60 kira-kira 80–120mg, espresso tunggal kira-kira 60mg, dan americano 473ml kira-kira 150mg. Biji robusta mengandungi kira-kira dua kali ganda kafein arabica."}, {"q": "Berapa banyak selamat sehari?", "a": "Dewasa sihat dinasihatkan kekal bawah 400mg sehari — kira-kira 3–4 cawan tuang. Panduan kehamilan turun kepada 200mg, dan orang sensitif mungkin mahu kurang."}, {"q": "Bolehkah minum kopi pada waktu petang?", "a": "Separuh hayat kafein kira-kira 5 jam, jadi selepas 2 petang pertimbangkan decaf atau bebas kafein. Jika sensitif, habiskan sebelum tengah hari untuk melindungi tidur."}], "id-ID": [{"q": "Berapa banyak kafein dalam secangkir kopi?", "a": "Tergantung metode seduh: tuang V60 sekitar 80–120mg, single espresso sekitar 60mg, dan americano 473ml sekitar 150mg. Biji robusta mengandung sekitar dua kali lipat kafein arabica."}, {"q": "Berapa banyak yang aman per hari?", "a": "Dewasa sehat umumnya disarankan di bawah 400mg per hari — sekitar 3–4 cawan tuang. Anjuran kehamilan turun ke 200mg, dan orang sensitif mungkin ingin lebih sedikit."}, {"q": "Bisakah minum kopi di sore hari?", "a": "Waktu paruh kafein sekitar 5 jam, jadi setelah jam 2 sore pertimbangkan decaf atau bebas kafein. Jika sensitif, selesaikan sebelum tengah hari untuk melindungi tidur."}]}');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-caffeine-and-coffee', 'zh-Hant', '咖啡因與咖啡:一天喝多少才剛好', '一杯手沖含約 80–120mg 咖啡因、義式單份約 60mg;健康成人每天建議不超過 400mg,約當 3–4 杯,下午兩點後改喝低咖啡因更穩。', '咖啡因是咖啡最有感的成分,但量多少其實有公式:**品種、沖煮方式與杯量**共同決定。知道數字,就能決定今天喝第幾杯。

## 一杯到底有多少咖啡因

- **手沖 V60(240ml)**:約 80–120mg
- **義式濃縮單份(36ml)**:約 60mg
- **大杯美式(473ml)**:約 150mg
- **低咖啡因豆**:仍殘留約 2–5mg,不是零

羅布斯塔的咖啡因約是阿拉比卡的兩倍,所以配方豆明顯更有感。

## 每天的安全上限

健康成人一般建議每天不超過 **400mg**,約當 3–4 杯手沖。孕期建議壓到 **200mg** 以下;對咖啡因敏感(心悸、手抖)的人,再往下修。

## 時間點比杯數更重要

咖啡因半衰期約 **5 小時**:下午三點喝的咖啡,晚上八點還有一半在體內。想睡得好,下午兩點後改低咖啡因;早上喝則建議隔一小時再配早餐,避開空腹心悸。

## 想減量怎麼做

- 一半低咖啡因加一半正常豆,漸進替換
- 濃縮改美式,杯量固定但濃度下降
- 下午換成不含咖啡因的飲法

豆子保存得當,風味與感受都不打折扣,可參考[咖啡豆保存](/blog/storing-coffee-beans)。');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-caffeine-and-coffee', 'en', 'Caffeine & Coffee: How Much Is OK', 'A pour-over holds roughly 80–120mg of caffeine, a single espresso about 60mg. Healthy adults should stay under 400mg a day — about 3–4 cups — and switch to decaf after 2 p.m.', 'Caffeine is the most felt component of coffee, but its amount follows a formula: **variety, brew method, and cup size** decide together. Know the numbers and you can count your cups for the day.

## How Much Is Really in a Cup

- **Pour-over V60 (240ml)**: about 80–120mg
- **Single espresso (36ml)**: about 60mg
- **Large americano (473ml)**: about 150mg
- **Decaf beans**: still retain roughly 2–5mg — not zero

Robusta carries about twice the caffeine of arabica, so blends with robusta hit noticeably harder.

## The Daily Safe Limit

Healthy adults are generally advised to stay under **400mg** a day — roughly 3–4 cups of pour-over. Pregnancy guidance drops this to **200mg**; if you are sensitive (palpitations, jitters), trim further.

## Timing Matters More Than Count

Caffeine''s half-life is about **5 hours**: a 3 p.m. cup is still half active at 8 p.m. To sleep well, switch to decaf after 2 p.m., and consider waiting an hour after waking before your first cup to avoid an empty-stomach jolt.

## How to Taper

- Blend half decaf with half regular and swap gradually
- Trade espresso for americano — same cup, lower concentration
- Swap to caffeine-free drinks in the afternoon

Well-stored beans keep flavor and effect intact — see [Storing Coffee Beans](/blog/storing-coffee-beans).');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-caffeine-and-coffee', 'ms-MY', 'Kafein dalam Kopi: Had Selamat', 'Secawan tuang mengandungi kira-kira 80–120mg kafein, espresso tunggal kira-kira 60mg. Dewasa sihat kekal bawah 400mg sehari — kira-kira 3–4 cawan — dan tukar ke decaf selepas 2 petang.', 'Kafein ialah komponen paling terasa dalam kopi, tetapi jumlahnya ikut formula: **varieti, kaedah seduh, dan saiz cawan** memutuskan bersama. Kenali nombor dan anda boleh mengira cawan anda sehari.

## Berapa Banyak Sebenarnya dalam Secawan

- **Tuang V60 (240ml)**: kira-kira 80–120mg
- **Espresso tunggal (36ml)**: kira-kira 60mg
- **Americano besar (473ml)**: kira-kira 150mg
- **Biji decaf**: masih kekal kira-kira 2–5mg — bukan sifar

Robusta mengandungi kira-kira dua kali ganda kafein arabica, jadi campuran dengan robusta terasa lebih kuat.

## Had Selamat Sehari

Dewasa sihat dinasihatkan kekal bawah **400mg** sehari — kira-kira 3–4 cawan tuang. Panduan kehamilan turun kepada **200mg**; jika sensitif (berdebar, menggigil), kurangkan lagi.

## Masa Penting Lebih daripada Bilangan

Separuh hayat kafein kira-kira **5 jam**: cawan jam 3 petang masih separuh aktif pada jam 8 malam. Untuk tidur baik, tukar ke decaf selepas 2 petang.

## Cara Mengurangkan

- Campur separuh decaf dengan separuh biasa dan tukar beransur
- Tukar espresso kepada americano — cawan sama, kepekatan turun
- Tukar kepada minuman bebas kafein pada waktu petang

Biji yang disimpan baik kekal rasa dan kesannya — lihat [Penyimpanan Biji Kopi](/blog/storing-coffee-beans).');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-caffeine-and-coffee', 'id-ID', 'Kafein dalam Kopi: Batas Aman', 'Secangkir tuang mengandung sekitar 80–120mg kafein, single espresso sekitar 60mg. Dewasa sehat tetap di bawah 400mg per hari — sekitar 3–4 cawan — dan pindah ke decaf setelah jam 2 sore.', 'Kafein adalah komponen paling terasa dalam kopi, tapi jumlahnya mengikuti formula: **varietas, metode seduh, dan ukuran cawan** memutuskan bersama. Kenali angkanya dan Anda bisa menghitung cawan Anda sehari.

## Berapa Banyak Sebenarnya dalam Secangkir

- **Tuang V60 (240ml)**: sekitar 80–120mg
- **Single espresso (36ml)**: sekitar 60mg
- **Americano besar (473ml)**: sekitar 150mg
- **Biji decaf**: tetap menyisakan sekitar 2–5mg — bukan nol

Robusta mengandung sekitar dua kali lipat kafein arabica, jadi blend dengan robusta terasa lebih kuat.

## Batas Aman Sehari

Dewasa sehat umumnya disarankan di bawah **400mg** per hari — sekitar 3–4 cawan tuang. Anjuran kehamilan turun ke **200mg**; jika sensitif (jantung berdebar, gemetar), kurangi lagi.

## Waktu Lebih Penting dari Jumlah

Waktu paruh kafein sekitar **5 jam**: cawan jam 3 sore masih separuh aktif jam 8 malam. Untuk tidur baik, pindah ke decaf setelah jam 2 sore.

## Cara Menurunkan

- Campur separuh decaf dengan separuh biasa dan tukar bertahap
- Ganti espresso dengan americano — cawan sama, konsentrasi turun
- Ganti ke minuman bebas kafein di sore hari

Biji yang tersimpan baik menjaga rasa dan efeknya — lihat [Penyimpanan Biji Kopi](/blog/storing-coffee-beans).');

