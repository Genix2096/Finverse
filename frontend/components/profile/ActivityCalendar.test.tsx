import { cleanup, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { ActivityCalendar, calendarDays } from "./ActivityCalendar";

describe("calendarDays", () => {
  it("covers the year without gaps, in weeks that start on Monday", () => {
    const days = calendarDays({ from: "2025-12-23", to: "2026-12-22" });
    expect(days).toHaveLength(365);
    expect(days[0]).toEqual({ day: "2025-12-23", week: 0, weekday: 1 }); // a Tuesday
    expect(days[6]).toEqual({ day: "2025-12-29", week: 1, weekday: 0 }); // the next Monday
    expect(days.at(-1)).toEqual({ day: "2026-12-22", week: 52, weekday: 1 });
    expect(new Set(days.map((d) => d.day)).size).toBe(365);
  });

  it("includes 29 February", () => {
    expect(calendarDays({ from: "2028-01-01", to: "2028-12-31" }).map((d) => d.day)).toContain("2028-02-29");
  });
});

describe("ActivityCalendar", () => {
  beforeEach(() => vi.stubGlobal("ResizeObserver", class { observe() {} disconnect() {} }));
  afterEach(cleanup);

  it("marks the active days and says the same in words", () => {
    const { container } = render(
      <ActivityCalendar activity={{ from: "2025-12-23", to: "2026-12-22", activeDays: ["2026-11-30", "2026-12-21", "2026-12-22"] }} />
    );
    expect(screen.getByText("You learned on 3 days in the last 12 months.")).toBeTruthy();
    expect(container.querySelectorAll("[data-active=true]")).toHaveLength(3);
    expect(screen.getByTitle("21 December 2026: active")).toBeTruthy();
    expect(screen.getAllByRole("listitem").map((li) => li.textContent)).toEqual(["November 2026: 1 active", "December 2026: 2 active"]);
  });
});
