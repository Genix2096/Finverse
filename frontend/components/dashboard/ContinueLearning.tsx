"use client";

import Link from "next/link";
import { BookOpen, ChevronRight, CheckCircle2, Clock } from "lucide-react";
import type { LessonProgress } from "@/types/learn";
import { Button } from "@/components/ui/Button";

interface ContinueLearningProps {
  progress: LessonProgress[];
}

export default function ContinueLearning({ progress }: ContinueLearningProps) {
  const inProgress = progress.filter((p) => !p.completed).slice(0, 3);

  if (inProgress.length === 0) {
    return (
      <div className="rounded-2xl border border-border bg-card p-5 sm:p-6 flex flex-col justify-between shadow-xs hover:border-border-strong transition-all h-full">
        <div className="flex items-center justify-between mb-4">
          <div className="flex items-center gap-3">
            <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-foreground">
              <BookOpen size={16} />
            </div>
            <div>
              <h3 className="text-base font-bold text-foreground tracking-tight">
                Curriculum Queue
              </h3>
              <p className="text-xs text-muted-foreground mt-0.5">
                Active modules in your learning stream
              </p>
            </div>
          </div>
        </div>

        <div className="flex flex-col items-center justify-center my-auto py-10 px-4 text-center rounded-xl bg-secondary/35 border border-border/80">
          <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-secondary text-muted-foreground mb-2.5">
            <CheckCircle2 size={18} />
          </div>
          <p className="text-sm font-semibold text-foreground">Queue Ready</p>
          <p className="text-xs text-muted-foreground mt-1 max-w-xs leading-relaxed">
            You have no lessons currently paused. Explore the curriculum catalog to launch your next module.
          </p>
          <Link href="/learn" className="mt-4">
            <Button size="sm">Explore Curriculum</Button>
          </Link>
        </div>
      </div>
    );
  }

  return (
    <div className="rounded-2xl border border-border bg-card p-5 sm:p-6 flex flex-col justify-between shadow-xs hover:border-border-strong transition-all h-full">
      <div className="flex items-center justify-between mb-4">
        <div className="flex items-center gap-3">
          <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-foreground">
            <BookOpen size={16} />
          </div>
          <div>
            <h3 className="text-base font-bold text-foreground tracking-tight">
              Continue Learning
            </h3>
            <p className="text-xs text-muted-foreground mt-0.5">
              Pick up where you left off
            </p>
          </div>
        </div>
        <Link
          href="/learn"
          className="text-xs font-semibold text-muted-foreground hover:text-foreground transition-colors"
        >
          View all
        </Link>
      </div>

      <div className="space-y-3 my-auto">
        {inProgress.map((p) => {
          const lesson = p.lesson;
          return (
            <Link
              key={p.lessonId}
              href={
                lesson
                  ? `/learn/${lesson.categorySlug}/${lesson.slug}`
                  : `/learn`
              }
              className="flex items-center justify-between p-3.5 rounded-xl border border-border/80 bg-secondary/35 hover:bg-secondary/60 hover:border-border-strong transition-all group"
            >
              <div className="min-w-0 flex-1 mr-3">
                <div className="flex items-center justify-between gap-2 mb-1.5">
                  <span className="text-[10px] font-semibold text-muted-foreground uppercase tracking-wider">
                    {lesson?.categoryName || "Finance"}
                  </span>
                  <div className="flex items-center gap-2">
                    {lesson?.estimatedReadingTime && (
                      <span className="flex items-center gap-1 text-[10px] text-muted-foreground font-mono">
                        <Clock size={11} />
                        {lesson.estimatedReadingTime}m
                      </span>
                    )}
                    {lesson?.difficulty && (
                      <span className="rounded-md bg-secondary border border-border/60 px-1.5 py-0.2 text-[9px] font-semibold uppercase font-mono text-muted-foreground">
                        {lesson.difficulty}
                      </span>
                    )}
                  </div>
                </div>

                <p className="text-xs font-bold text-foreground truncate group-hover:text-primary transition-colors">
                  {lesson?.title || `Lesson ${p.lessonId}`}
                </p>

                <div className="flex items-center gap-2.5 mt-2">
                  <div className="h-1.5 flex-1 max-w-[140px] rounded-full bg-secondary overflow-hidden">
                    <div
                      className="h-full rounded-full bg-primary transition-all duration-300"
                      style={{ width: `${Math.max(p.progressPercentage, 5)}%` }}
                    />
                  </div>
                  <span className="text-[10px] font-mono font-medium text-muted-foreground">
                    {p.progressPercentage}%
                  </span>
                </div>
              </div>

              <div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-lg bg-secondary text-muted-foreground group-hover:text-foreground group-hover:bg-primary/10 transition-colors">
                <ChevronRight size={15} />
              </div>
            </Link>
          );
        })}
      </div>
    </div>
  );
}
