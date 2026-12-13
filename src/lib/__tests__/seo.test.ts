import { describe, it, expect } from "vitest";
import { seoTitle, metaDescription } from "../seo";

describe("seoTitle", () => {
  it("中文標題在 40 字內原樣組出", () => {
    expect(seoTitle(["喝三杯咖啡", "精選咖啡"], "zh-Hant")).toBe(
      "喝三杯咖啡 — 精選咖啡",
    );
  });

  it("中文標題過長時截斷最長的部分並加刪節號", () => {
    const long =
      "衣索比亞肯亞哥倫比亞衣索比亞肯亞哥倫比亞產區風味完整入門指南與品種介紹";
    const title = seoTitle([long, "喝三杯咖啡"], "zh-Hant");
    expect(title.length).toBeLessThanOrEqual(40);
    expect(title).toContain("喝三杯咖啡");
    expect(title).toContain("…");
  });

  it("西文標題過長時在單詞邊界截斷並捨棄站名", () => {
    const title = seoTitle(
      [
        "Colombia Cauca Finca El Paraiso Double Anaerobic Peach Lychee Light Roast",
        "Three Cups Coffee",
      ],
      "en",
    );
    expect(title.length).toBeLessThanOrEqual(60);
    expect(title).toContain("…");
    expect(title).not.toContain("Three Cups Coffee");
  });

  it("西文主題放得下時保留完整主題,不加站名", () => {
    const title = seoTitle(
      ["Specialty Coffee, Natural Ethiopia Guji Hangadhi", "Three Cups Coffee"],
      "en",
    );
    expect(title).toBe("Specialty Coffee, Natural Ethiopia Guji Hangadhi");
  });

  it("前綴相同的長標題截斷後仍可分辨", () => {
    const a = seoTitle(
      [
        "Specialty Coffee, Natural Ethiopia Guji Hangadhi, Light-Medium Roast",
        "Three Cups Coffee",
      ],
      "en",
    );
    const b = seoTitle(
      [
        "Specialty Coffee, Natural Ethiopia Guji Hambella Goro Bedessa G1, Light-Medium Roast",
        "Three Cups Coffee",
      ],
      "en",
    );
    expect(a).not.toBe(b);
    expect(a.length).toBeLessThanOrEqual(60);
    expect(b.length).toBeLessThanOrEqual(60);
  });

  it("忽略空值與空白字串", () => {
    expect(seoTitle([null, "", "  ", "Only"], "en")).toBe("Only");
  });

  it("前綴相同的長標題截斷後仍可分辨", () => {
    const a = seoTitle(
      ["Specialty Coffee, Natural Ethiopia Guji Blend", "Three Cups Coffee"],
      "en",
    );
    const b = seoTitle(
      ["Specialty Coffee, Natural Ethiopia Guji, Washed", "Three Cups Coffee"],
      "en",
    );
    expect(a).not.toBe(b);
    expect(a.length).toBeLessThanOrEqual(60);
    expect(b.length).toBeLessThanOrEqual(60);
  });
});

describe("metaDescription", () => {
  it("選擇第一個達標長度的候選描述", () => {
    const short = "太短";
    const good =
      "喝三杯咖啡精選衣索比亞與哥倫比亞的精品咖啡豆，附清楚風味說明。";
    expect(metaDescription([short, good], "zh-Hant")).toBe(good);
  });

  it("所有候選都太短時串接湊足長度", () => {
    const result = metaDescription(
      ["精選咖啡豆與沖煮器具", "附清楚風味說明", "新手也能安心選購"],
      "zh-Hant",
    );
    expect(result.length).toBeGreaterThanOrEqual(25);
  });

  it("超過上限時截斷加刪節號", () => {
    const result = metaDescription(["a".repeat(200)], "en");
    expect(result.length).toBe(160);
    expect(result.endsWith("…")).toBe(true);
  });

  it("空候選回傳空字串", () => {
    expect(metaDescription([null, "", undefined], "en")).toBe("");
  });

  it("壓縮描述内的多余空白", () => {
    const result = metaDescription(["多餘 空白  內文 ".repeat(8)], "en");
    expect(result.includes("  ")).toBe(false);
  });
});
