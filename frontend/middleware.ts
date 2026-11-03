import { NextResponse } from "next/server";
import type { NextRequest } from "next/server";

// Routes that require authentication
const PROTECTED_ROUTES = ["/dashboard", "/agent", "/profile", "/settings"];

// Routes only for unauthenticated users
const AUTH_ROUTES = ["/login", "/register"];

const TOKEN_KEY = "finverse_token";

export function middleware(request: NextRequest) {
  const { pathname } = request.nextUrl;

  // Read token from cookies (for SSR/middleware edge) or check header
  // Note: localStorage isn't accessible in middleware, so we also set a cookie
  // on login. Until then, redirect logic is best-effort here.
  const token = request.cookies.get(TOKEN_KEY)?.value;

  const isProtected = PROTECTED_ROUTES.some(route =>
    pathname.startsWith(route)
  );
  const isAuthRoute = AUTH_ROUTES.some(route => pathname.startsWith(route));

  // Unauthenticated user trying to access a protected route → redirect to login
  if (isProtected && !token) {
    const loginUrl = new URL("/login", request.url);
    loginUrl.searchParams.set("redirect", pathname);
    return NextResponse.redirect(loginUrl);
  }

  // Authenticated user visiting login/register → redirect to dashboard
  if (isAuthRoute && token) {
    return NextResponse.redirect(new URL("/dashboard", request.url));
  }

  return NextResponse.next();
}

export const config = {
  matcher: [
    /*
     * Match all request paths EXCEPT:
     * - _next/static (static files)
     * - _next/image (image optimization)
     * - favicon.ico
     * - public files (images, fonts, etc.)
     * - api routes
     */
    "/((?!_next/static|_next/image|favicon.ico|public|api).*)",
  ],
};
