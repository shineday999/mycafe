-- S41: 知識文章第三波(冷萃、摩卡壺),四語言 + 每語 FAQ
INSERT OR REPLACE INTO posts (id, slug, status, category, cover_image_url, author_email, published_at, created_at, updated_at, faq) VALUES ('kb-cold-brew-guide', 'kb-cold-brew-guide', 'published', 'brewing', NULL, NULL, 1798182207, 1798182207, 1798182207, '{"zh-Hant": [{"q": "冷萃和冰咖啡差在哪?", "a": "冰咖啡是熱沖後冰鎮,保留了熱沖的香氣;冷萃是冷水直接浸泡,酸質更低、口感更圓潤。兩者是不同的萃取法,风風味方向不同。"}, {"q": "冷萃可以用深焙豆嗎?", "a": "可以。深焙豆的焦糖與可可調配冷萃的低酸最穩,苦甜明顯;想保留果香則建議用中焙豆。"}, {"q": "冷萃放久會變更濃嗎?", "a": "不會。濃度在過濾時就底定,放久只有风風風味緩慢退化,建議 7 到 14 天內喝完。"}], "en": [{"q": "How is cold brew different from iced coffee?", "a": "Iced coffee is brewed hot and then chilled, so it keeps the aromatics of hot brewing. Cold brew steeps directly in cool water, which lowers acidity and rounds out the body. They are different extraction methods, and the flavor directions differ."}, {"q": "Can cold brew use dark roast beans?", "a": "Yes. The caramel and cocoa notes of a dark roast are the most stable for low-acid cold brew, with clear bitter-sweet depth. If you want to keep fruit notes, a medium roast is the better choice."}, {"q": "Does cold brew get stronger as it sits?", "a": "No. Strength is set the moment you strain it. Sitting only lets the flavor slowly fade, so it''s best to finish it within 7 to 14 days."}], "ms-MY": [{"q": "Apa bezanya cold brew dengan kopi ais?", "a": "Kopi ais dibancuh dengan air panas kemudian disejukkan, jadi aroma seduhan panasnya masih kekal; cold brew direndam terus dalam air sejuk, keasidannya lebih rendah dan rasanya lebih bulat. Kedua-duanya kaedah ekstraksi yang berbeza dengan arah rasa yang berlainan."}, {"q": "Bolehkah cold brew menggunakan biji kopi sangrai gelap?", "a": "Boleh. Biji sangrai gelap dengan nada karamel dan koko paling stabil untuk cold brew berkeasidan rendah, dengan rasa pahit-manis yang jelas; jika mahu mengekalkan aroma buah, biji sangrai sedang lebih disyorkan."}, {"q": "Adakah cold brew menjadi lebih pekat jika disimpan lama?", "a": "Tidak. Kepekatannya sudah ditetapkan semasa penapisan; penyimpanan lama hanya menurunkan aroma dan rasanya secara perlahan, jadi sebaiknya habiskan dalam tempoh 7 hingga 14 hari."}], "id-ID": [{"q": "Apa bedanya cold brew dan es kopi?", "a": "Es kopi dibuat dengan seduh air panas lalu didinginkan, sehingga aromanya tetap seperti kopi seduh panas; cold brew direndam langsung dalam air dingin, keasaman lebih rendah dan rasanya lebih bulat. Keduanya metode ekstraksi yang berbeda dengan karakter rasa yang berbeda."}, {"q": "Bisakah cold brew memakai biji dark roast?", "a": "Bisa. Biji dark roast dengan sentuhan karamel dan kakao paling stabil untuk cold brew rendah keasaman, dengan pahit-manis yang jelas; kalau ingin aroma buah tetap terasa, sebaiknya pakai biji medium roast."}, {"q": "Apakah cold brew jadi makin pekat kalau disimpan lama?", "a": "Tidak. Konsistensinya sudah ditentukan saat penyaringan; penyimpanan lama hanya membuat aroma dan rasanya perlahan menurun, jadi sebaiknya dihabiskan dalam 7 hingga 14 hari."}]}');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-cold-brew-guide', 'zh-Hant', '冷萃咖啡入門:比例、時間與調整', '冷萃是用冷水長時間浸泡咖啡粉:粗研磨、1:8 粉水比、浸泡 12 到 24 小時,過濾後冷藏可放 7 到 14 天,酸質低、口感圓潤。', '冷萃是把咖啡粉泡在冷水裡 12 到 24 小時的萃取法。低溫讓酸質與苦味物質溶出得慢,成品酸感低、口感圓潤帶甜,適合酸質敏感或怕苦的人。守住比例、時間與溫度三件事,在家用一個玻璃罐就能做。

## 比例與研磨

基本比例是 1:8:咖啡粉 100 克配水 800 毫升,得到的是濃縮液,喝之前再稀釋。研磨要調到粗檔、約像粗海鹽,比法式濾壓再粗一些;磨太細會過萃,又苦又澀。粗細對照見[研磨粗細指南](/blog/grind-size-guide)。

## 時間與溫度

室溫浸泡 12 到 16 小時,或連罐冷藏 16 到 24 小時。時間越短越明亮偏酸,越長越厚實偏苦,第一次建議做 18 小時,取中間值最安全。浸泡途中攪拌一次讓粉全部濕潤即可,不要一直攪。

## 過濾與保存

用濾紙或細濾網過濾 2 到 3 次到完全清澈,裝進密封容器冷藏,可保存 7 到 14 天。豆子本身的新鮮度同樣關鍵,開封後 2 到 4 週內用完最好,方法見[咖啡豆怎麼保存](/blog/storing-coffee-beans)。

## 怎麼喝

濃縮液直接喝偏濃,建議以濃縮液對水或牛奶 1:1 稀釋起手,再按口味調整。冷萃的甜感明顯,加牛奶時通常不需要額外的糖。咖啡因含量見[咖啡因與咖啡](/blog/kb-caffeine-and-coffee),想換豆子可逛[咖啡豆選物](/beans)。');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-cold-brew-guide', 'en', 'Cold Brew Guide: Ratio, Time, Taste', 'Cold brew steeps coffee grounds in cool water for a long time: a coarse grind, a 1:8 coffee-to-water ratio, and 12 to 24 hours of steeping. Strained and refrigerated, it keeps 7 to 14 days, with low acidity and a rounded body.', 'Cold brew is an extraction method that soaks coffee grounds in cool water for 12 to 24 hours. Low temperatures slow the release of acids and bitter compounds, so the result is low in acidity, rounded, and naturally sweet — a good fit if you''re sensitive to acidity or wary of bitterness. Hold three things steady: ratio, time, and temperature. One glass jar is all you need at home.

## Ratio and Grind

The basic ratio is 1:8 — 100 grams of coffee to 800 milliliters of water — which yields a concentrate you dilute before drinking. Set your grinder to coarse, roughly the texture of coarse sea salt, a step coarser than French press; too fine and you over-extract, picking up bitterness and astringency. For a grind-size comparison, see [Grind Size Guide](/blog/grind-size-guide).

## Time and Temperature

Steep at room temperature for 12 to 16 hours, or keep the jar in the fridge for 16 to 24 hours. Shorter steeping reads brighter and more acidic; longer reads heavier and more bitter. For a first batch, 18 hours is a safe middle ground. Stir once during the steep so all the grounds are wet — no need to keep stirring.

## Straining and Storage

Strain through paper or a fine mesh filter 2 to 3 times until completely clear, then seal and refrigerate; it keeps 7 to 14 days. The freshness of the beans matters just as much — best used within 2 to 4 weeks of opening. For how to store them, see [How to Store Coffee Beans](/blog/storing-coffee-beans).

## How to Drink It

Straight, the concentrate is strong. Start by diluting it 1:1 with water or milk, then adjust to taste. Cold brew''s sweetness comes through clearly, so you usually don''t need added sugar with milk. For caffeine levels, see [Caffeine and Coffee](/blog/kb-caffeine-and-coffee); if you''d like to try different beans, browse [Coffee Beans](/beans).');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-cold-brew-guide', 'ms-MY', 'Panduan Cold Brew: Nisbah, Masa, Rasa', 'Cold brew ialah kaedah merendam serbuk kopi dalam air sejuk untuk tempoh panjang: gilingan kasar, nisbah kopi-air 1:8, rendaman 12 hingga 24 jam, selepas ditapis dan disimpan di peti sejuk boleh tahan 7 hingga 14 hari, keasidan rendah dan rasa bulat.', 'Cold brew ialah kaedah ekstraksi dengan merendam serbuk kopi dalam air sejuk selama 12 hingga 24 jam. Suhu rendah membuatkan sebatian asid dan rasa pahit larut dengan lebih perlahan, jadi hasilnya rendah keasidan, rasanya bulat dan manis — sesuai untuk mereka yang sensitif pada keasidan atau kurang senang dengan rasa pahit. Patuhi tiga perkara sahaja: nisbah, masa dan suhu. Dengan satu balang kaca, ia boleh dibuat di rumah.

## Nisbah dan Gilingan

Nisbah asas ialah 1:8 — 100 gram serbuk kopi dengan 800 ml air, menghasilkan konsentrat yang perlu dicairkan sebelum diminum. Gilingan dilaraskan pada tahap kasar, lebih kurang seperti garam laut kasar, sedikit lebih kasar daripada French press; gilingan terlalu halus menyebabkan ekstraksi berlebihan, pahit dan sepat. Panduan tahap gilingan lihat [Panduan Gilingan](/blog/grind-size-guide).

## Masa dan Suhu

Rendaman pada suhu bilik 12 hingga 16 jam, atau balang disimpan di peti sejuk 16 hingga 24 jam. Semakin singkat masanya, semakin terang dan masam rasanya; semakin panjang, semakin pekat dan pahit. Untuk percubaan pertama, 18 jam disyorkan kerana nilai tengah paling selamat. Semasa merendam, kacau sekali sahaja supaya semua serbuk basah — jangan mengacau berulang kali.

## Penapisan dan Penyimpanan

Tapis dengan kertas penapis atau penapis halus 2 hingga 3 kali sehingga benar-benar jernih, masukkan ke dalam bekas kedap udara dan simpan di peti sejuk; boleh tahan 7 hingga 14 hari. Kesegaran biji kopi juga sama penting — sebaik dibuka, gunakan dalam tempoh 2 hingga 4 minggu; caranya lihat [Cara Menyimpan Biji Kopi](/blog/storing-coffee-beans).

## Cara Mengikmati

Konsentrat diminum terus terasa agak pekat, jadi mulakan dengan mencairkan konsentrat menggunakan air atau susu 1:1, kemudian laraskan ikut selera. Cold brew mempunyai rasa manis yang jelas, jadi apabila ditambah susu biasanya tidak memerlukan gula tambahan. Kandungan kafein lihat [Kafein dan Kopi](/blog/kb-caffeine-and-coffee); jika mahu menukar biji kopi, boleh layari [Pilihan Biji Kopi](/beans).');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-cold-brew-guide', 'id-ID', 'Panduan Cold Brew: Rasio, Waktu, Rasa', 'Cold brew adalah metode merendam bubuk kopi dalam air dingin dalam waktu lama: gilingan kasar, rasio kopi-air 1:8, perendaman 12 hingga 24 jam, setelah disaring dan disimpan di kulkas tahan 7 hingga 14 hari, keasaman rendah dan rasa yang bulat.', 'Cold brew adalah metode ekstraksi dengan merendam bubuk kopi dalam air dingin selama 12 hingga 24 jam. Suhu rendah membuat senyawa asam dan rasa pahit larut lebih lambat, sehingga hasilnya rendah keasaman, bulat, dan cenderung manis — cocok bagi yang sensitif terhadap keasaman atau menghindari rasa pahit. Cukup jaga tiga hal: rasio, waktu, dan suhu. Di rumah, Anda hanya butuh satu stoples kaca.

## Rasio dan Tingkat Gilingan

Rasio dasarnya 1:8 — 100 gram bubuk kopi untuk 800 ml air — dan hasilnya adalah ekstrak pekat yang diencerkan sebelum diminum. Gilingan disetel ke level kasar, kira-kira sebesar garam laut kasar, sedikit lebih kasar dari French press; gilingan terlalu halus akan over-extract dan terasa pahit serta sepat. Panduan tingkat gilingan bisa dilihat di [Panduan Ukuran Gilingan](/blog/grind-size-guide).

## Waktu dan Suhu

Perendaman di suhu ruang 12 hingga 16 jam, atau stoplesnya langsung disimpan di kulkas 16 hingga 24 jam. Semakin singkat, rasanya semakin cerah dan asam; semakin lama, semakin tebal dan pahit. Untuk percobaan pertama, 18 jam adalah pilihan paling aman karena berada di titik tengah. Selama perendaman, cukup diaduk satu kali agar seluruh bubuk basah — jangan terus-menerus diaduk.

## Penyaringan dan Penyimpanan

Saring dengan kertas filter atau saringan halus 2 hingga 3 kali sampai benar-benar bening, lalu simpan dalam wadah kedap udara di kulkas; tahan 7 hingga 14 hari. Kesegaran biji kopi juga sama pentingnya — sebaiknya habis dalam 2 hingga 4 minggu setelah dibuka, caranya lihat [Cara Menyimpan Biji Kopi](/blog/storing-coffee-beans).

## Cara Menikmati

Ekstrak pekat bila diminum langsung akan terasa terlalu kuat. Mulailah dengan mengencerkan 1:1 — ekstrak pekat dicampur air atau susu — lalu sesuaikan dengan selera. Cold brew punya rasa manis yang jelas, jadi saat ditambahkan susu biasanya tidak perlu gula tambahan. Kandungan kafein bisa dilihat di [Kafein dan Kopi](/blog/kb-caffeine-and-coffee); ingin mencoba biji lain, silakan lihat [Pilihan Biji Kopi](/beans).');
INSERT OR REPLACE INTO posts (id, slug, status, category, cover_image_url, author_email, published_at, created_at, updated_at, faq) VALUES ('kb-moka-pot-guide', 'kb-moka-pot-guide', 'published', 'brewing', NULL, NULL, 1798182207, 1798182207, 1798182207, '{"zh-Hant": [{"q": "摩卡壺的咖啡和義式濃縮差多少?", "a": "壓力差很多:摩卡壺約 1 到 2 bar,義式機約 9 bar。濃度接近小濃縮,但油脂較少,醇厚度更直白,沒有 厚實的 crema。"}, {"q": "可以用粗研磨嗎?", "a": "建議中細。太粗會水流過快、萃取不足,成品稀薄偏酸;比手沖細、比義式粗最合適。"}, {"q": "下壺可以裝熱水嗎?", "a": "可以。裝熱水能縮短台上時間、減少焦苦味,但開蓋时要避開蒸氣。"}], "en": [{"q": "How different is moka pot coffee from espresso?", "a": "The pressure is very different: a moka pot runs at about 1 to 2 bar, an espresso machine at about 9 bar. Strength is close to a short espresso, but there is less oil and the body is more direct, with no thick crema."}, {"q": "Can I use a coarse grind?", "a": "Medium-fine is best. Too coarse and water passes through too fast, under-extracting the coffee; the result comes out thin and sour. Finer than pour-over, coarser than espresso is the right place."}, {"q": "Can I fill the lower chamber with hot water?", "a": "Yes. Hot water shortens the time on the stove and reduces burnt bitterness, but watch out for steam when you open the lid."}], "ms-MY": [{"q": "Seberapa jauh perbezaan kopi moka pot dengan espresso?", "a": "Tekananannya jauh berbeza: moka pot sekitar 1 hingga 2 bar, mesin espresso sekitar 9 bar. Kepekatannya menghampiri ristretto, tetapi minyaknya lebih sedikit dan body-nya lebih terus-terang, tanpa crema yang tebal."}, {"q": "Bolehkah menggunakan gilingan kasar?", "a": "Disarankan sederhana-halus. Terlalu kasar membuatkan air mengalir terlalu cepat dan ekstrak kurang sempurna, hasilnya cair dan masam; lebih halus daripada pour-over tetapi lebih kasar daripada espresso adalah yang paling sesuai."}, {"q": "Bolehkah bekas bawah diisi air panas?", "a": "Boleh. Air panas memendekkan masa di atas kompor dan mengurangkan rasa pahit terbakar, tetapi berhati-hatilah dengan stim semasa membuka penutup."}], "id-ID": [{"q": "Seberapa jauh perbedaan kopi moka pot dengan espresso?", "a": "Tekanannya jauh berbeda: moka pot sekitar 1 sampai 2 bar, mesin espresso sekitar 9 bar. Konsentrasinya mendekati espresso pendek, tetapi minyaknya lebih sedikit, body-nya lebih lugas, dan tanpa crema yang tebal."}, {"q": "Bolehkah memakai gilingan kasar?", "a": "Disarankan medium-fine. Terlalu kasar membuat air mengalir terlalu cepat dan ekstraksi kurang sempurna, hasilnya encer dan cenderung asam; lebih halus dari pour-over dan lebih kasar dari espresso adalah yang paling pas."}, {"q": "Bolehkah kompartemen bawah diisi air panas?", "a": "Boleh. Air panas memperpendek waktu di atas kompor dan mengurangi rasa pahit gosong, tetapi saat membuka tutup, hindari uap."}]}');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-moka-pot-guide', 'zh-Hant', '摩卡壺入門:爐壓萃取的安全用法', '摩卡壺用爐火蒸氣加壓,把熱水推過咖啡粉:水位低於安全閥、粉填滿不壓實、中低火加熱,出水聲轉為咕噜聲就離火,壓力約 1 到 2 bar。', '摩卡壺是雙腔構造:下壺裝水受熱,蒸氣增壓把熱水往上推過粉槽,咖啡液積在上壺。它靠的是 1 到 2 bar 的蒸氣壓,介於機壓義式的 9 bar 與滴濾之間,濃度接近小濃縮,是家用義式路線的經典器具。

## 裝水與裝粉

下壺裝水,水位要在安全閥下方、寧少勿多,確保閥門不被遮蓋。上壺粉槽填滿咖啡粉後輕抹平,不要壓實;研磨用中細檔,比手沖細、比義式粗。粗細對照見[研磨粗細指南](/blog/grind-size-guide)。

## 火侯與離火時機

用中低火、上壺蓋開著觀察。約 3 到 5 分鐘後開始出液,水流由深褐色連續細流轉為淺色、出現咕噜聲時就離火,用餘温送完最後一段。離火太慢會過萃,帶出焦苦與澀味。

## 清洁與保養

每次用完以熱水沖淨、完全晾干再收納,不要留咖啡油垢。橡膠墊圈約一年或明顯硬化時更換。想比較濃縮邏輯見[義式濃縮基礎](/blog/kb-espresso-basics),想添購器具見[沖煮器具選購](/blog/choosing-brewing-equipment),選豆可逛[咖啡豆選物](/beans)。');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-moka-pot-guide', 'en', 'Moka Pot Guide: Stovetop Brewing', 'A moka pot uses stovetop steam pressure to push hot water through the grounds: keep the water below the safety valve, fill the basket without tamping, heat on medium-low, and take it off the heat once the stream turns to gurgling. Pressure is roughly 1 to 2 bar.', 'A moka pot is a two-chamber device: water sits in the lower boiler, steam builds pressure and pushes hot water up through the coffee basket, and brewed coffee collects in the upper pot. It runs on 1 to 2 bar of steam pressure, somewhere between the 9 bar of a machine espresso and drip brewing, with a strength close to a short espresso. It is the classic tool for the home espresso route.

## Filling Water and Coffee

Fill the lower chamber with water so the level stays below the safety valve — less is safer than more — and make sure the valve is never covered. Fill the upper basket with grounds, then lightly level them; do not tamp. Grind at a medium-fine setting: finer than pour-over, coarser than espresso. For a size comparison, see [Grind Size Guide](/blog/grind-size-guide).

## Heat Level and When to Take It Off

Use medium-low heat and leave the top lid open so you can watch. Coffee begins to flow after about 3 to 5 minutes; when the stream shifts from a steady, dark-brown trickle to a pale flow with a gurgling sound, take it off the heat and let the residual heat finish the last part. Leaving it on too long over-extracts and pulls out burnt bitterness and astringency.

## Cleaning and Care

After each use, rinse with hot water, let it dry completely, then store it; don''t let coffee oils build up. Replace the rubber gasket about once a year, or sooner if it hardens noticeably. For the logic behind espresso, see [Espresso Basics](/blog/kb-espresso-basics); for gear, see [Choosing Brewing Equipment](/blog/choosing-brewing-equipment); for beans, browse [Coffee Bean Selection](/beans).');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-moka-pot-guide', 'ms-MY', 'Panduan Moka Pot: Seduh di Dapur', 'Moka pot menggunakan stim dari api kompor untuk menambah tekanan, menolak air panas melalui serbuk kopi: paras air berada di bawah injap keselamatan, ruang serbuk diisi sehingga penuh tanpa dipadatkan, panaskan dengan api rendah ke sederhana, dan angkat dari api apabila aliran berubah warna dan muncul bunyi gemericik — tekanannya sekitar 1 hingga 2 bar.', 'Moka pot mempunyai struktur dwi-rongga: bekas bawah menampung air yang dipanaskan, stim meningkatkan tekanan dan menolak air panas ke atas melalui ruang serbuk, lalu cecair kopi terkumpul di bekas atas. Ia bergantung pada tekanan stim 1 hingga 2 bar, di antara 9 bar espresso mesin dan penyeduhan drip; kepekatannya menghampiri ristretto, dan ia merupakan alat klasik bagi aliran espresso di rumah.

## Memasukkan Air dan Serbuk Kopi

Isi bekas bawah dengan air; paras air mesti berada di bawah injap keselamatan — lebih baik kurang daripada lebih — supaya injap tidak tertutup. Isi ruang serbuk di bekas atas sehingga penuh, kemudian ratakan ringan sahaja; jangan padatkan. Gunakan gilingan sederhana-halus, lebih halus daripada pour-over tetapi lebih kasar daripada espresso. Perbandingan gilingan boleh dilihat di [Panduan Gilingan](/blog/grind-size-guide).

## Api dan Masa Angkat dari Kompor

Gunakan api rendah ke sederhana, dengan penutup bekas atas dibiarkan terbuka supaya boleh dipantau. Selepas kira-kira 3 hingga 5 minit, cecair mula keluar; apabila aliran halus berwarna coklat tua yang berterusan bertukar kepada warna lebih cerah dan muncul bunyi gemericik, angkat dari api dan biarkan baki haba menyelesaikan aliran terakhir. Angkat terlalu lambat menyebabkan ekstrak berlebihan, memunculkan rasa pahit terbakar dan kesat.

## Pembersihan dan Penjagaan

Selepas setiap penggunaan, bilas dengan air panas, keringkan sepenuhnya sebelum disimpan, dan jangan biarkan lapisan minyak kopi tertinggal. Gasket getah ditukar kira-kira setiap setahun atau apabila jelas mengeras. Untuk membandingkan logik espresso, lihat [Asas Espresso](/blog/kb-espresso-basics); untuk menambah peralatan, lihat [Memilih Peralatan Penyeduhan](/blog/choosing-brewing-equipment); untuk memilih biji kopi, boleh layari [Pilihan Biji Kopi](/beans).');
INSERT OR REPLACE INTO post_translations (post_id, locale, title, excerpt, body_markdown) VALUES ('kb-moka-pot-guide', 'id-ID', 'Panduan Moka Pot: Seduh di Kompor', 'Moka pot memakai uap dari api kompor untuk menaikkan tekanan dan mendorong air panas melewati bubuk kopi: level air di bawah safety valve, bubuk terisi penuh tanpa dipadatkan, panaskan dengan api sedang-rendah, angkat dari api saat suara aliran berubah menjadi gemericik, tekanannya sekitar 1 sampai 2 bar.', 'Moka pot bertingkat dua kompartemen: kompartemen bawah menampung air yang dipanaskan, uap menaikkan tekanan dan mendorong air panas ke atas melewati bak bubuk kopi, lalu cairan kopi terkumpul di kompartemen atas. Alat ini bekerja pada tekanan uap 1 sampai 2 bar, di antara espresso bermesin 9 bar dan metode drip, dengan konsentrasi mendekati espresso pendek, sehingga menjadi perangkat klasik untuk jalur espresso rumahan.

## Mengisi Air dan Bubuk Kopi

Isi air pada kompartemen bawah; level air harus berada di bawah safety valve, lebih baik sedikit daripada berlebih, agar katup tidak tertutup. Isi bak bubuk di kompartemen atas sampai penuh lalu ratakan ringan, jangan dipadatkan; pakai gilingan medium-fine, lebih halus dari pour-over, lebih kasar dari espresso. Perbandingan tingkat gilingan lihat [Panduan Tingkat Gilingan](/blog/grind-size-guide).

## Api dan Momen Mengangkat

Pakai api sedang-rendah, tutup kompartemen atas dibiarkan terbuka agar bisa diamati. Sekitar 3 sampai 5 menit cairan mulai keluar; ketika aliran tipis berwarna cokelat tua berubah menjadi warna terang dan muncul suara gemericik, angkat dari api dan biarkan panas sisa menyelesaikan bagian terakhir. Mengangkat terlalu lambat memicu over-ekstraksi dan memunculkan rasa pahit gosong serta sepat.

## Pembersihan dan Perawatan

Setiap kali dipakai, bilas bersih dengan air panas, keringkan sepenuhnya sebelum disimpan, jangan meninggalkan lapisan minyak kopi. Karet seal diganti sekitar 1 tahun atau saat terlihat mengeras. Ingin membandingkan logika espresso lihat [Dasar Espresso](/blog/kb-espresso-basics), ingin menambah perangkat lihat [Memilih Alat Seduh](/blog/choosing-brewing-equipment), untuk memilih biji bisa melihat [Pilihan Biji Kopi](/beans).');
