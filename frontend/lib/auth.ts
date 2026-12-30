import type { UserProfile } from "@/types/auth";

// The login itself is an HttpOnly cookie that scripts cannot read. Only the
// user's profile is kept here, to show who is signed in.

const USER_KEY = "finverse_user";

/** Name of the login cookie, set by the backend (SessionCookie.java). Used by middleware.ts. */
export const SESSION_COOKIE = "finverse_session";

// ─── User Cache Helpers ──────────────────────────────────────────

/** The signed-in user, or null for guests. */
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
export const PROTECTED_ROUTES = ["/dashboard", "/agent", "/profile", "/saved", "/settings"];

let loginCount = 0;

/** Changes with every login and logout on this page. */
export function currentLogin(): number {
  return loginCount;
}

/** Remembers the user after a successful login. */
export function startLogin(user: UserProfile): void {
  loginCount++;
  setStoredUser(user);
}

/** Forgets the user after a logout. */
export function endLogin(): void {
  loginCount++;
  removeStoredUser();
}

/**
 * Call when the API answers 401. Signs the user out, unless they logged in
 * after the request was sent, so a late reply can't end a newer session.
 */
export function handleUnauthorized(loginWhenSent: number): void {
  if (typeof window === "undefined" || loginWhenSent !== loginCount) return;
  removeStoredUser();
  window.dispatchEvent(new Event(SESSION_EXPIRED_EVENT));
}

/** Deletes the readable token that earlier versions stored in the browser. */
export function removeLegacyToken(): void {
  localStorage.removeItem("finverse_token");
  document.cookie = "finverse_token=; path=/; max-age=0";
}
