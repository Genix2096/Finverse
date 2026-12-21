import {
  AgentRunResult,
  AgentRecommendation,
  AgentDailyPlan,
  AgentHistory,
} from "@/types/agent";
import { api } from "@/lib/api";

// ── Agent API ──────────────────────────────────────────────────────────────────

/** Get agent overview, user learning context summary, and active recommendations. */
export async function getAgentOverview(): Promise<AgentRunResult> {
  return (await api.get<AgentRunResult>("/agent/overview")).data;
}

/** Run the full agent pipeline for the current user. */
export async function runAgent(): Promise<AgentRunResult> {
  return (await api.post<AgentRunResult>("/agent/run")).data;
}

/** Get all current active recommendations. */
export async function getAgentRecommendations(): Promise<AgentRecommendation[]> {
  return (await api.get<AgentRecommendation[]>("/agent/recommendations")).data;
}

/** Get the top-priority recommendation (marks it as VIEWED). */
export async function getTopRecommendation(): Promise<AgentRecommendation | null> {
  try {
    return (await api.get<AgentRecommendation>("/agent/recommendations/next")).data;
  } catch {
    return null;
  }
}

/** Accept a recommendation. */
export async function acceptRecommendation(
  id: string
): Promise<AgentRecommendation> {
  return (await api.post<AgentRecommendation>(`/agent/recommendations/${id}/accept`)).data;
}

/** Dismiss a recommendation. */
export async function dismissRecommendation(
  id: string
): Promise<AgentRecommendation> {
  return (await api.post<AgentRecommendation>(`/agent/recommendations/${id}/dismiss`)).data;
}

/** Get today's adaptive daily plan (auto-generated if not exists). */
export async function getDailyPlan(): Promise<AgentDailyPlan> {
  return (await api.get<AgentDailyPlan>("/agent/daily-plan")).data;
}

/** Force-regenerate today's daily plan. */
export async function regenerateDailyPlan(): Promise<AgentDailyPlan> {
  return (await api.post<AgentDailyPlan>("/agent/daily-plan/generate")).data;
}

/** Get recent recommendation history. */
export async function getAgentHistory(): Promise<AgentHistory[]> {
  return (await api.get<AgentHistory[]>("/agent/history")).data;
}
