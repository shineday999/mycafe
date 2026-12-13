-- 0027: 修正 ms-MY 法壓壺文章標題(原本與 id-ID 完全相同,導致全站 title 重複)
UPDATE post_translations
SET title = 'Panduan French Press di Dapur'
WHERE post_id = (SELECT id FROM posts WHERE slug = 'kb-french-press-guide')
  AND locale = 'ms-MY';
