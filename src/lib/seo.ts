const CJK_LOCALES = new Set(["zh-Hant"]);

function titleMax(locale: string): number {
  return CJK_LOCALES.has(locale) ? 40 : 60;
}

function descMin(locale: string): number {
  return CJK_LOCALES.has(locale) ? 25 : 50;
}

function descMax(locale: string): number {
  return CJK_LOCALES.has(locale) ? 90 : 160;
}

function truncate(text: string, max: number): string {
  return text.length > max ? text.slice(0, max - 1) + "…" : text;
}

// 西文截斷:優先在逗號分句處切,保留可辨識的完整子句
function truncateWestern(text: string, max: number): string {
  const head = text.slice(0, max);
  const comma = head.lastIndexOf(",");
  if (comma >= 20) return head.slice(0, comma).trim();
  const lastSpace = head.lastIndexOf(" ");
  const kept = lastSpace > 2 ? head.slice(0, lastSpace) : head;
  return kept.replace(/[\s,]+$/, "") + "…";
}

export function seoTitle(
  parts: Array<string | null | undefined>,
  locale: string,
): string {
  const clean = parts
    .filter((p): p is string => typeof p === "string" && p.trim().length > 0)
    .map((p) => p.trim());
  const joined = clean.join(" — ");
  const max = titleMax(locale);
  if (joined.length <= max) return joined;

  if (!CJK_LOCALES.has(locale)) {
    // 西文:主題段放得下就只用主題,捨棄站名 —— 否則兩頁前綴相同的商品名
    // 會被截成完全一樣的標題
    const subject = clean[0];
    if (subject.length <= max) return subject;
    return truncateWestern(subject, max);
  }

  let longestIdx = 0;
  clean.forEach((p, i) => {
    if (p.length > clean[longestIdx].length) longestIdx = i;
  });
  const longest = clean[longestIdx];
  const budget = max - (joined.length - longest.length);
  if (budget < 4) return truncate(joined, max);

  clean[longestIdx] = longest.slice(0, budget - 1) + "…";
  return clean.join(" — ");
}

export function metaDescription(
  candidates: Array<string | null | undefined>,
  locale: string,
): string {
  const clean = candidates
    .filter((c): c is string => typeof c === "string" && c.trim().length > 0)
    .map((c) => c.trim().replace(/\s+/g, " "));
  const min = descMin(locale);
  const max = descMax(locale);

  const pick = clean.find((c) => c.length >= min);
  if (pick) return truncate(pick, max);

  if (clean.length === 0) return "";
  let joined = clean[0];
  for (const c of clean.slice(1)) {
    if (joined.length >= min) break;
    joined = `${joined} ${c}`;
  }
  return truncate(joined, max);
}
