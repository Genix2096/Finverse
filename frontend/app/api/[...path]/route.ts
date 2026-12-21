import type { NextRequest } from "next/server";
import { BACKEND_URL } from "@/lib/backend-url";

/**
 * Passes every /api call on to the backend. The browser then only talks to this
 * website, so the login cookie belongs to it wherever the backend is hosted.
 */

// Anything else, such as a forged X-Client-IP, is dropped
const REQUEST_HEADERS = ["accept", "content-type", "cookie", "user-agent", "x-xsrf-token"];
const RESPONSE_HEADERS = ["content-type", "cache-control", "retry-after"];

/** The visitor's address, as recorded by the host or proxy in front of this website. */
function clientIp(request: NextRequest): string | undefined {
  const header = request.headers.get(process.env.CLIENT_IP_HEADER || "x-forwarded-for");
  // Visitors can add entries at the start; the last one comes from the nearest proxy
  return header?.split(",").pop()?.trim() || undefined;
}

async function forward(request: NextRequest): Promise<Response> {
  const headers = new Headers();
  for (const name of REQUEST_HEADERS) {
    const value = request.headers.get(name);
    if (value) headers.set(name, value);
  }

  const ip = clientIp(request);
  const secret = process.env.BACKEND_PROXY_SECRET;
  if (ip && secret) {
    headers.set("x-client-ip", ip);
    headers.set("x-proxy-secret", secret);
  }

  const path = request.nextUrl.pathname.slice("/api".length);
  let res: Response;
  try {
    res = await fetch(`${BACKEND_URL}${path}${request.nextUrl.search}`, {
      method: request.method,
      headers,
      body: request.body,
      // Needed by Node.js to send a streamed body
      duplex: "half",
      redirect: "manual",
      cache: "no-store",
      signal: request.signal,
    } as RequestInit);
  } catch {
    return Response.json(
      { success: false, message: "The server can't be reached right now. Please try again in a moment." },
      { status: 502 }
    );
  }

  const responseHeaders = new Headers();
  for (const name of RESPONSE_HEADERS) {
    const value = res.headers.get(name);
    if (value) responseHeaders.set(name, value);
  }
  for (const cookie of res.headers.getSetCookie()) {
    responseHeaders.append("set-cookie", cookie);
  }
  return new Response(res.body, { status: res.status, headers: responseHeaders });
}

export { forward as GET, forward as POST, forward as PUT, forward as PATCH, forward as DELETE };
