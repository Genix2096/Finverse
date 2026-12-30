import { readdirSync, readFileSync } from "node:fs";
import { join } from "node:path";
import { describe, expect, it } from "vitest";
import { axisDomain, formatAxis, formatValue, parseLessonVisual } from "./lesson-visuals";

const bar = { type: "bar", title: "T", unit: "inr", x: ["A", "B"], series: [{ name: "S", values: [1, 2] }] };

describe("parseLessonVisual", () => {
  it("accepts a correct block", () => {
    expect(parseLessonVisual(JSON.stringify(bar))).toEqual(bar);
  });

  it.each([
    ["text that is not JSON", "{oops"],
    ["an unknown type", { ...bar, type: "pie3d" }],
    ["no title", { ...bar, title: "" }],
    ["values that do not match the labels", { ...bar, series: [{ name: "S", values: [1] }] }],
    ["values that are not numbers", { ...bar, series: [{ name: "S", values: [1, "2"] }] }],
    ["more series than there are colours", { ...bar, series: Array(4).fill(bar.series[0]) }],
    ["an unknown calculator", { type: "calculator", title: "T", name: "constructor" }],
    ["a bar that ends before it starts", { type: "timeline", title: "T", unitLabel: "Year", rows: [{ name: "A", start: 2, end: 1 }] }],
  ])("rejects %s", (_, block) => {
    expect(parseLessonVisual(typeof block === "string" ? block : JSON.stringify(block))).toBeNull();
  });

  it("can read every visual in the seeded lessons", () => {
    const folder = join(process.cwd(), "../backend/src/main/resources/db/migration");
    const blocks = readdirSync(folder).flatMap((file) =>
      [...readFileSync(join(folder, file), "utf8").matchAll(/^```visual\r?\n([\s\S]*?)\r?\n```/gm)].map((m) => m[1])
    );
    expect(blocks.length).toBeGreaterThan(0);
    expect(blocks.filter((b) => !parseLessonVisual(b))).toEqual([]);
  });
});

describe("number formats", () => {
  it("writes exact values the Indian way", () => {
    expect(formatValue(20487275, "inr")).toBe("₹2,04,87,275");
    expect(formatValue(-1.44, "percent")).toBe("−1.44%");
  });

  it("shortens values on the axis", () => {
    expect([0, 5000, 135000, 20000000].map((v) => formatAxis(v, "inr"))).toEqual(["₹0", "₹5K", "₹1.35L", "₹2Cr"]);
  });
});

describe("axisDomain", () => {
  it("starts bars at zero, also when every value is negative", () => {
    expect(axisDomain("bar", 90, 100)).toEqual([0, "auto"]);
    expect(axisDomain("bar", -84, -68)).toEqual(["auto", 0]);
  });

  it("moves closer only for a line that changes a little", () => {
    expect(axisDomain("line", 968, 1034)).toEqual(["auto", "auto"]);
    expect(axisDomain("line", 0, 1034)).toEqual([0, "auto"]);
    expect(axisDomain("line", 50, 50)).toEqual([0, "auto"]);
  });
});
