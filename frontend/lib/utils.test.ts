import { describe, expect, it } from "vitest";
import { formatCurrency, formatNumber } from "@/lib/utils";

describe("number formatting", () => {
  it("uses Indian grouping whatever the browser language is", () => {
    expect(formatNumber(100000)).toBe("1,00,000");
    expect(formatNumber(999)).toBe("999");
    expect(formatCurrency(2500000)).toBe("₹25,00,000");
  });
});
