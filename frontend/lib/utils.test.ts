import { describe, expect, it } from "vitest";
import { formatCurrency, formatNumber, plural } from "@/lib/utils";

describe("number formatting", () => {
  it("uses Indian grouping whatever the browser language is", () => {
    expect(formatNumber(100000)).toBe("1,00,000");
    expect(formatNumber(999)).toBe("999");
    expect(formatCurrency(2500000)).toBe("₹25,00,000");
  });
});

describe("plural", () => {
  it.each([
    [0, "0 days"],
    [1, "1 day"],
    [2, "2 days"],
    [100000, "1,00,000 days"],
  ])("%i", (count, text) => expect(plural(count, "day")).toBe(text));

  it("takes words with a plural of their own", () => {
    expect(plural(2, "quiz", "quizzes")).toBe("2 quizzes");
  });
});
