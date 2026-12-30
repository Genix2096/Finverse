import { usePathname } from "next/navigation";

const HOME = "/dashboard";
const LOGIN = "/login";

/** Pages that would be pointless right after a login */
const LOGIN_PAGES = /^\/(login|register|forgot-password|reset-password)(\/|$)/;

function loginFor(page: string): string {
  return `${LOGIN}?redirect=${encodeURIComponent(page)}`;
}

/** The login page, which brings people back to the page they are on now. For links. */
export function useLoginHref(): string {
  const pathname = usePathname();
  return pathname ? loginFor(pathname) : LOGIN;
}

/** The same for click handlers, where the search part of the address is known too. */
export function loginHref(): string {
  return loginFor(window.location.pathname + window.location.search);
}

/**
 * Where to go after the login, from the address of the login page. Anyone can put any
 * address there, so only pages of this website are used.
 */
export function pageAfterLogin(search: string): string {
  const wanted = new URLSearchParams(search).get("redirect");
  if (!wanted?.startsWith("/")) return HOME;

  const site = window.location.origin;
  let url: URL;
  try {
    // Read the way browsers do, for whom "/\\example.com" is another website as well
    url = new URL(wanted, site);
  } catch {
    return HOME;
  }
  // "/.//example.com" stays here at first, but its path alone is again another website
  if (url.origin !== site || url.pathname.startsWith("//")) return HOME;
  if (LOGIN_PAGES.test(url.pathname)) return HOME;
  return url.pathname + url.search + url.hash;
}
