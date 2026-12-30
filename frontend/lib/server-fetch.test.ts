import { afterEach, describe, expect, it, vi } from "vitest";
import { loadPageData, serverFetch } from "./server-fetch";

vi.mock("next/navigation", () => ({
  notFound: () => {
    throw new Error("page not found");
  },
}));

const answer = (status: number, data?: unknown) =>
  vi.stubGlobal("fetch", vi.fn().mockResolvedValue(new Response(JSON.stringify({ data }), { status })));

const unreachable = () => vi.stubGlobal("fetch", vi.fn().mockRejectedValue(new TypeError("fetch failed")));

describe("loadPageData", () => {
  afterEach(() => vi.unstubAllGlobals());

  it("returns what the backend sends", async () => {
    answer(200, { title: "Budgeting" });
    expect(await loadPageData("/lessons/budgeting")).toEqual({ title: "Budgeting" });
  });

  it("shows the not found page only if the backend says that it doesn't exist", async () => {
    answer(404);
    await expect(loadPageData("/lessons/nope")).rejects.toThrow("page not found");

    answer(500);
    expect(await loadPageData("/lessons/budgeting")).toBeNull();
    unreachable();
    expect(await loadPageData("/lessons/budgeting")).toBeNull();
  });
});

describe("serverFetch", () => {
  afterEach(() => vi.unstubAllGlobals());

  it("returns null for every failure", async () => {
    answer(404);
    expect(await serverFetch("/news")).toBeNull();
    unreachable();
    expect(await serverFetch("/news")).toBeNull();
  });
});
