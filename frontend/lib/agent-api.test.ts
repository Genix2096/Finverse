import { beforeEach, describe, expect, it, vi } from "vitest";
import { getAgentOverview, runAgent } from "@/lib/agent-api";
import { getStoredUser, setStoredUser } from "@/lib/auth";
import type { UserProfile } from "@/types/auth";

describe("agent-api", () => {
  beforeEach(() => {
    localStorage.clear();
    setStoredUser({ id: "u1" } as UserProfile);
    document.cookie = "XSRF-TOKEN=csrf";
  });

  it("returns the data and sends no body when running the agent", async () => {
    const fetchMock = vi.fn<typeof fetch>(
      async () => new Response(JSON.stringify({ success: true, data: { recommendations: [] } }))
    );
    vi.stubGlobal("fetch", fetchMock);

    expect(await runAgent()).toEqual({ recommendations: [] });

    const [url, init] = fetchMock.mock.calls[0];
    expect(url).toMatch(/\/agent\/run$/);
    expect(init?.method).toBe("POST");
    expect(init?.body).toBeUndefined();
  });

  it("fails like every other API call", async () => {
    vi.stubGlobal(
      "fetch",
      async () => new Response(JSON.stringify({ message: "Unauthorized" }), { status: 401 })
    );

    await expect(getAgentOverview()).rejects.toMatchObject({ name: "ApiError", status: 401 });
    expect(getStoredUser()).toBeNull();
  });
});
