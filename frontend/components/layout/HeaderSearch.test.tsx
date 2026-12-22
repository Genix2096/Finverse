import { act, cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import * as dictionaryApi from "@/lib/dictionary-api";
import * as learnApi from "@/lib/learn-api";
import { HeaderSearch } from "./HeaderSearch";

const push = vi.fn();
vi.mock("next/navigation", () => ({ useRouter: () => ({ push }) }));

const field = () => screen.getByRole("combobox");
const isOpen = () => !field().closest("[inert]");
const pause = () => act(() => vi.advanceTimersByTimeAsync(250));

function type(text: string) {
  fireEvent.change(field(), { target: { value: text } });
}

describe("HeaderSearch", () => {
  beforeEach(() => {
    vi.useFakeTimers();
    push.mockClear();
    Element.prototype.scrollIntoView = vi.fn();
    vi.spyOn(learnApi, "searchLessons").mockResolvedValue([
      { id: "l1", slug: "what-is-a-sip", title: "What is a SIP", categorySlug: "investing", categoryName: "Investing" },
    ] as never);
    vi.spyOn(dictionaryApi, "searchDictionary").mockResolvedValue({
      results: [{ id: "t1", slug: "sip", term: "Systematic Investment Plan", abbreviation: "SIP", shortDefinition: "d" }],
    } as never);
  });
  afterEach(() => {
    cleanup();
    vi.useRealTimers();
    vi.restoreAllMocks();
  });

  it.each([
    ["/", { key: "/" }],
    ["Ctrl+K", { key: "k", ctrlKey: true }],
    ["Cmd+K", { key: "k", metaKey: true }],
  ])("opens with %s, and Esc returns focus to where it was", (_, key) => {
    render(<><button>Elsewhere</button><HeaderSearch /></>);
    const elsewhere = screen.getByText("Elsewhere");
    elsewhere.focus();

    fireEvent.keyDown(elsewhere, key);
    expect(isOpen()).toBe(true);
    expect(document.activeElement).toBe(field());

    fireEvent.keyDown(field(), { key: "Escape" });
    expect(isOpen()).toBe(false);
    expect(document.activeElement).toBe(elsewhere);
  });

  it("leaves / alone while the user is typing elsewhere", () => {
    render(<><textarea aria-label="Post" /><HeaderSearch /></>);
    fireEvent.keyDown(screen.getByLabelText("Post"), { key: "/" });
    expect(isOpen()).toBe(false);
  });

  it("moves through lessons and terms with the arrows and opens one with Enter", async () => {
    render(<HeaderSearch />);
    fireEvent.click(screen.getByRole("button", { name: "Search lessons and dictionary" }));
    type("sip");
    await pause();

    expect(screen.getAllByRole("option")).toHaveLength(2);
    expect(field().getAttribute("aria-activedescendant")).toBe("search-lesson-l1");
    fireEvent.keyDown(field(), { key: "ArrowDown" });
    expect(field().getAttribute("aria-activedescendant")).toBe("search-term-t1");
    fireEvent.keyDown(field(), { key: "Enter" });

    expect(push).toHaveBeenCalledExactlyOnceWith("/dictionary/sip");
    expect(isOpen()).toBe(false);
  });

  it("closes on an outside click only when it is empty", async () => {
    render(<><p>Page</p><HeaderSearch /></>);
    fireEvent.click(screen.getByRole("button", { name: "Search lessons and dictionary" }));
    type("sip");
    await pause();
    fireEvent.pointerDown(screen.getByText("Page"));
    expect(isOpen()).toBe(true);
    expect(screen.queryAllByRole("option")).toHaveLength(0);

    type("");
    fireEvent.pointerDown(screen.getByText("Page"));
    expect(isOpen()).toBe(false);
  });

  it("still shows terms, and says so, when lessons can't be searched", async () => {
    vi.spyOn(learnApi, "searchLessons").mockRejectedValue(new Error("offline"));
    render(<HeaderSearch />);
    fireEvent.click(screen.getByRole("button", { name: "Search lessons and dictionary" }));
    type("sip");
    await pause();

    expect(screen.getAllByRole("option")).toHaveLength(1);
    expect(screen.getByText("Lessons couldn't be searched just now.")).toBeTruthy();
  });
});
