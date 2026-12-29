import { act, cleanup, fireEvent, render } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { setStoredUser } from "@/lib/auth";
import * as learnApi from "@/lib/learn-api";
import * as rewards from "@/lib/rewards";
import type { UserProfile } from "@/types/auth";
import type { LessonProgress } from "@/types/learn";
import { ReadingProgress } from "./ReadingProgress";

/** Page of 1000px that can scroll. */
async function scrollTo(y: number) {
  Object.defineProperty(document.documentElement, "scrollHeight", { value: 1000, configurable: true });
  Object.defineProperty(window, "scrollY", { value: y, configurable: true });
  fireEvent.scroll(window);
  await act(() => vi.advanceTimersByTimeAsync(1500));
}

describe("ReadingProgress", () => {
  beforeEach(() => {
    vi.useFakeTimers();
    localStorage.clear();
  });
  afterEach(() => {
    cleanup();
    vi.useRealTimers();
  });

  it("saves how far the reader got, then marks the lesson complete", async () => {
    setStoredUser({ id: "u1" } as UserProfile);
    const save = vi.spyOn(learnApi, "upsertProgress").mockResolvedValue({} as LessonProgress);
    const onComplete = vi.fn();
    render(<ReadingProgress lessonId="l1" onComplete={onComplete} />);

    await scrollTo(400);
    expect(save).toHaveBeenLastCalledWith({
      lessonId: "l1",
      progressPercentage: 40,
      completed: false,
      lastReadPosition: 40,
    });
    expect(onComplete).not.toHaveBeenCalled();

    await scrollTo(1000);
    expect(save).toHaveBeenLastCalledWith(
      expect.objectContaining({ progressPercentage: 100, completed: true })
    );
    expect(onComplete).toHaveBeenCalledOnce();
  });

  it("announces the streak and badges that the lesson earned", async () => {
    setStoredUser({ id: "u1" } as UserProfile);
    const badges = [{ id: "b1" }] as LessonProgress["newBadgesUnlocked"];
    vi.spyOn(learnApi, "upsertProgress").mockResolvedValue({ newStreak: 3, newBadgesUnlocked: badges } as LessonProgress);
    const announce = vi.spyOn(rewards, "announceRewards");
    render(<ReadingProgress lessonId="l1" />);

    await scrollTo(1000);

    expect(announce).toHaveBeenCalledExactlyOnceWith({ streak: 3, badges });
  });

  it("saves nothing for guests", async () => {
    const save = vi.spyOn(learnApi, "upsertProgress");
    render(<ReadingProgress lessonId="l1" />);

    await scrollTo(500);

    expect(save).not.toHaveBeenCalled();
  });
});
