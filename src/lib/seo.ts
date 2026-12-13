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

  let longestIdx = 0;
  clean.forEach((p, i) => {
    if (p.length > clean[longestIdx].length) longestIdx = i;
  });
  const longest = clean[longestIdx];
  const budget = max - (joined.length - longest.length);
  if (budget < 4) return truncate(joined, max);

  let cut: string;
  if (CJK_LOCALES.has(locale)) {
    cut = longest.slice(0, budget - 1) + "…";
  } else {
    const head = longest.slice(0, budget);
    const lastSpace = head.lastIndexOf(" ");
    cut = (lastSpace > 2 ? head.slice(0, lastSpace) : head) + "…";
  }
  clean[longestIdx] = cut;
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
