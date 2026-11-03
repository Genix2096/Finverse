"use client";

import Link from "next/link";
import { Trophy, ArrowUpRight } from "lucide-react";
import type { QuizAttemptSummary } from "@/types/quiz";
import { Button } from "@/components/ui/Button";

interface RecentQuizzesProps {
  quizzes: QuizAttemptSummary[];
}

export default function RecentQuizzes({ quizzes }: RecentQuizzesProps) {
  if (quizzes.length === 0) {
    return (
      <div className="rounded-2xl border border-border bg-card p-5 sm:p-6 flex flex-col justify-between shadow-xs hover:border-border-strong transition-all h-full">
        <div className="flex items-center justify-between mb-4">
          <div className="flex items-center gap-3">
            <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-positive">
              <Trophy size={16} />
            </div>
            <div>
              <h3 className="text-base font-bold text-foreground tracking-tight">
                Recent Assessments
              </h3>
              <p className="text-xs text-muted-foreground mt-0.5">
                Comprehension scores & performance history
              </p>
            </div>
          </div>
        </div>

        <div className="flex flex-col items-center justify-center my-auto py-10 px-4 text-center rounded-xl bg-secondary/35 border border-border/80">
          <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-secondary text-muted-foreground mb-2.5">
            <Trophy size={18} />
          </div>
          <p className="text-sm font-semibold text-foreground">No assessments taken yet</p>
          <p className="text-xs text-muted-foreground mt-1 max-w-xs leading-relaxed">
            Test your knowledge after completing lessons to earn XP bonuses and unlock mastery badges.
          </p>
          <Link href="/quizzes" className="mt-4">
            <Button size="sm" rightIcon={<ArrowUpRight size={13} />}>
              Enter Quiz Arena
            </Button>
          </Link>
        </div>
      </div>
    );
  }

  return (
    <div className="rounded-2xl border border-border bg-card p-5 sm:p-6 flex flex-col justify-between shadow-xs hover:border-border-strong transition-all h-full">
      <div className="flex items-center justify-between mb-4">
        <div className="flex items-center gap-3">
          <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-positive">
            <Trophy size={16} />
          </div>
          <div>
            <h3 className="text-base font-bold text-foreground tracking-tight">
              Recent Assessments
            </h3>
            <p className="text-xs text-muted-foreground mt-0.5">Quiz performance & score outcomes</p>
          </div>
        </div>
        <Link
          href="/quizzes"
          className="text-xs font-semibold text-muted-foreground hover:text-foreground transition-colors"
        >
          View all →
        </Link>
      </div>

      <div className="space-y-3 flex-1 my-auto">
        {quizzes.map((q) => (
          <div
            key={q.attemptId}
            className="flex items-center justify-between gap-3 p-3.5 rounded-xl border border-border/80 bg-secondary/35 hover:bg-secondary/60 hover:border-border-strong transition-all"
          >
            <div className="flex items-center gap-3 min-w-0">
              <span
                className={`h-2.5 w-2.5 rounded-full shrink-0 ${
                  q.passed ? "bg-positive shadow-xs" : "bg-destructive"
                }`}
              />
              <div className="min-w-0">
                <Link
                  href={`/quizzes/${q.lessonSlug}`}
                  className="text-xs font-bold text-foreground hover:text-primary transition-colors truncate block"
                >
                  {q.lessonTitle}
                </Link>
                <div className="flex items-center gap-2 text-[11px] text-muted-foreground mt-0.5">
                  <span className="font-mono text-foreground font-semibold">
                    {q.correctCount}/{q.totalQuestions} correct
                  </span>
                  <span>·</span>
                  <span className="font-mono font-medium">+{q.xpAwarded} XP</span>
                </div>
              </div>
            </div>

            <span
              className={`font-mono text-xs font-bold px-2.5 py-1 rounded-md border shrink-0 ${
                q.passed
                  ? "text-positive bg-positive/10 border-positive/25"
                  : "text-destructive bg-destructive/10 border-destructive/25"
              }`}
            >
              {q.percentage}%
            </span>
          </div>
        ))}
      </div>
    </div>
  );
}
