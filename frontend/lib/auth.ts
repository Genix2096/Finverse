import type { UserProfile } from "@/types/auth";

const TOKEN_KEY = "finverse_token";
const USER_KEY  = "finverse_user";

// ─── Token Helpers ───────────────────────────────────────────────

export function getToken(): string | null {
  if (typeof window === "undefined") return null;
  return localStorage.getItem(TOKEN_KEY);
}

export function setToken(token: string): void {
  if (typeof window === "undefined") return;
  localStorage.setItem(TOKEN_KEY, token);
}

export function removeToken(): void {
  if (typeof window === "undefined") return;
  localStorage.removeItem(TOKEN_KEY);
}

// ─── User Cache Helpers ──────────────────────────────────────────

export function getStoredUser(): UserProfile | null {
  if (typeof window === "undefined") return null;
  try {
    const raw = localStorage.getItem(USER_KEY);
    return raw ? (JSON.parse(raw) as UserProfile) : null;
  } catch {
    return null;
  }
}

export function setStoredUser(user: UserProfile): void {
  if (typeof window === "undefined") return;
  localStorage.setItem(USER_KEY, JSON.stringify(user));
}

export function removeStoredUser(): void {
  if (typeof window === "undefined") return;
  localStorage.removeItem(USER_KEY);
}

// ─── Session Expiry ──────────────────────────────────────────────

export const SESSION_EXPIRED_EVENT = "finverse:session-expired";

/** Routes that need a login. Shared with middleware.ts. */
export const PROTECTED_ROUTES = ["/dashboard", "/agent", "/profile", "/settings"];

/**
 * Call when the API answers 401. Signs the user out if the rejected token is
 * still the current one, so a late reply can't end a newer session.
 */
export function handleUnauthorized(sentToken: string | null): void {
  if (!sentToken || sentToken !== getToken()) return;
  clearAuth();
  document.cookie = `${TOKEN_KEY}=; path=/; max-age=0`;
  window.dispatchEvent(new Event(SESSION_EXPIRED_EVENT));
}

// ─── Clear All Auth Data ─────────────────────────────────────────

export function clearAuth(): void {
  removeToken();
  removeStoredUser();
}
