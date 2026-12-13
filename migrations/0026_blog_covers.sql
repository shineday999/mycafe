-- 0026: blog 文章封面圖(依分類指派 /images/blog/<slug>.jpg)
-- 冪等:UPDATE ... WHERE slug = ?

UPDATE posts SET cover_image_url = '/images/blog/choosing-brewing-equipment.jpg' WHERE slug = 'choosing-brewing-equipment';
UPDATE posts SET cover_image_url = '/images/blog/coffee-origins-guide.jpg' WHERE slug = 'coffee-origins-guide';
UPDATE posts SET cover_image_url = '/images/blog/ethiopia-coffee-origin.jpg' WHERE slug = 'ethiopia-coffee-origin';
UPDATE posts SET cover_image_url = '/images/blog/grind-size-guide.jpg' WHERE slug = 'grind-size-guide';
UPDATE posts SET cover_image_url = '/images/blog/kb-caffeine-and-coffee.jpg' WHERE slug = 'kb-caffeine-and-coffee';
UPDATE posts SET cover_image_url = '/images/blog/kb-coffee-tasting-guide.jpg' WHERE slug = 'kb-coffee-tasting-guide';
UPDATE posts SET cover_image_url = '/images/blog/kb-coffee-varieties-guide.jpg' WHERE slug = 'kb-coffee-varieties-guide';
UPDATE posts SET cover_image_url = '/images/blog/kb-espresso-basics.jpg' WHERE slug = 'kb-espresso-basics';
UPDATE posts SET cover_image_url = '/images/blog/kb-extraction-golden-cup.jpg' WHERE slug = 'kb-extraction-golden-cup';
UPDATE posts SET cover_image_url = '/images/blog/kb-french-press-guide.jpg' WHERE slug = 'kb-french-press-guide';
UPDATE posts SET cover_image_url = '/images/blog/pour-over-v60-basics.jpg' WHERE slug = 'pour-over-v60-basics';
UPDATE posts SET cover_image_url = '/images/blog/roast-levels-explained.jpg' WHERE slug = 'roast-levels-explained';
UPDATE posts SET cover_image_url = '/images/blog/storing-coffee-beans.jpg' WHERE slug = 'storing-coffee-beans';
UPDATE posts SET cover_image_url = '/images/blog/washed-vs-natural-process.jpg' WHERE slug = 'washed-vs-natural-process';
