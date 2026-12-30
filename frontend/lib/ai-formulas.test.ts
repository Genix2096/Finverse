import { describe, expect, it } from "vitest";
import { prepareAiFormulas } from "./ai-formulas";

describe("prepareAiFormulas", () => {
  it("moves a formula on its own line to a block of its own", () => {
    expect(prepareAiFormulas("The formula is:\n\n$$ FV = P \\times r $$\n\nWhere:")).toBe(
      "The formula is:\n\n$$\nFV = P \\times r\n$$\n\nWhere:"
    );
    expect(prepareAiFormulas("\\[ A = P(1 + r)^n \\]")).toBe("$$\nA = P(1 + r)^n\n$$");
    expect(prepareAiFormulas("\\[\nA = P\n\\]")).toBe("$$\nA = P\n$$");
  });

  it("keeps a formula inside a sentence or list item there", () => {
    expect(prepareAiFormulas("Here $$ a = b $$ applies")).toBe("Here $$a = b$$ applies");
    expect(prepareAiFormulas("- \\(P\\) is the amount and $r$ the rate")).toBe(
      "- $P$ is the amount and $r$ the rate"
    );
  });

  it("does not take money for a formula", () => {
    expect(prepareAiFormulas("From $100 to $200, or $5-$10")).toBe("From \\$100 to \\$200, or \\$5-\\$10");
    expect(prepareAiFormulas("It costs $40 billion.")).toBe("It costs \\$40 billion.");
    expect(prepareAiFormulas("Already \\$5")).toBe("Already \\$5");
  });

  it("leaves code alone", () => {
    expect(prepareAiFormulas("Use `$x$` or\n```\n$y = 1\n```")).toBe("Use `$x$` or\n```\n$y = 1\n```");
  });

  it("escapes an ampersand in the words of a formula", () => {
    expect(prepareAiFormulas("$\\text{Food & Rent}$")).toBe("$\\text{Food \\& Rent}$");
  });
});
