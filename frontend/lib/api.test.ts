import { beforeEach, describe, expect, it, vi } from "vitest";
import { api, ApiError } from "@/lib/api";
import { getStoredUser, SESSION_EXPIRED_EVENT, setStoredUser, startLogin } from "@/lib/auth";
import type { UserProfile } from "@/types/auth";

const user = (id: string) => ({ id }) as UserProfile;

function stubFetch(status: number, body: unknown) {
  const fetchMock = vi.fn<typeof fetch>(
    async () => new Response(typeof body === "string" ? body : JSON.stringify(body), { status })
  );
  vi.stubGlobal("fetch", fetchMock);
  return fetchMock;
}

describe("api", () => {
  beforeEach(() => {
    localStorage.clear();
    document.cookie = "XSRF-TOKEN=; max-age=0";
  });

  it("reads through this website, without a CSRF token", async () => {
    const fetchMock = stubFetch(200, { success: true, data: 7 });

    const res = await api.get<number>("/xp");

    expect(res.data).toBe(7);
    expect(fetchMock).toHaveBeenCalledOnce();
    expect(fetchMock.mock.calls[0][0]).toBe("/api/xp");
    expect(fetchMock.mock.calls[0][1]?.headers).not.toHaveProperty("X-XSRF-TOKEN");
  });

  it("sends the CSRF token with changes, fetching it only once", async () => {
    const fetchMock = vi.fn<typeof fetch>(async (url) => {
      if (url === "/api/auth/csrf") {
        document.cookie = "XSRF-TOKEN=abc";
        return new Response(null, { status: 204 });
      }
      return new Response(JSON.stringify({ success: true, data: null }));
    });
    vi.stubGlobal("fetch", fetchMock);

    await Promise.all([api.post("/a"), api.delete("/b")]);
    await api.put("/c", {});

    const changes = fetchMock.mock.calls.filter(([url]) => url !== "/api/auth/csrf");
    expect(fetchMock.mock.calls.length - changes.length).toBe(1);
    expect(changes).toHaveLength(3);
    for (const [, init] of changes) {
      expect(init?.headers).toMatchObject({ "X-XSRF-TOKEN": "abc" });
    }
  });

  it("throws the status and message the API returned", async () => {
    stubFetch(404, { success: false, message: "Quiz not found" });

    await expect(api.get("/quizzes/nope")).rejects.toMatchObject({
      name: "ApiError",
      status: 404,
      message: "Quiz not found",
    });
  });

  it("throws an ApiError when the answer isn't JSON", async () => {
    stubFetch(502, "<html>Bad gateway</html>");

    await expect(api.get("/quizzes")).rejects.toBeInstanceOf(ApiError);
  });

  it("signs the user out when the API rejects the login", async () => {
    setStoredUser(user("expired"));
    stubFetch(401, { success: false, message: "Unauthorized" });
    const onExpired = vi.fn();
    window.addEventListener(SESSION_EXPIRED_EVENT, onExpired, { once: true });

    await expect(api.get("/users/me")).rejects.toMatchObject({ status: 401 });

    expect(getStoredUser()).toBeNull();
    expect(onExpired).toHaveBeenCalledOnce();
  });

  it("keeps a newer session when an old request is rejected late", async () => {
    setStoredUser(user("old"));
    vi.stubGlobal("fetch", async () => {
      startLogin(user("new"));
      return new Response(JSON.stringify({ success: false }), { status: 401 });
    });

    await expect(api.get("/users/me")).rejects.toMatchObject({ status: 401 });

    expect(getStoredUser()?.id).toBe("new");
  });
});
