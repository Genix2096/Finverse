// ─── User Role ───────────────────────────────────────────────────
export type UserRole = "USER" | "PREMIUM" | "ADMIN";

// ─── User Profile ────────────────────────────────────────────────
export interface UserProfile {
  id: string;
  firstName: string;
  lastName: string;
  email: string;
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
  token: string;
  user: UserProfile;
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
  token: string | null;
  isAuthenticated: boolean;
  isLoading: boolean;
}

// ─── Auth Context Actions ────────────────────────────────────────
export interface AuthContextType extends AuthState {
  login: (request: LoginRequest) => Promise<void>;
  register: (request: RegisterRequest) => Promise<void>;
  logout: () => void;
  refresh: () => Promise<void>;
}
