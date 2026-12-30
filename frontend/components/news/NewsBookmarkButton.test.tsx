import { cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { newsApi } from "@/lib/news-api";
import { NewsBookmarkButton } from "./NewsBookmarkButton";

vi.mock("@/context/AuthContext", () => ({
  useAuth: () => ({ isAuthenticated: true, user: { id: "user-1" } }),
}));
vi.mock("next/navigation", () => ({ useRouter: () => ({ push: vi.fn() }) }));

describe("NewsBookmarkButton", () => {
  beforeEach(() => {
    vi.spyOn(newsApi, "getBookmarks").mockResolvedValue({ data: [{ articleId: "saved" }] } as never);
    vi.spyOn(newsApi, "addBookmark").mockResolvedValue({} as never);
    vi.spyOn(newsApi, "removeBookmark").mockResolvedValue({} as never);
  });
  afterEach(() => {
    cleanup();
    vi.restoreAllMocks();
  });

  // The page itself comes from a shared cache, which knows nothing about the user
  it("knows what was saved earlier, asks only once, and changes just what was pressed", async () => {
    render(
      <>
        <NewsBookmarkButton articleId="saved" initialBookmarked={false} />
        <NewsBookmarkButton articleId="other" initialBookmarked={false} />
      </>
    );

    expect(await screen.findByRole("button", { name: "Remove bookmark" })).toBeTruthy();
    expect(newsApi.getBookmarks).toHaveBeenCalledOnce();

    fireEvent.click(screen.getByRole("button", { name: "Bookmark article" }));
    await vi.waitFor(() => expect(screen.getAllByRole("button", { name: "Remove bookmark" })).toHaveLength(2));
    expect(newsApi.addBookmark).toHaveBeenCalledExactlyOnceWith("other");

    fireEvent.click(screen.getAllByRole("button", { name: "Remove bookmark" })[0]);
    expect(await screen.findByRole("button", { name: "Bookmark article" })).toBeTruthy();
    expect(newsApi.removeBookmark).toHaveBeenCalledExactlyOnceWith("saved");
  });
});
