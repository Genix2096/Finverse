import { act, cleanup, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { SkeletonSwap } from "./SkeletonSwap";

const swap = (loading: boolean) => (
  <SkeletonSwap loading={loading} skeleton={<p>skeleton</p>}>
    {() => <p>content</p>}
  </SkeletonSwap>
);
const wait = (ms: number) => act(() => vi.advanceTimersByTimeAsync(ms));
/** The status text appears together with the skeleton */
const skeletonIsVisible = () => screen.queryByText("Loading") !== null;

describe("SkeletonSwap", () => {
  beforeEach(() => { vi.useFakeTimers(); });
  afterEach(() => { cleanup(); vi.useRealTimers(); });

  it("never shows a skeleton for a load under 150ms", async () => {
    const { rerender } = render(swap(true));
    await wait(100);
    expect(skeletonIsVisible()).toBe(false);

    rerender(swap(false));
    await wait(0);
    expect(screen.getByText("content")).toBeTruthy();
    await wait(1000);
    expect(skeletonIsVisible()).toBe(false);
  });

  it("keeps a skeleton for at least 300ms once it is visible", async () => {
    const { rerender } = render(swap(true));
    await wait(160);
    expect(skeletonIsVisible()).toBe(true);

    rerender(swap(false));
    await wait(200);
    expect(screen.queryByText("content")).toBeNull();
    await wait(150);
    expect(screen.getByText("content")).toBeTruthy();
  });

  it("shows ready content at once", () => {
    render(swap(false));
    expect(screen.getByText("content")).toBeTruthy();
  });
});
