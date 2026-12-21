"use client";

import { Zap, BookOpen, Trophy, Flame } from "lucide-react";
import type { XpSummary } from "@/types/quiz";
import { formatNumber } from "@/lib/utils";

interface ExecutiveKpiBarProps {
  xpSummary: XpSummary;
  lessonsCompleted: number;
  lessonsInProgress: number;
  quizzesPassed: number;
  perfectScores: number;
  avgQuizScore: number;
  currentStreak: number;
  longestStreak: number;
  activeToday: boolean;
}

export default function ExecutiveKpiBar({
  xpSummary,
  lessonsCompleted,
  lessonsInProgress,
  quizzesPassed,
  perfectScores,
  avgQuizScore,
  currentStreak,
  longestStreak,
  activeToday,
}: ExecutiveKpiBarProps) {
  const totalTrackedLessons = Math.max(lessonsCompleted + lessonsInProgress, 1);
  const completionRatio = Math.round((lessonsCompleted / totalTrackedLessons) * 100);

  return (
    <div className="grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-4 gap-4 sm:gap-5">
      {/* 1. Total Experience & Level */}
      <div className="group rounded-2xl border border-border bg-card p-5 sm:p-6 shadow-xs hover:border-border-strong transition-all flex flex-col justify-between">
        <div>
          <div className="flex items-center justify-between gap-3 mb-3">
            <span className="text-xs font-semibold uppercase tracking-wider text-muted-foreground">
              Total Experience
            </span>
            <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-primary transition-transform group-hover:scale-105">
              <Zap size={16} />
            </div>
          </div>

          <div className="space-y-1.5">
            <div className="flex items-baseline gap-1.5">
              <span className="font-mono text-2xl sm:text-3xl font-bold text-foreground tracking-tight">
                {formatNumber(xpSummary.totalXp)}
              </span>
              <span className="text-xs font-semibold text-muted-foreground font-mono">XP</span>
            </div>

            <div className="flex items-center gap-2 pt-0.5 text-xs">
              <span className="px-2 py-0.5 rounded-md bg-secondary font-semibold font-mono text-foreground border border-border/60 text-[11px]">
                Level {xpSummary.level}
              </span>
              <span className="text-muted-foreground truncate font-medium">
                {xpSummary.levelTitle}
              </span>
            </div>
          </div>
        </div>

        {/* Level Progress */}
        <div className="mt-5 pt-3.5 border-t border-border space-y-1.5">
          <div className="flex items-center justify-between text-xs text-muted-foreground">
            <span>Next Level</span>
            <span className="font-mono font-semibold text-foreground">
              {xpSummary.progressPercent.toFixed(0)}%
            </span>
          </div>
          <div className="h-1.5 w-full rounded-full bg-secondary overflow-hidden">
            <div
              className="h-full rounded-full bg-primary transition-all duration-500 ease-out"
              style={{ width: `${Math.max(xpSummary.progressPercent, 4)}%` }}
            />
          </div>
        </div>
      </div>

      {/* 2. Curriculum Mastery */}
      <div className="group rounded-2xl border border-border bg-card p-5 sm:p-6 shadow-xs hover:border-border-strong transition-all flex flex-col justify-between">
        <div>
          <div className="flex items-center justify-between gap-3 mb-3">
            <span className="text-xs font-semibold uppercase tracking-wider text-muted-foreground">
              Curriculum Mastery
            </span>
            <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-foreground transition-transform group-hover:scale-105">
              <BookOpen size={16} />
            </div>
          </div>

          <div className="space-y-1.5">
            <div className="flex items-baseline gap-1.5">
              <span className="font-mono text-2xl sm:text-3xl font-bold text-foreground tracking-tight">
                {lessonsCompleted}
              </span>
              <span className="text-xs font-semibold text-muted-foreground">completed</span>
            </div>

            <p className="text-xs text-muted-foreground pt-0.5 font-medium">
              <span className="text-foreground font-semibold">{lessonsInProgress}</span> in progress
            </p>
          </div>
        </div>

        {/* Completion Progress */}
        <div className="mt-5 pt-3.5 border-t border-border space-y-1.5">
          <div className="flex items-center justify-between text-xs text-muted-foreground">
            <span>Active Progress</span>
            <span className="font-mono font-semibold text-foreground">{completionRatio}%</span>
          </div>
          <div className="h-1.5 w-full rounded-full bg-secondary overflow-hidden">
            <div
              className="h-full rounded-full bg-primary transition-all duration-500 ease-out"
              style={{ width: `${Math.max(completionRatio, 4)}%` }}
            />
          </div>
        </div>
      </div>

      {/* 3. Assessment Accuracy */}
      <div className="group rounded-2xl border border-border bg-card p-5 sm:p-6 shadow-xs hover:border-border-strong transition-all flex flex-col justify-between">
        <div>
          <div className="flex items-center justify-between gap-3 mb-3">
            <span className="text-xs font-semibold uppercase tracking-wider text-muted-foreground">
              Assessment Accuracy
            </span>
            <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-positive transition-transform group-hover:scale-105">
              <Trophy size={16} />
            </div>
          </div>

          <div className="space-y-1.5">
            <div className="flex items-baseline gap-1.5">
              <span className="font-mono text-2xl sm:text-3xl font-bold text-foreground tracking-tight">
                {avgQuizScore}%
              </span>
              <span className="text-xs font-semibold text-muted-foreground">avg score</span>
            </div>

            <p className="text-xs text-muted-foreground pt-0.5 font-medium">
              <span className="text-foreground font-semibold">{quizzesPassed}</span> passed
            </p>
          </div>
        </div>

        {/* Perfect Scores */}
        <div className="mt-5 pt-3.5 border-t border-border flex items-center justify-between text-xs">
          <span className="text-muted-foreground font-medium">100% Scores</span>
          <span className="font-mono font-semibold text-foreground px-2 py-0.5 rounded-md bg-secondary border border-border/60 text-[11px]">
            {perfectScores} assessment{perfectScores !== 1 ? "s" : ""}
          </span>
        </div>
      </div>

      {/* 4. Consistency Streak */}
      <div className="group rounded-2xl border border-border bg-card p-5 sm:p-6 shadow-xs hover:border-border-strong transition-all flex flex-col justify-between">
        <div>
          <div className="flex items-center justify-between gap-3 mb-3">
            <span className="text-xs font-semibold uppercase tracking-wider text-muted-foreground">
              Consistency Streak
            </span>
            <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-amber-500 transition-transform group-hover:scale-105">
              <Flame size={16} />
            </div>
          </div>

          <div className="space-y-1.5">
            <div className="flex items-baseline gap-1.5">
              <span className="font-mono text-2xl sm:text-3xl font-bold text-foreground tracking-tight">
                {currentStreak}d
              </span>
              <span className="text-xs font-semibold text-muted-foreground">current</span>
            </div>

            <p className="text-xs text-muted-foreground pt-0.5 font-medium">
              Record: <span className="font-mono text-foreground font-semibold">{longestStreak} days</span>
            </p>
          </div>
        </div>

        {/* Today Status Pill */}
        <div className="mt-5 pt-3.5 border-t border-border flex items-center justify-between text-xs">
          <span className="text-muted-foreground font-medium">Today</span>
          <span
            className={`font-semibold font-mono px-2.5 py-0.5 rounded-md border text-[11px] flex items-center gap-1.5 ${
              activeToday
                ? "bg-positive/10 text-positive border-positive/25"
                : "bg-secondary text-muted-foreground border-border"
            }`}
          >
            <span
              className={`h-1.5 w-1.5 rounded-full ${
                activeToday ? "bg-positive animate-pulse" : "bg-muted-foreground/60"
              }`}
            />
            {activeToday ? "Completed" : "Action Due"}
          </span>
        </div>
      </div>
    </div>
  );
}
