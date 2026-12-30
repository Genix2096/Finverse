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

/** Tick or untick one item of the plan. */
export async function setPlanItemCompleted(
  planId: string,
  index: number,
  completed: boolean
): Promise<AgentDailyPlan> {
  return (await api.put<AgentDailyPlan>(`/agent/daily-plan/${planId}/items/${index}`, { completed })).data;
}

/** Get recent recommendation history. */
export async function getAgentHistory(): Promise<AgentHistory[]> {
  return (await api.get<AgentHistory[]>("/agent/history")).data;
}
