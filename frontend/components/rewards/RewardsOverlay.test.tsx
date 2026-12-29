import { act, cleanup, fireEvent, render, screen, waitFor } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { HeaderStreak } from "@/components/layout/HeaderStreak";
import { badge as earned } from "@/components/profile/profile-fixtures";
import * as profileApi from "@/lib/profile-api";
import { gamificationApi } from "@/lib/quiz-api";
import { announceRewards } from "@/lib/rewards";
import type { ProfileProgress } from "@/types/profile";
import { RewardsOverlay } from "./RewardsOverlay";

vi.mock("@/context/AuthContext", () => ({ useAuth: () => ({ user: { id: "u1" } }) }));

const progress = (...badges: ProfileProgress["badges"]) => ({ badges }) as ProfileProgress;

async function open() {
  vi.spyOn(gamificationApi, "getStreak").mockResolvedValue({
    currentStreak: 7, longestStreak: 7, lastActivityDate: null, activeToday: false,
  });
  render(<><HeaderStreak /><RewardsOverlay /></>);
  await screen.findByRole("link", { name: /7 day streak/ });
}

describe("RewardsOverlay", () => {
  beforeEach(open);
  afterEach(cleanup);

  it("counts the streak up once the fire has arrived, and only then shows the badges", async () => {
    act(() => announceRewards({ streak: 8, badges: [earned("1")] }));

    expect(screen.getByRole("status").textContent).toBe("8 day streak!");
    expect(screen.getByRole("link", { name: /7 day streak/ })).toBeTruthy();
    expect(screen.queryByRole("dialog")).toBeNull();

    expect(await screen.findByRole("dialog", { name: "You earned a new badge!" }, { timeout: 4000 })).toBeTruthy();
    // The dialog hides nothing from this query, so the counter can still be read
    expect(screen.getByRole("link", { name: /8 day streak/ })).toBeTruthy();
  });

  it("shows several badges on one card, and goes away with Continue", async () => {
    act(() => announceRewards({ badges: [earned("1"), earned("2")] }));

    expect(screen.getByRole("dialog", { name: "You earned 2 new badges!" })).toBeTruthy();
    expect(screen.getByText("Badge 1")).toBeTruthy();
    expect(screen.getByText("Badge 2")).toBeTruthy();
    fireEvent.click(screen.getByRole("button", { name: "Continue" }));
    expect(screen.queryByRole("dialog")).toBeNull();
  });

  it("starts with the focus on the title, not on a button", () => {
    act(() => announceRewards({ badges: [earned("1")] }));

    expect(document.activeElement?.textContent).toBe("You earned a new badge!");
  });

  it("pins a badge behind the ones that are already pinned", async () => {
    vi.spyOn(profileApi, "getProfileProgress").mockResolvedValue(progress(earned("9", 1), earned("1")));
    const pin = vi.spyOn(profileApi, "pinBadges").mockResolvedValue([]);
    act(() => announceRewards({ badges: [earned("1")] }));

    fireEvent.click(screen.getByRole("button", { name: "Pin Badge 1 to profile" }));

    expect(await screen.findByText("Badge 1 is pinned to your profile.")).toBeTruthy();
    expect(pin).toHaveBeenCalledWith(["9", "1"]);
  });

  it("changes nothing when three badges are pinned already", async () => {
    vi.spyOn(profileApi, "getProfileProgress").mockResolvedValue(progress(earned("7", 1), earned("8", 2), earned("9", 3)));
    const pin = vi.spyOn(profileApi, "pinBadges");
    act(() => announceRewards({ badges: [earned("1")] }));

    fireEvent.click(screen.getByRole("button", { name: "Pin Badge 1 to profile" }));

    expect(await screen.findByText(/already have 3 pinned badges/)).toBeTruthy();
    expect(pin).not.toHaveBeenCalled();
  });

  it("stays quiet when nothing was earned", async () => {
    act(() => announceRewards({ streak: null, badges: [] }));

    await waitFor(() => expect(screen.getByRole("status").textContent).toBe(""));
    expect(screen.queryByRole("dialog")).toBeNull();
  });
});
