"use client";

import { useEffect, useState } from "react";
import { useRouter } from "next/navigation";
import { Flame } from "lucide-react";
import { useAuth } from "@/context/AuthContext";
import { getDashboardStats } from "@/lib/dashboard-api";
import { getAgentOverview, runAgent } from "@/lib/agent-api";
import type { DashboardStats } from "@/types/dashboard";
import type { AgentRunResult } from "@/types/agent";
import type { Achievement } from "@/types/quiz";
import { gamificationApi } from "@/lib/quiz-api";
import { Button, ButtonLink } from "@/components/ui/Button";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";

import ExecutiveKpiBar from "@/components/dashboard/ExecutiveKpiBar";
import AgentSpotlightConsole from "@/components/dashboard/AgentSpotlightConsole";
import WeeklyChart from "@/components/dashboard/WeeklyChart";
import ContinueLearning from "@/components/dashboard/ContinueLearning";
import RecentQuizzes from "@/components/dashboard/RecentQuizzes";
import RecommendedLessons from "@/components/dashboard/RecommendedLessons";
import { EarnedBadges, Milestones } from "@/components/dashboard/MilestonesHub";
import { DashboardSkeleton } from "@/components/dashboard/DashboardSkeleton";

export default function DashboardClient() {
  const { isAuthenticated, isLoading, user } = useAuth();
  const router = useRouter();

  const [stats, setStats] = useState<DashboardStats | null>(null);
  const [agentOverview, setAgentOverview] = useState<AgentRunResult | null>(null);
  const [upcoming, setUpcoming] = useState<Achievement[]>([]);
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
      gamificationApi.getAchievements().catch(() => []),
    ])
      .then(([dashStats, ov, achievements]) => {
        setStats(dashStats);
        setAgentOverview(ov);
        setUpcoming(achievements.filter((a) => !a.unlocked));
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
    } catch (err) {
      setAgentError(err instanceof Error ? err.message : "Agent run failed");
    } finally {
      setRunningAgent(false);
    }
  }

  return (
    <SkeletonSwap loading={isLoading || loading} skeleton={<DashboardSkeleton />}>
      {renderDashboard}
    </SkeletonSwap>
  );

  function renderDashboard() {
    if (!stats) {
      return (
        <div className="mx-auto mt-16 max-w-md rounded-2xl border border-border bg-card p-8 text-center">
          <h1 className="text-xl font-semibold text-foreground">Your dashboard didn&apos;t load</h1>
          <p className="mt-2 text-muted-foreground">{error ?? "Please try again in a moment."}</p>
          <Button onClick={() => window.location.reload()} className="mt-6">Try again</Button>
        </div>
      );
    }

    const { streak } = stats;
    const firstName = stats.user.firstName || user?.firstName;
    const lesson = stats.recentProgress.find((p) => !p.completed)?.lesson ?? stats.recommendation?.nextLesson;

    return (
      <div className="space-y-6">
        <div className="flex flex-col gap-4 md:flex-row md:items-center md:justify-between">
          <div>
            <h1 className="text-3xl font-semibold text-foreground">
              Welcome back{firstName ? `, ${firstName}` : ""}
            </h1>
            <p className="mt-1 text-muted-foreground">
              {streak.activeToday
                ? "You've studied today, so your streak is safe."
                : "Finish a lesson or a quiz today to keep your streak going."}
            </p>
          </div>
          <div className="flex shrink-0 flex-wrap items-center gap-3">
            <span className="inline-flex h-10 items-center gap-2 rounded-lg bg-reward-tint px-4 text-sm font-medium text-reward-tint-foreground">
              <Flame size={16} aria-hidden="true" />
              {streak.currentStreak} day streak
            </span>
            <ButtonLink href={lesson ? `/learn/${lesson.categorySlug}/${lesson.slug}` : "/learn"}>
              Continue learning
            </ButtonLink>
          </div>
        </div>

        <ExecutiveKpiBar stats={stats} />

        <div className="grid grid-cols-1 gap-4 lg:grid-cols-3">
          <div className="lg:col-span-2">
            <ContinueLearning progress={stats.recentProgress} recommendation={stats.recommendation} />
          </div>
          <WeeklyChart data={stats.weeklyActivity} />
        </div>

        <div className="grid grid-cols-1 gap-4 lg:grid-cols-3">
          <div className="lg:col-span-2">
            <RecentQuizzes quizzes={stats.recentQuizzes} />
          </div>
          <Milestones completed={stats.unlockedAchievements} upcoming={upcoming} />
        </div>

        <div className="grid grid-cols-1 gap-4 lg:grid-cols-3">
          <AgentSpotlightConsole
            agentOverview={agentOverview}
            onRunAgent={handleQuickRunAgent}
            running={runningAgent}
            error={agentError}
          />
          <RecommendedLessons recommendation={stats.recommendation} />
          <EarnedBadges badges={stats.earnedBadges} totalBadges={stats.totalBadges} />
        </div>
      </div>
    );
  }
}
