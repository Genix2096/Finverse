import { beforeEach, describe, expect, it, vi } from "vitest";
import { api, ApiError } from "@/lib/api";
import { getToken, SESSION_EXPIRED_EVENT, setToken } from "@/lib/auth";

function stubFetch(status: number, body: unknown) {
  const fetchMock = vi.fn(async (_url: string, _init?: RequestInit) =>
    new Response(typeof body === "string" ? body : JSON.stringify(body), { status })
  );
  vi.stubGlobal("fetch", fetchMock);
  return fetchMock;
}

describe("api", () => {
  beforeEach(() => localStorage.clear());

  it("sends the saved token and returns the body", async () => {
    setToken("abc");
    const fetchMock = stubFetch(200, { success: true, data: 7 });

    const res = await api.get<number>("/xp");

    expect(res.data).toBe(7);
    expect(fetchMock.mock.calls[0][1]?.headers).toMatchObject({ Authorization: "Bearer abc" });
  });

  it("sends no Authorization header when signed out", async () => {
    const fetchMock = stubFetch(200, { success: true, data: null });

    await api.get("/quizzes");

    expect(fetchMock.mock.calls[0][1]?.headers).not.toHaveProperty("Authorization");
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

  it("signs the user out when the API rejects the token", async () => {
    setToken("expired");
    stubFetch(401, { success: false, message: "Unauthorized" });
    const onExpired = vi.fn();
    window.addEventListener(SESSION_EXPIRED_EVENT, onExpired, { once: true });

    await expect(api.get("/users/me")).rejects.toMatchObject({ status: 401 });

    expect(getToken()).toBeNull();
    expect(onExpired).toHaveBeenCalledOnce();
  });

  it("keeps a newer session when an old request is rejected late", async () => {
    setToken("old");
    vi.stubGlobal("fetch", async () => {
      setToken("new");
      return new Response(JSON.stringify({ success: false }), { status: 401 });
    });

    await expect(api.get("/users/me")).rejects.toMatchObject({ status: 401 });

    expect(getToken()).toBe("new");
  });
});
