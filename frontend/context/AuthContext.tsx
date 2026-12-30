"use client";

import React, {
  createContext,
  useCallback,
  useContext,
  useEffect,
  useMemo,
  useState,
} from "react";
import { useRouter } from "next/navigation";
import { api } from "@/lib/api";
import {
  currentLogin,
  endLogin,
  getStoredUser,
  PROTECTED_ROUTES,
  removeLegacyToken,
  SESSION_EXPIRED_EVENT,
  setStoredUser,
  startLogin,
} from "@/lib/auth";
import { loginHref, pageAfterLogin } from "@/lib/login-redirect";
import type {
  AuthContextType,
  AuthResponse,
  AuthState,
  LoginRequest,
  RegisterRequest,
  UserProfile,
} from "@/types/auth";

// ─── Context ─────────────────────────────────────────────────────

const AuthContext = createContext<AuthContextType | undefined>(undefined);

function onProtectedRoute(): boolean {
  return PROTECTED_ROUTES.some(route => window.location.pathname.startsWith(route));
}

// ─── Provider ────────────────────────────────────────────────────

export function AuthProvider({ children }: { children: React.ReactNode }) {
  const router = useRouter();

  const [state, setState] = useState<AuthState>({
    user: null,
    isAuthenticated: false,
    isLoading: true,
  });

  const [accountRestored, setAccountRestored] = useState(false);
  const dismissAccountRestored = useCallback(() => setAccountRestored(false), []);

  // ─── Refresh (/me) ───────────────────────────────────────────

  const refresh = useCallback(async () => {
    const login = currentLogin();
    try {
      const res = await api.get<UserProfile>("/users/me");
      if (login !== currentLogin()) return; // logged in or out while waiting
      const user = res.data;
      setStoredUser(user);
      setState(s => ({ ...s, user, isAuthenticated: true }));
    } catch {
      // A 401 is handled by the session-expired listener; keep the cached user otherwise
    }
  }, []);

  // The API rejected the login: sign out here, and leave pages that need one.
  // Must come before the effect below, which can trigger it.
  useEffect(() => {
    const onExpired = () => {
      setState({ user: null, isAuthenticated: false, isLoading: false });
      if (onProtectedRoute()) {
        router.replace(loginHref());
      }
    };
    window.addEventListener(SESSION_EXPIRED_EVENT, onExpired);
    return () => window.removeEventListener(SESSION_EXPIRED_EVENT, onExpired);
  }, [router]);

  // Show the remembered user at once, then ask the API whether the login still works
  useEffect(() => {
    removeLegacyToken();
    const user = getStoredUser();
    setState({ user, isAuthenticated: user !== null, isLoading: false });
    if (user || onProtectedRoute()) void refresh();
  }, [refresh]);

  // ─── Register ────────────────────────────────────────────────

  const register = useCallback(async (request: RegisterRequest) => {
    const res = await api.post<AuthResponse>("/auth/register", request);
    const { user } = res.data;

    startLogin(user);
    setState({ user, isAuthenticated: true, isLoading: false });
    router.push("/dashboard");
  }, [router]);

  // ─── Login ───────────────────────────────────────────────────

  const login = useCallback(async (request: LoginRequest) => {
    const res = await api.post<AuthResponse>("/auth/login", request);
    const { user } = res.data;

    startLogin(user);
    setAccountRestored(res.data.accountRestored === true);
    setState({ user, isAuthenticated: true, isLoading: false });
    router.push(pageAfterLogin(window.location.search));
  }, [router]);

  // ─── Logout ──────────────────────────────────────────────────

  const logout = useCallback(async () => {
    try {
      await api.post("/auth/logout");
    } catch {
      // Only the server can end the login, so don't pretend that it worked
      window.alert("We couldn't log you out. Please check your connection and try again.");
      return;
    }
    endLogin();
    setAccountRestored(false);
    setState({ user: null, isAuthenticated: false, isLoading: false });
    router.push("/");
  }, [router]);

  // ─── Context Value ───────────────────────────────────────────

  const value = useMemo<AuthContextType>(
    () => ({ ...state, login, register, logout, refresh, accountRestored, dismissAccountRestored }),
    [state, login, register, logout, refresh, accountRestored, dismissAccountRestored]
  );

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
}

// ─── Hooks ───────────────────────────────────────────────────────

export function useAuth(): AuthContextType {
  const ctx = useContext(AuthContext);
  if (!ctx) {
    throw new Error("useAuth must be used inside <AuthProvider>");
  }
  return ctx;
}

export function useUser() {
  return useAuth().user;
}
