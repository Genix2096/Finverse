"use client";

import { useState, useEffect, useCallback } from "react";
import { motion, AnimatePresence } from "framer-motion";
import {
  Bot,
  Zap,
  Sparkles,
  AlertCircle,
  BookOpen,
  Target,
  Clock,
  Award,
  ShieldAlert,
  TrendingUp,
} from "lucide-react";
import type {
  AgentRecommendation,
  AgentDailyPlan,
  AgentHistory as AgentHistoryType,
  AgentRunResult,
} from "@/types/agent";
import {
  runAgent,
  getAgentOverview,
  getDailyPlan,
  getAgentHistory,
} from "@/lib/agent-api";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";
import AgentLoadingSkeleton, { AgentMetricsSkeleton } from "./AgentLoadingSkeleton";
import AgentEmptyState from "./AgentEmptyState";
import AgentRecommendationCard from "./AgentRecommendationCard";
import AgentDailyPlanComponent from "./AgentDailyPlan";
import AgentHistory from "./AgentHistory";
import { sentenceCase } from "@/lib/utils";

export default function AgentDashboard() {
  const [loading, setLoading] = useState(true);
  const [running, setRunning] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const [overview, setOverview] = useState<AgentRunResult | null>(null);
  const [recommendations, setRecommendations] = useState<AgentRecommendation[]>([]);
  const [dailyPlan, setDailyPlan] = useState<AgentDailyPlan | null>(null);
  const [history, setHistory] = useState<AgentHistoryType[]>([]);
  const [agentSummary, setAgentSummary] = useState<string | null>(null);
  const [aiEnhanced, setAiEnhanced] = useState(false);

  const loadData = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      const [ov, plan, hist] = await Promise.all([
        getAgentOverview(),
        getDailyPlan().catch(() => null),
        getAgentHistory().catch(() => []),
      ]);
      setOverview(ov);
      setRecommendations(ov.recommendations ?? []);
      setAgentSummary(ov.agentSummary ?? null);
      setAiEnhanced(Boolean(ov.aiEnhanced));
      setDailyPlan(plan);
      setHistory(hist);
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to load agent data");
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    loadData();
  }, [loadData]);

  async function handleRunAgent() {
    setRunning(true);
    setError(null);
    try {
      const result: AgentRunResult = await runAgent();
      setOverview(result);
      setRecommendations(result.recommendations);
      setAgentSummary(result.agentSummary);
      setAiEnhanced(result.aiEnhanced);

      const [plan, hist] = await Promise.all([
        getDailyPlan().catch(() => null),
        getAgentHistory().catch(() => []),
      ]);
      if (plan) setDailyPlan(plan);
      setHistory(hist);
    } catch (err) {
      setError(err instanceof Error ? err.message : "Agent run failed");
    } finally {
      setRunning(false);
    }
  }

  function handleRecUpdate(updated: AgentRecommendation) {
    if (updated.status === "DISMISSED" || updated.status === "ACCEPTED") {
      setRecommendations((prev) => prev.filter((r) => r.id !== updated.id));
      setHistory((prev) => [
        {
          id: updated.id,
          recommendationType: updated.recommendationType,
          status: updated.status,
          title: updated.title,
          description: updated.description,
          reason: updated.reason,
          priorityScore: updated.priorityScore,
          createdAt: updated.createdAt,
          actedAt: updated.actedAt ?? new Date().toISOString(),
        },
        ...prev,
      ]);
    } else {
      setRecommendations((prev) =>
        prev.map((r) => (r.id === updated.id ? updated : r))
      );
    }
  }

  const topRec = recommendations[0] ?? null;
  const otherRecs = recommendations.slice(1);

  return (
    <div className="space-y-6 sm:space-y-8">
      {/* ── A. AGENT OVERVIEW HEADER & CONTEXT METRICS ───────────────────── */}
      <div className="rounded-2xl border border-border bg-card p-6 sm:p-8 space-y-6">
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
          <div className="flex items-center gap-3.5">
            <div className="w-12 h-12 rounded-2xl bg-secondary border border-border flex items-center justify-center shrink-0 text-positive">
              <Bot className="w-6 h-6" />
            </div>
            <div>
              <div className="flex flex-wrap items-center gap-2">
                <h1 className="text-2xl sm:text-3xl font-semibold text-foreground">
                  Personal Finance Intelligence Agent
                </h1>
                <span className="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full text-xs font-medium bg-positive/10 text-positive border border-positive/20">
                  <span className="w-1.5 h-1.5 rounded-full bg-positive" />
                  {running ? "Analysing Context…" : "Active"}
                </span>
                {aiEnhanced && (
                  <span className="inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full text-xs font-medium bg-primary/10 text-primary border border-primary/20">
                    <Sparkles className="w-3 h-3" />
                    AI Enhanced
                  </span>
                )}
              </div>
              <p className="text-xs sm:text-sm text-muted-foreground mt-1 leading-relaxed">
                Observes your progress, identifies knowledge gaps, scores actions deterministically, and builds your daily study plan.
              </p>
            </div>
          </div>

          <button
            onClick={handleRunAgent}
            disabled={running || loading}
            className="flex items-center justify-center gap-2 px-5 py-2.5 rounded-xl font-semibold text-xs sm:text-sm
              bg-primary hover:bg-primary-hover text-primary-foreground transition-all
              disabled:opacity-50 disabled:cursor-not-allowed 
              shrink-0 cursor-pointer"
          >
            <Zap className={`w-4 h-4 ${running ? "animate-spin" : ""}`} />
            <span>{running ? "Running Pipeline…" : "Run Agent Now"}</span>
          </button>
        </div>

        {/* Context Overview Metrics Grid */}
        <SkeletonSwap loading={loading && !overview} skeleton={<AgentMetricsSkeleton />}>
          {() => overview && (
            <div className="grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-4 gap-4 pt-4 border-t border-border">
              <div className="p-4 sm:p-5 rounded-xl bg-secondary/50 border border-border hover:border-border-strong transition-colors flex flex-col justify-between">
                <div className="flex items-center justify-between text-xs text-muted-foreground mb-2">
                  <span className="font-semibold text-xs">Current Focus</span>
                  <Target className="w-4 h-4 text-primary" />
                </div>
                <div>
                  <p className="text-base font-semibold text-foreground truncate leading-snug">
                    {overview.currentFocus ?? "Personal Finance"}
                  </p>
                  <p className="text-xs text-muted-foreground mt-1">
                    {sentenceCase(overview.knowledgeLevel ?? "BEGINNER")} · {sentenceCase(overview.learningGoal ?? "INVESTING")}
                  </p>
                </div>
              </div>

              <div className="p-4 sm:p-5 rounded-xl bg-secondary/50 border border-border hover:border-border-strong transition-colors flex flex-col justify-between">
                <div className="flex items-center justify-between text-xs text-muted-foreground mb-2">
                  <span className="font-semibold text-xs">Curriculum Progress</span>
                  <BookOpen className="w-4 h-4 text-positive" />
                </div>
                <div>
                  <p className="font-mono text-base font-medium text-foreground leading-snug">
                    {overview.completedLessonsCount ?? 0} / {overview.totalLessonsCount ?? 97} <span className="font-sans text-xs font-normal text-muted-foreground">Lessons</span>
                  </p>
                  <p className="text-xs text-muted-foreground mt-1">
                    Roadmap: {Math.round(overview.roadmapProgressPercent ?? 0)}% · {overview.inProgressLessonsCount ?? 0} active
                  </p>
                </div>
              </div>

              <div className="p-4 sm:p-5 rounded-xl bg-secondary/50 border border-border hover:border-border-strong transition-colors flex flex-col justify-between">
                <div className="flex items-center justify-between text-xs text-muted-foreground mb-2">
                  <span className="font-semibold text-xs">Assessment Mastery</span>
                  <Award className="w-4 h-4 text-info" />
                </div>
                <div>
                  <p className="font-mono text-base font-medium text-foreground leading-snug">
                    {overview.overallAvgQuizScore
                      ? `${Math.round(overview.overallAvgQuizScore)}% Avg`
                      : "0.0%"}
                  </p>
                  <p className="text-xs text-muted-foreground mt-1 truncate">
                    {overview.weakTopics && overview.weakTopics.length > 0
                      ? `Review: ${overview.weakTopics.join(", ")}`
                      : "Zero weak topics below 70%"}
                  </p>
                </div>
              </div>

              <div className="p-4 sm:p-5 rounded-xl bg-secondary/50 border border-border hover:border-border-strong transition-colors flex flex-col justify-between">
                <div className="flex items-center justify-between text-xs text-muted-foreground mb-2">
                  <span className="font-semibold text-xs">Study Commitment</span>
                  <Clock className="w-4 h-4 text-warning" />
                </div>
                <div>
                  <p className="font-mono text-base font-medium text-foreground leading-snug">
                    {overview.dailyStudyMinutes ?? 30} <span className="font-sans text-xs font-normal text-muted-foreground">min/day</span>
                  </p>
                  <p className="text-xs text-muted-foreground mt-1">
                    {recommendations.length} action{recommendations.length === 1 ? "" : "s"} · {overview.currentStreakDays ?? 0}d streak
                  </p>
                </div>
              </div>
            </div>
          )}
        </SkeletonSwap>

        {/* Agent summary banner */}
        <AnimatePresence>
          {agentSummary && (
            <motion.div
              initial={{ opacity: 0, y: -4 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0 }}
              className="flex items-start gap-3 p-3.5 rounded-xl bg-secondary/50 border border-border text-foreground text-xs sm:text-sm"
            >
              <TrendingUp className="w-4 h-4 text-positive shrink-0 mt-0.5" />
              <span>{agentSummary}</span>
            </motion.div>
          )}
        </AnimatePresence>
      </div>

      {/* ── Error banner ────────────────────────────────────────────────── */}
      {error && (
        <div className="flex items-center justify-between gap-3 p-4 rounded-xl bg-destructive/10 border border-destructive/20 text-destructive text-sm">
          <div className="flex items-center gap-2.5">
            <AlertCircle className="w-4 h-4 text-destructive shrink-0" />
            <span>{error}</span>
          </div>
          <button
            onClick={loadData}
            className="px-3 py-1 rounded-lg bg-destructive/15 hover:bg-destructive/25 text-xs font-semibold text-destructive transition-colors cursor-pointer border border-destructive/30"
          >
            Retry
          </button>
        </div>
      )}

      {/* ── Loading state ───────────────────────────────────────────────── */}
      <SkeletonSwap loading={loading} skeleton={<AgentLoadingSkeleton />}>
        {() => (
          <>
            {/* ── Empty state (no recommendations yet) ────────────────────────── */}
            {recommendations.length === 0 && (
              <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
                <div className="lg:col-span-7">
                  <AgentEmptyState onRun={handleRunAgent} isRunning={running} />
                </div>
                <div className="lg:col-span-5 space-y-6">
                  {dailyPlan && (
                    <AgentDailyPlanComponent plan={dailyPlan} onUpdate={setDailyPlan} />
                  )}
                  <AgentHistory history={history} />
                </div>
              </div>
            )}

            {/* ── Main Content (B, C, D, E, F) ─────────────────────────────────── */}
            {recommendations.length > 0 && (
              <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
                {/* Left column (7/12): B. Today's Top Recommendation + C. Recommendation Feed */}
                <div className="lg:col-span-7 space-y-5">
                  {/* B. Today's Top Recommendation */}
                  {topRec && (
                    <div>
                      <div className="flex items-center justify-between mb-2.5">
                        <p className="text-xs font-semibold text-primary">
                          ★ Today&apos;s Top Recommendation
                        </p>
                        <span className="text-xs text-muted-foreground">
                          Highest Priority Action
                        </span>
                      </div>
                      <AgentRecommendationCard
                        recommendation={topRec}
                        onUpdate={handleRecUpdate}
                        featured
                      />
                    </div>
                  )}

                  {/* C. Recommendation Feed */}
                  {otherRecs.length > 0 && (
                    <div className="space-y-3">
                      <p className="text-xs font-semibold text-muted-foreground">
                        Up Next in Your Queue ({otherRecs.length})
                      </p>
                      <AnimatePresence>
                        {otherRecs.map((rec) => (
                          <AgentRecommendationCard
                            key={rec.id}
                            recommendation={rec}
                            onUpdate={handleRecUpdate}
                            compact
                          />
                        ))}
                      </AnimatePresence>
                    </div>
                  )}
                </div>

                {/* Right column (5/12): D. Daily Learning Plan + F. History */}
                <div className="lg:col-span-5 space-y-6">
                  {dailyPlan && (
                    <AgentDailyPlanComponent plan={dailyPlan} onUpdate={setDailyPlan} />
                  )}
                  <AgentHistory history={history} />
                </div>
              </div>
            )}
          </>
        )}
      </SkeletonSwap>

      {/* ── Financial Education Disclaimer ──────────────────────────────── */}
      <div className="flex items-start gap-2.5 p-3.5 rounded-xl bg-card border border-border text-xs text-muted-foreground leading-relaxed">
        <ShieldAlert className="w-4 h-4 text-muted-foreground shrink-0 mt-0.5" />
        <p>
          <strong className="text-foreground font-semibold">Educational Guidance Only:</strong> The FinVerse Personal Finance Intelligence Agent analyses your learning progress and quiz scores to recommend educational lessons, quizzes, and articles. It does not provide personalised investment, tax, or brokerage advice.
        </p>
      </div>
    </div>
  );
}
