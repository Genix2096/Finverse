import {
  AgentRunResult,
  AgentRecommendation,
  AgentDailyPlan,
  AgentHistory,
} from "@/types/agent";
import { getToken, handleUnauthorized } from "@/lib/auth";

const BASE_URL = process.env.NEXT_PUBLIC_API_URL || "http://localhost:8080/api";

// ── Shared fetch helper ────────────────────────────────────────────────────────

async function apiFetch<T>(
  path: string,
  init?: RequestInit
): Promise<T> {
  const token = getToken();

  const res = await fetch(`${BASE_URL}${path}`, {
    ...init,
    headers: {
      "Content-Type": "application/json",
      ...(token ? { Authorization: `Bearer ${token}` } : {}),
      ...(init?.headers ?? {}),
    },
  });

  if (res.status === 401) handleUnauthorized(token);

  if (!res.ok) {
    const body = await res.json().catch(() => ({}));
    throw new Error(body.message ?? `Request failed: ${res.status}`);
  }

  const json = await res.json();
  return json.data as T;
}

// ── Agent API ──────────────────────────────────────────────────────────────────

/** Get agent overview, user learning context summary, and active recommendations. */
export async function getAgentOverview(): Promise<AgentRunResult> {
  return apiFetch<AgentRunResult>("/agent/overview");
}

/** Run the full agent pipeline for the current user. */
export async function runAgent(): Promise<AgentRunResult> {
  return apiFetch<AgentRunResult>("/agent/run", { method: "POST" });
}

/** Get all current active recommendations. */
export async function getAgentRecommendations(): Promise<AgentRecommendation[]> {
  return apiFetch<AgentRecommendation[]>("/agent/recommendations");
}

/** Get the top-priority recommendation (marks it as VIEWED). */
export async function getTopRecommendation(): Promise<AgentRecommendation | null> {
  try {
    return await apiFetch<AgentRecommendation>("/agent/recommendations/next");
  } catch {
    return null;
  }
}

/** Accept a recommendation. */
export async function acceptRecommendation(
  id: string
): Promise<AgentRecommendation> {
  return apiFetch<AgentRecommendation>(`/agent/recommendations/${id}/accept`, {
    method: "POST",
  });
}

/** Dismiss a recommendation. */
export async function dismissRecommendation(
  id: string
): Promise<AgentRecommendation> {
  return apiFetch<AgentRecommendation>(`/agent/recommendations/${id}/dismiss`, {
    method: "POST",
  });
}

/** Get today's adaptive daily plan (auto-generated if not exists). */
export async function getDailyPlan(): Promise<AgentDailyPlan> {
  return apiFetch<AgentDailyPlan>("/agent/daily-plan");
}

/** Force-regenerate today's daily plan. */
export async function regenerateDailyPlan(): Promise<AgentDailyPlan> {
  return apiFetch<AgentDailyPlan>("/agent/daily-plan/generate", {
    method: "POST",
  });
}

/** Get recent recommendation history. */
export async function getAgentHistory(): Promise<AgentHistory[]> {
  return apiFetch<AgentHistory[]>("/agent/history");
}
