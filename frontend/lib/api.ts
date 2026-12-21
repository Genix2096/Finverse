import { currentLogin, handleUnauthorized } from "@/lib/auth";
import { BACKEND_URL } from "@/lib/backend-url";
import type { ApiResponse } from "@/types/auth";

// ─── Base Configuration ──────────────────────────────────────────

// The browser goes through this website; server components call the backend directly
const BASE_URL = typeof window === "undefined" ? BACKEND_URL : "/api";

// ─── Error Class ─────────────────────────────────────────────────

export class ApiError extends Error {
  constructor(
    public readonly status: number,
    message: string,
    public readonly data?: unknown
  ) {
    super(message);
    this.name = "ApiError";
  }
}

// ─── CSRF Protection ─────────────────────────────────────────────

let pendingCsrfToken: Promise<void> | null = null;

function readCsrfCookie(): string | undefined {
  return document.cookie.match(/(?:^|; )XSRF-TOKEN=([^;]*)/)?.[1];
}

/** The value the backend expects back with every change, fetched on first use. */
async function csrfToken(): Promise<string | undefined> {
  if (!readCsrfCookie()) {
    pendingCsrfToken ??= fetch(`${BASE_URL}/auth/csrf`)
      .then(() => undefined)
      .finally(() => { pendingCsrfToken = null; });
    await pendingCsrfToken;
  }
  return readCsrfCookie();
}

// ─── Core Fetch Wrapper ──────────────────────────────────────────

async function request<T>(
  path: string,
  options: RequestInit = {}
): Promise<ApiResponse<T>> {
  const login = currentLogin();
  const csrf = options.method === "GET" ? undefined : await csrfToken();

  const headers: HeadersInit = {
    "Content-Type": "application/json",
    ...(csrf ? { "X-XSRF-TOKEN": csrf } : {}),
    ...(options.headers as Record<string, string> | undefined),
  };

  const res = await fetch(`${BASE_URL}${path}`, {
    ...options,
    headers,
  });

  if (res.status === 401) handleUnauthorized(login);

  // Parse body (even on errors — the API wraps everything)
  let body: ApiResponse<T>;
  try {
    body = (await res.json()) as ApiResponse<T>;
  } catch {
    throw new ApiError(res.status, `HTTP ${res.status}: ${res.statusText}`);
  }

  if (!res.ok) {
    const message =
      (body as { message?: string }).message ??
      `HTTP ${res.status}: ${res.statusText}`;
    throw new ApiError(res.status, message, body);
  }

  return body;
}

// ─── HTTP Method Shortcuts ───────────────────────────────────────

export const api = {
  get: <T>(path: string) => request<T>(path, { method: "GET" }),

  post: <T>(path: string, body?: unknown) =>
    request<T>(path, {
      method: "POST",
      body: JSON.stringify(body),
    }),

  put: <T>(path: string, body: unknown) =>
    request<T>(path, {
      method: "PUT",
      body: JSON.stringify(body),
    }),

  patch: <T>(path: string, body: unknown) =>
    request<T>(path, {
      method: "PATCH",
      body: JSON.stringify(body),
    }),

  delete: <T>(path: string) => request<T>(path, { method: "DELETE" }),
};
