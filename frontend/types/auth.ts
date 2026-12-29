import type { AvatarBackground, AvatarFrame } from "@/types/profile";

// ─── User Role ───────────────────────────────────────────────────
export type UserRole = "USER" | "PREMIUM" | "ADMIN";

// ─── User Profile ────────────────────────────────────────────────
export interface UserProfile {
  id: string;
  firstName: string;
  lastName: string;
  email: string;
  /** Public name in the community. Missing, like the avatar, if this browser remembered the user before they existed */
  username?: string;
  avatarId?: number;
  avatarBg?: AvatarBackground;
  selectedFrame?: AvatarFrame | null;
  xp: number;
  level: number;
  role: UserRole;
  createdAt: string;
  termsAccepted?: boolean;
  privacyAccepted?: boolean;
  consentTimestamp?: string;
  policyVersion?: string;
}

// ─── Auth Requests ───────────────────────────────────────────────
export interface RegisterRequest {
  firstName: string;
  lastName: string;
  email: string;
  password: string;
  termsAccepted: boolean;
  privacyAccepted: boolean;
  policyVersion?: string;
}

export interface LoginRequest {
  email: string;
  password: string;
}

// ─── Auth Response ───────────────────────────────────────────────
export interface AuthResponse {
  user: UserProfile;
  /** This login brought back an account that was going to be deleted */
  accountRestored?: boolean;
}

// ─── API Wrapper ─────────────────────────────────────────────────
export interface ApiResponse<T> {
  success: boolean;
  message: string;
  data: T;
  timestamp: string;
}

// ─── Auth Context State ──────────────────────────────────────────
export interface AuthState {
  user: UserProfile | null;
  isAuthenticated: boolean;
  isLoading: boolean;
}

// ─── Auth Context Actions ────────────────────────────────────────
export interface AuthContextType extends AuthState {
  login: (request: LoginRequest) => Promise<void>;
  register: (request: RegisterRequest) => Promise<void>;
  logout: () => Promise<void>;
  refresh: () => Promise<void>;
  /** Whether to say that this login brought the account back */
  accountRestored: boolean;
  dismissAccountRestored: () => void;
}
