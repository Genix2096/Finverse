import { describe, expect, it } from "vitest";
import { dateOfBirthProblem, latestDateOfBirth, usernameProblem } from "./profile-rules";

const TODAY = new Date(2026, 11, 22); // 22 December 2026

describe("dateOfBirthProblem", () => {
  it.each([
    ["", "optional"],
    ["2012-12-22", "14 today"],
    ["2000-02-29", "leap day"],
    ["1900-01-01", "oldest allowed"],
  ])("accepts %j (%s)", (date) => {
    expect(dateOfBirthProblem(date, TODAY)).toBeNull();
  });

  it.each([
    ["2012-12-23", /at least 14/],
    ["2026-12-22", /at least 14/],
    ["2026-12-23", /future/],
    ["1899-12-31", /check the year/],
    ["0199-01-01", /check the year/],
  ])("refuses %s", (date, message) => {
    expect(dateOfBirthProblem(date, TODAY)).toMatch(message);
  });

  it("counts someone born on 29 February as 14 from 1 March, like the backend", () => {
    expect(dateOfBirthProblem("2012-02-29", new Date(2026, 1, 28))).not.toBeNull();
    expect(dateOfBirthProblem("2012-02-29", new Date(2026, 2, 1))).toBeNull();
  });

  it("tells the date field where to stop", () => {
    expect(latestDateOfBirth(TODAY)).toBe("2012-12-22");
  });
});

describe("usernameProblem", () => {
  it.each(["abc", "a_1", "a".repeat(20)])("accepts %s", (name) => expect(usernameProblem(name)).toBeNull());
  it.each(["", "ab", "a".repeat(21), "Arjun", "arjun rao", "arjun-rao", "arjún"])("refuses %j", (name) =>
    expect(usernameProblem(name)).not.toBeNull());
});
