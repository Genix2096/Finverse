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
  clearAuth,
  getStoredUser,
  getToken,
  PROTECTED_ROUTES,
  SESSION_EXPIRED_EVENT,
  setStoredUser,
  setToken,
} from "@/lib/auth";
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

// ─── Provider ────────────────────────────────────────────────────

export function AuthProvider({ children }: { children: React.ReactNode }) {
  const router = useRouter();

  const [state, setState] = useState<AuthState>({
    user: null,
    token: null,
    isAuthenticated: false,
    isLoading: true,
  });

  // Rehydrate from localStorage on mount
  useEffect(() => {
    const token = getToken();
    const user  = getStoredUser();

    if (token && user) {
      document.cookie = `finverse_token=${token}; path=/; max-age=${60 * 60 * 24}; SameSite=Lax`;
      setState({ user, token, isAuthenticated: true, isLoading: false });
    } else {
      document.cookie = "finverse_token=; path=/; max-age=0";
      setState(s => ({ ...s, isLoading: false }));
    }
  }, []);

  // The API rejected the token: sign out here, and leave pages that need a login
  useEffect(() => {
    const onExpired = () => {
      setState({ user: null, token: null, isAuthenticated: false, isLoading: false });
      if (PROTECTED_ROUTES.some(route => window.location.pathname.startsWith(route))) {
        router.replace("/login");
      }
    };
    window.addEventListener(SESSION_EXPIRED_EVENT, onExpired);
    return () => window.removeEventListener(SESSION_EXPIRED_EVENT, onExpired);
  }, [router]);

  // ─── Register ────────────────────────────────────────────────

  const register = useCallback(async (request: RegisterRequest) => {
    const res = await api.post<AuthResponse>("/auth/register", request);
    const { token, user } = res.data;

    setToken(token);
    setStoredUser(user);
    // Sync to cookie for edge middleware
    document.cookie = `finverse_token=${token}; path=/; max-age=${60 * 60 * 24}; SameSite=Lax`;
    setState({ user, token, isAuthenticated: true, isLoading: false });
    router.push("/dashboard");
  }, [router]);

  // ─── Login ───────────────────────────────────────────────────

  const login = useCallback(async (request: LoginRequest) => {
    const res = await api.post<AuthResponse>("/auth/login", request);
    const { token, user } = res.data;

    setToken(token);
    setStoredUser(user);
    // Sync to cookie for edge middleware
    document.cookie = `finverse_token=${token}; path=/; max-age=${60 * 60 * 24}; SameSite=Lax`;
    setState({ user, token, isAuthenticated: true, isLoading: false });
    router.push("/dashboard");
  }, [router]);

  // ─── Logout ──────────────────────────────────────────────────

  const logout = useCallback(() => {
    clearAuth();
    // Clear cookie for middleware
    document.cookie = "finverse_token=; path=/; max-age=0";
    setState({ user: null, token: null, isAuthenticated: false, isLoading: false });
    router.push("/");
  }, [router]);

  // ─── Refresh (/me) ───────────────────────────────────────────

  const refresh = useCallback(async () => {
    try {
      const res = await api.get<UserProfile>("/users/me");
      const user = res.data;
      setStoredUser(user);
      setState(s => ({ ...s, user, isAuthenticated: true }));
    } catch {
      // A 401 is handled by the session-expired listener; keep the cached user otherwise
    }
  }, []);

  // ─── Context Value ───────────────────────────────────────────

  const value = useMemo<AuthContextType>(
    () => ({ ...state, login, register, logout, refresh }),
    [state, login, register, logout, refresh]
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

export function useIsAuthenticated() {
  return useAuth().isAuthenticated;
}
