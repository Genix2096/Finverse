import { cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { api } from "@/lib/api";
import { BookmarkButton } from "./BookmarkButton";

vi.mock("@/lib/auth", async (original) => ({
  ...(await original<typeof import("@/lib/auth")>()),
  getStoredUser: () => ({ id: "user-1" }),
}));

const show = (initialBookmarked: boolean) =>
  render(<BookmarkButton lessonId="lesson-1" initialBookmarked={initialBookmarked} />);

describe("BookmarkButton", () => {
  beforeEach(() => {
    vi.spyOn(api, "post").mockResolvedValue({} as never);
    vi.spyOn(api, "delete").mockResolvedValue({} as never);
  });
  afterEach(() => {
    cleanup();
    vi.restoreAllMocks();
  });

  it("shows a lesson saved earlier as saved, and removes it when pressed", async () => {
    show(true);
    fireEvent.click(screen.getByRole("button", { name: "Remove bookmark" }));

    expect(await screen.findByRole("button", { name: "Bookmark this lesson" })).toBeTruthy();
    expect(api.delete).toHaveBeenCalledExactlyOnceWith("/bookmarks/lesson-1");
    expect(api.post).not.toHaveBeenCalled();
  });

  it("saves a lesson that is not saved yet", async () => {
    show(false);
    fireEvent.click(screen.getByRole("button", { name: "Bookmark this lesson" }));

    expect(await screen.findByRole("button", { name: "Remove bookmark" })).toBeTruthy();
    expect(api.post).toHaveBeenCalledExactlyOnceWith("/bookmarks", { lessonId: "lesson-1" });
  });
});
