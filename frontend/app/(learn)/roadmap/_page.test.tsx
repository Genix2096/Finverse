import { cleanup, fireEvent, render, screen, waitFor } from "@testing-library/react";
import { afterEach, describe, expect, it, vi } from "vitest";
import RoadmapPage from "./_page";

const user = vi.hoisted(() => ({ id: "asha" }));

vi.mock("@/context/AuthContext", () => ({ useAuth: () => ({ user, isLoading: false }) }));
vi.mock("next/navigation", () => ({ usePathname: () => "/roadmap" }));
vi.mock("@/lib/roadmap-api", () => ({
  getLearningPaths: () => Promise.resolve([]),
  getRoadmap: () => Promise.reject(new Error("not needed here")),
  getRecommendation: () => Promise.reject(new Error("not needed here")),
  getWeakTopics: () => Promise.reject(new Error("not needed here")),
  getOnboardingStatus: () => Promise.resolve({ completed: false }),
}));

const setupWindow = () => screen.queryByRole("dialog");

describe("the roadmap's setup questions", () => {
  afterEach(() => {
    cleanup();
    localStorage.clear();
    user.id = "asha";
  });

  it("open by themselves until the user closes them once", async () => {
    render(<RoadmapPage />);
    // The window listens for Escape from the moment it takes the focus, slightly after it appears
    await waitFor(() => expect(setupWindow()?.contains(document.activeElement)).toBe(true));
    fireEvent.keyDown(document, { key: "Escape" });
    await waitFor(() => expect(setupWindow()).toBeNull());
    cleanup();

    render(<RoadmapPage />);
    const start = await screen.findByRole("button", { name: /Start/ });
    expect(setupWindow()).toBeNull();

    fireEvent.click(start);
    await waitFor(() => expect(setupWindow()).not.toBeNull());
  });

  it("still open for another user of the same browser", async () => {
    localStorage.setItem("finverse_roadmap_setup", "asha");
    user.id = "ravi";
    render(<RoadmapPage />);
    await waitFor(() => expect(setupWindow()).not.toBeNull());
  });
});
