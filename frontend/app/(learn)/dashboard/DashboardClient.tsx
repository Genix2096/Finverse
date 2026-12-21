"use client";

import { useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import { Flame, TrendingUp, Sparkles, RefreshCw } from "lucide-react";
import { useAuth } from "@/context/AuthContext";
import { getDashboardStats } from "@/lib/dashboard-api";
import { getAgentOverview, getDailyPlan, runAgent } from "@/lib/agent-api";
import type { DashboardStats } from "@/types/dashboard";
import type { AgentRunResult, AgentDailyPlan } from "@/types/agent";
import { Button } from "@/components/ui/Button";
import { Skeleton } from "@/components/ui/Skeleton";

import ExecutiveKpiBar from "@/components/dashboard/ExecutiveKpiBar";
import AgentSpotlightConsole from "@/components/dashboard/AgentSpotlightConsole";
import WeeklyChart from "@/components/dashboard/WeeklyChart";
import ContinueLearning from "@/components/dashboard/ContinueLearning";
import RecentQuizzes from "@/components/dashboard/RecentQuizzes";
import RecommendedLessons from "@/components/dashboard/RecommendedLessons";
import MilestonesHub from "@/components/dashboard/MilestonesHub";

export default function DashboardClient() {
  const { isAuthenticated, isLoading, user } = useAuth();
  const router = useRouter();

  const [stats, setStats] = useState<DashboardStats | null>(null);
  const [agentOverview, setAgentOverview] = useState<AgentRunResult | null>(null);
  const [dailyPlan, setDailyPlan] = useState<AgentDailyPlan | null>(null);
  const [runningAgent, setRunningAgent] = useState(false);
  const [agentError, setAgentError] = useState<string | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    if (!isLoading && !isAuthenticated) {
      router.push("/login");
    }
  }, [isAuthenticated, isLoading, router]);

  useEffect(() => {
    if (!isAuthenticated) return;

    Promise.all([
      getDashboardStats(),
      getAgentOverview().catch(() => null),
      getDailyPlan().catch(() => null),
    ])
      .then(([dashStats, ov, plan]) => {
        setStats(dashStats);
        setAgentOverview(ov);
        setDailyPlan(plan);
      })
      .catch((e) => setError(e?.message ?? "Failed to load dashboard"))
      .finally(() => setLoading(false));
  }, [isAuthenticated]);

  async function handleQuickRunAgent() {
    setRunningAgent(true);
    setAgentError(null);
    try {
      const res = await runAgent();
      setAgentOverview(res);
      const plan = await getDailyPlan().catch(() => null);
      if (plan) setDailyPlan(plan);
    } catch (err) {
      setAgentError(err instanceof Error ? err.message : "Agent run failed");
    } finally {
      setRunningAgent(false);
    }
  }

  // ── Premium Skeleton Loading State ─────────────────────────────
  if (isLoading || loading) {
    return (
      <div className="space-y-6 sm:space-y-8 animate-in fade-in-50 duration-300">
        {/* Header Skeleton */}
        <div className="flex flex-col md:flex-row md:items-center md:justify-between gap-4 pb-1">
          <div className="space-y-2">
            <Skeleton className="h-8 w-64 rounded-xl" />
            <Skeleton className="h-4 w-96 max-w-full rounded-lg" />
          </div>
          <Skeleton className="h-10 w-36 rounded-xl" />
        </div>

        {/* KPI Skeleton Grid */}
        <div className="grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-4 gap-4 sm:gap-5">
          {Array.from({ length: 4 }).map((_, i) => (
            <div key={i} className="rounded-2xl border border-border bg-card p-5 sm:p-6 space-y-4">
              <div className="flex justify-between items-center">
                <Skeleton className="h-4 w-28 rounded-md" />
                <Skeleton className="h-9 w-9 rounded-xl" />
              </div>
              <Skeleton className="h-8 w-24 rounded-lg" />
              <Skeleton className="h-2 w-full rounded-full" />
            </div>
          ))}
        </div>

        {/* Agent Spotlight Skeleton */}
        <div className="rounded-2xl border border-border bg-card p-5 sm:p-6 space-y-5">
          <div className="flex justify-between items-center pb-4 border-b border-border">
            <div className="flex items-center gap-3">
              <Skeleton className="h-11 w-11 rounded-xl" />
              <div className="space-y-1.5">
                <Skeleton className="h-5 w-48 rounded-md" />
                <Skeleton className="h-3.5 w-64 rounded-md" />
              </div>
            </div>
            <Skeleton className="h-9 w-28 rounded-xl" />
          </div>
          <div className="grid grid-cols-1 lg:grid-cols-12 gap-5">
            <Skeleton className="lg:col-span-7 h-48 rounded-xl" />
            <Skeleton className="lg:col-span-5 h-48 rounded-xl" />
          </div>
        </div>

        {/* Two-Column Skeletons */}
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
          <Skeleton className="lg:col-span-7 h-72 rounded-2xl" />
          <Skeleton className="lg:col-span-5 h-72 rounded-2xl" />
        </div>
      </div>
    );
  }

  // ── Error State ────────────────────────────────────────────────
  if (error || !stats) {
    return (
      <div className="flex min-h-[60vh] items-center justify-center p-4">
        <div className="text-center rounded-2xl border border-border bg-card p-8 sm:p-10 max-w-md shadow-panel space-y-4">
          <div className="h-12 w-12 rounded-2xl bg-secondary border border-border/80 text-foreground flex items-center justify-center mx-auto">
            <TrendingUp size={22} className="text-primary" />
          </div>
          <div>
            <h2 className="text-lg font-bold text-foreground tracking-tight">Telemetry Unavailable</h2>
            <p className="text-xs text-muted-foreground mt-1.5 leading-relaxed">
              {error ?? "Could not connect to session telemetry"}
            </p>
          </div>
          <Button onClick={() => window.location.reload()} size="sm" className="mt-2">
            Retry Connection
          </Button>
        </div>
      </div>
    );
  }

  const { xpSummary, streak } = stats;
  const firstName = stats.user.firstName || user?.firstName || "Learner";

  return (
    <div className="space-y-6 sm:space-y-8 animate-in fade-in-50 duration-300">
      {/* ── A. Welcome Header ───────────────────────────────────────── */}
      <div className="flex flex-col md:flex-row md:items-center md:justify-between gap-4 pb-1">
        <div className="space-y-1.5 max-w-2xl">
          <h1 className="text-2xl sm:text-3xl font-extrabold text-foreground tracking-tight">
            Welcome back, {firstName}
          </h1>
          <p className="text-xs sm:text-sm text-muted-foreground leading-relaxed">
            {streak.activeToday
              ? `You're maintaining a ${streak.currentStreak}-day learning streak. Advance through your roadmap today.`
              : "Complete a curriculum lesson or practice assessment today to maintain your streak."}
          </p>
        </div>

        {/* Streak Telemetry Badge */}
        <div className="flex items-center gap-2 self-start md:self-auto shrink-0">
          <div className="flex items-center gap-2.5 px-3.5 py-2 rounded-xl bg-card border border-border text-foreground shadow-xs">
            <Flame size={16} className="text-amber-500 shrink-0" />
            <span className="font-mono text-xs font-bold">
              {streak.currentStreak} Day Streak
            </span>
            <span
              className={`h-2 w-2 rounded-full ${
                streak.activeToday ? "bg-positive animate-pulse" : "bg-amber-500"
              }`}
            />
          </div>
        </div>
      </div>

      {/* ── B. Key Performance Indicators (KPI Overview) ──────────── */}
      <section aria-label="Key Performance Indicators">
        <ExecutiveKpiBar
          xpSummary={xpSummary}
          lessonsCompleted={stats.lessonsCompleted}
          lessonsInProgress={stats.lessonsInProgress}
          quizzesPassed={stats.quizzesPassed}
          perfectScores={stats.perfectScores}
          avgQuizScore={stats.avgQuizScore}
          currentStreak={streak.currentStreak}
          longestStreak={streak.longestStreak}
          activeToday={streak.activeToday}
        />
      </section>

      {/* ── C. Finance Intelligence Agent Spotlight ─────────────────── */}
      <section aria-label="Finance Intelligence Agent">
        {agentError && (
          <p
            role="alert"
            className="mb-4 p-4 rounded-xl border border-destructive/30 bg-destructive/10 text-sm text-destructive"
          >
            {agentError}
          </p>
        )}
        <AgentSpotlightConsole
          agentOverview={agentOverview}
          recommendation={stats.recommendation}
          onRunAgent={handleQuickRunAgent}
          running={runningAgent}
        />
      </section>

      {/* ── D & E. Learning Analytics & Continue Learning ───────────── */}
      <section aria-label="Learning Analytics & Queue" className="grid grid-cols-1 lg:grid-cols-12 gap-5 sm:gap-6 items-stretch">
        <div className="lg:col-span-7">
          <WeeklyChart data={stats.weeklyActivity} />
        </div>
        <div className="lg:col-span-5">
          <ContinueLearning progress={stats.recentProgress} />
        </div>
      </section>

      {/* ── F & G. Assessments & Recommended Focus ──────────────────── */}
      <section aria-label="Assessments and Target Focus" className="grid grid-cols-1 lg:grid-cols-12 gap-5 sm:gap-6 items-stretch">
        <div className="lg:col-span-7">
          <RecentQuizzes quizzes={stats.recentQuizzes} />
        </div>
        <div className="lg:col-span-5">
          <RecommendedLessons recommendation={stats.recommendation} />
        </div>
      </section>

      {/* ── H. Achievements & Milestones Hub ────────────────────────── */}
      <section aria-label="Recognition and Milestones">
        <MilestonesHub
          badges={stats.earnedBadges}
          totalBadges={stats.totalBadges}
          achievements={stats.unlockedAchievements}
          totalAchievements={stats.totalAchievements}
        />
      </section>
    </div>
  );
}
