// @vitest-environment node
import { NextRequest } from "next/server";
import { afterEach, describe, expect, it, vi } from "vitest";
import { GET, POST } from "./route";

function stubBackend(response = new Response("{}")) {
  const fetchMock = vi.fn<typeof fetch>(async () => response);
  vi.stubGlobal("fetch", fetchMock);
  return fetchMock;
}

const sentHeaders = (fetchMock: ReturnType<typeof stubBackend>) =>
  new Headers(fetchMock.mock.calls[0][1]?.headers);

describe("/api route", () => {
  afterEach(() => {
    vi.unstubAllEnvs();
    vi.unstubAllGlobals();
  });

  it("passes the path, query, login and body on to the backend", async () => {
    const fetchMock = stubBackend();

    await POST(new NextRequest("http://site.test/api/quizzes/a%20b?page=2", {
      method: "POST",
      body: '{"x":1}',
      headers: { cookie: "finverse_session=s", "x-xsrf-token": "c", "content-type": "application/json" },
    }));

    const [url, init] = fetchMock.mock.calls[0];
    expect(url).toBe("http://localhost:8080/api/quizzes/a%20b?page=2");
    expect(init?.method).toBe("POST");
    expect(await new Response(init?.body).text()).toBe('{"x":1}');
    expect(sentHeaders(fetchMock).get("cookie")).toBe("finverse_session=s");
    expect(sentHeaders(fetchMock).get("x-xsrf-token")).toBe("c");
  });

  it("reports the address the nearest proxy saw, not one the visitor made up", async () => {
    vi.stubEnv("BACKEND_PROXY_SECRET", "s3cret");
    const fetchMock = stubBackend();

    await GET(new NextRequest("http://site.test/api/xp", {
      headers: { "x-forwarded-for": "1.1.1.1, 203.0.113.9", "x-client-ip": "2.2.2.2" },
    }));

    expect(sentHeaders(fetchMock).get("x-client-ip")).toBe("203.0.113.9");
    expect(sentHeaders(fetchMock).get("x-proxy-secret")).toBe("s3cret");
  });

  it("drops a forged address when no secret is set", async () => {
    vi.stubEnv("BACKEND_PROXY_SECRET", "");
    const fetchMock = stubBackend();

    await GET(new NextRequest("http://site.test/api/xp", {
      headers: { "x-client-ip": "2.2.2.2", "x-proxy-secret": "guess" },
    }));

    expect(sentHeaders(fetchMock).has("x-client-ip")).toBe(false);
    expect(sentHeaders(fetchMock).has("x-proxy-secret")).toBe(false);
  });

  it("returns the status, every cookie and Retry-After", async () => {
    const headers = new Headers({ "retry-after": "60", "x-internal": "no" });
    headers.append("set-cookie", "a=1; HttpOnly");
    headers.append("set-cookie", "b=2");
    stubBackend(new Response("{}", { status: 429, headers }));

    const res = await GET(new NextRequest("http://site.test/api/xp"));

    expect(res.status).toBe(429);
    expect(res.headers.getSetCookie()).toEqual(["a=1; HttpOnly", "b=2"]);
    expect(res.headers.get("retry-after")).toBe("60");
    expect(res.headers.has("x-internal")).toBe(false);
  });

  it("answers in the usual format when the backend is down", async () => {
    vi.stubGlobal("fetch", async () => { throw new TypeError("fetch failed"); });

    const res = await GET(new NextRequest("http://site.test/api/xp"));

    expect(res.status).toBe(502);
    expect(await res.json()).toMatchObject({ success: false });
  });
});
