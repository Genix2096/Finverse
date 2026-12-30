import { cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import * as dictionaryApi from "@/lib/dictionary-api";
import * as learnApi from "@/lib/learn-api";
import { newsApi } from "@/lib/news-api";
import SavedPage from "./_page";

const lesson = {
  id: "l1",
  slug: "what-is-a-sip",
  title: "What is a SIP",
  categorySlug: "investing",
  categoryName: "Investing",
  estimatedReadingTime: 6,
};

describe("SavedPage", () => {
  beforeEach(() => {
    vi.spyOn(learnApi, "getBookmarks").mockResolvedValue([{ id: "b1", lesson, createdAt: "" }] as never);
    vi.spyOn(learnApi, "removeBookmark").mockResolvedValue();
    vi.spyOn(newsApi, "getBookmarks").mockResolvedValue({ data: [] } as never);
    vi.spyOn(dictionaryApi, "getDictionaryBookmarks").mockResolvedValue([
      { id: "b2", termId: "t1", termSlug: "sip", termName: "SIP", category: "Investing", difficulty: "BEGINNER" },
    ] as never);
  });
  afterEach(() => {
    cleanup();
    vi.restoreAllMocks();
  });

  it("lists what was saved, and removes it", async () => {
    render(<SavedPage />);

    const link = await screen.findByRole("link", { name: /What is a SIP/ });
    expect(link.getAttribute("href")).toBe("/learn/investing/what-is-a-sip");
    fireEvent.click(screen.getByRole("button", { name: /Remove "What is a SIP"/ }));

    expect(await screen.findByText("Nothing saved here yet")).toBeTruthy();
    expect(learnApi.removeBookmark).toHaveBeenCalledExactlyOnceWith("l1");
    fireEvent.click(screen.getByRole("button", { name: "Dictionary terms (1)" }));
    expect(screen.getByRole("link", { name: /SIP/ }).getAttribute("href")).toBe("/dictionary/sip");
  });

  it("keeps an item that couldn't be removed", async () => {
    vi.mocked(learnApi.removeBookmark).mockRejectedValue(new Error("offline"));
    render(<SavedPage />);
    fireEvent.click(await screen.findByRole("button", { name: /Remove "What is a SIP"/ }));

    expect((await screen.findByRole("alert")).textContent).toMatch(/couldn't be removed/);
    expect(screen.getByRole("link", { name: /What is a SIP/ })).toBeTruthy();
  });

  it("offers to try again after an error", async () => {
    vi.mocked(newsApi.getBookmarks).mockRejectedValueOnce(new Error("offline"));
    render(<SavedPage />);
    fireEvent.click(await screen.findByRole("button", { name: "Try again" }));

    expect(await screen.findByRole("link", { name: /What is a SIP/ })).toBeTruthy();
  });
});
