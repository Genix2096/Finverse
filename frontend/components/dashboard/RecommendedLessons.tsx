"use client";

import Link from "next/link";
import { Compass, ArrowRight, Sparkles } from "lucide-react";
import type { Recommendation } from "@/types/dashboard";
import { Button } from "@/components/ui/Button";

interface RecommendedLessonsProps {
  recommendation: Recommendation | null;
}

export default function RecommendedLessons({ recommendation }: RecommendedLessonsProps) {
  const nextLesson = recommendation?.nextLesson;

  return (
    <div className="rounded-2xl border border-border bg-card p-5 sm:p-6 flex flex-col justify-between shadow-xs hover:border-border-strong transition-all h-full">
      <div>
        {/* Header */}
        <div className="flex items-center justify-between mb-4">
          <div className="flex items-center gap-3">
            <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-primary">
              <Sparkles size={16} />
            </div>
            <div>
              <h3 className="text-base font-bold text-foreground tracking-tight">
                Recommended Focus
              </h3>
              <p className="text-xs text-muted-foreground mt-0.5">Curriculum progression target</p>
            </div>
          </div>
          <span className="rounded-md bg-secondary border border-border/60 px-2.5 py-1 text-[10px] font-semibold uppercase font-mono tracking-wider text-muted-foreground">
            Curated
          </span>
        </div>

        {!recommendation || !nextLesson ? (
          <div className="flex flex-col items-center justify-center py-10 px-4 text-center rounded-xl bg-secondary/35 border border-border/80">
            <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-secondary text-muted-foreground mb-2.5">
              <Compass size={18} />
            </div>
            <p className="text-sm font-semibold text-foreground">Join a Learning Roadmap</p>
            <p className="text-xs text-muted-foreground mt-1 max-w-xs leading-relaxed">
              Select a specialized learning track to unlock personalized curriculum recommendations.
            </p>
            <Link href="/roadmap" className="mt-4">
              <Button size="sm" rightIcon={<ArrowRight size={13} />}>
                Explore Roadmaps
              </Button>
            </Link>
          </div>
        ) : (
          <div className="space-y-3.5">
            {/* Path Progress Strip */}
            <div className="p-4 rounded-xl bg-secondary/35 border border-border/80">
              <div className="flex items-center justify-between text-xs mb-2">
                <span className="font-bold text-foreground truncate text-xs sm:text-sm">
                  {recommendation.pathTitle}
                </span>
                <span className="font-mono text-muted-foreground text-xs shrink-0 font-semibold">
                  {recommendation.completedNodes}/{recommendation.totalNodes} lessons
                </span>
              </div>
              <div className="h-1.5 rounded-full bg-secondary overflow-hidden">
                <div
                  className="h-full rounded-full bg-primary transition-all duration-500"
                  style={{ width: `${recommendation.progressPercentage}%` }}
                />
              </div>
            </div>

            {/* Target Lesson Card */}
            <div className="p-4 rounded-xl border border-border/80 bg-secondary/35">
              <div className="flex items-center justify-between gap-2 mb-2">
                <span className="text-[10px] font-semibold uppercase tracking-wider text-muted-foreground">
                  Next Milestone
                </span>
                {nextLesson.difficulty && (
                  <span className="rounded-md bg-secondary border border-border/60 px-2 py-0.5 text-[10px] font-semibold font-mono text-muted-foreground uppercase">
                    {nextLesson.difficulty}
                  </span>
                )}
              </div>
              <p className="text-sm font-bold text-foreground line-clamp-1">
                {nextLesson.title}
              </p>
              {nextLesson.description && (
                <p className="text-xs text-muted-foreground mt-1.5 line-clamp-2 leading-relaxed">
                  {nextLesson.description}
                </p>
              )}
            </div>
          </div>
        )}
      </div>

      {recommendation && nextLesson && (
        <div className="pt-4 mt-auto">
          <Link
            href={`/learn/${nextLesson.categorySlug}/${nextLesson.slug}`}
          >
            <Button className="w-full" size="sm" rightIcon={<ArrowRight size={13} />}>
              Start Lesson
            </Button>
          </Link>
        </div>
      )}
    </div>
  );
}
