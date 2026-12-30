import { describe, expect, it } from "vitest";
import {
  afterTax,
  lumpSum,
  monthlyForGoal,
  monthlySavings,
  realReturn,
  recurringDeposit,
  simpleInterest,
} from "./finance-math";

// The amounts here are the ones the Saving lessons quote
describe("finance maths", () => {
  it("grows a lump sum with and without compounding", () => {
    expect(lumpSum(100000, 10, 30)).toBeCloseTo(1744940, 0);
    expect(simpleInterest(100000, 10, 30)).toBe(400000);
    expect(Math.round(lumpSum(120000, 6.5, 1, 4))).toBe(127992);
  });

  it("adds up monthly savings and recurring deposits", () => {
    expect(monthlySavings(5000, 0, 12)).toBe(60000);
    expect(Math.round(monthlySavings(12000, 6.5, 60))).toBe(852681);
    expect(Math.round(recurringDeposit(10000, 6.5, 12))).toBe(124286);
  });

  it("finds the monthly amount that reaches a goal", () => {
    expect(monthlyForGoal(60000, 0, 12)).toBe(5000);
    expect(monthlySavings(monthlyForGoal(300000, 6.5, 24), 6.5, 24)).toBeCloseTo(300000, 5);
  });

  it("takes tax and inflation off a return", () => {
    expect(afterTax(6.5, 20.8)).toBeCloseTo(5.148, 3);
    expect(realReturn(afterTax(6.5, 20.8), 6)).toBeCloseTo(-0.8, 2);
    expect(realReturn(7.1, 6)).toBeCloseTo(1.04, 2);
  });
});
