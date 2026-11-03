"use client";

import Link from "next/link";
import { ArrowUpRight, CheckCircle2 } from "lucide-react";
import { CategoryIcon } from "@/components/ui/CategoryIcon";
import type { Category } from "@/types/learn";

interface CategoryCardProps {
  category: Category;
  progressPercent?: number;
  completedLessons?: number;
}

export function CategoryCard({
  category,
  progressPercent = 0,
  completedLessons = 0,
}: CategoryCardProps) {
  const tint = category.color || "#FF6B35";
  const count = category.lessonCount ?? 0;
  const isCompleted = count > 0 && completedLessons >= count;

  return (
    <Link
      href={`/learn/${category.slug}`}
      id={`category-card-${category.slug}`}
      aria-label={`Browse ${category.name} curriculum track`}
      className="group relative flex h-full min-w-0 flex-col justify-between rounded-2xl border border-border bg-card p-5 sm:p-6 shadow-xs hover:border-border-strong hover:bg-secondary/40 transition-all duration-200 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary"
    >
      <div>
        {/* Top Header: Icon & Link Affordance */}
        <div className="flex items-start justify-between gap-3">
          <div className="flex h-11 w-11 shrink-0 items-center justify-center rounded-xl border border-border/70 bg-secondary/80 text-foreground transition-transform group-hover:scale-105">
            <CategoryIcon name={category.icon} size={20} className="shrink-0 text-primary" />
          </div>

          <div className="flex items-center gap-1.5">
            {isCompleted && (
              <span className="flex items-center gap-1 px-2 py-0.5 rounded-md bg-positive/10 border border-positive/20 text-positive text-[10px] font-mono font-semibold">
                <CheckCircle2 size={11} />
                Done
              </span>
            )}
            <div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-lg text-muted-foreground group-hover:text-foreground group-hover:bg-secondary transition-colors">
              <ArrowUpRight size={16} />
            </div>
          </div>
        </div>

        {/* Track Title */}
        <h3 className="mt-4 text-base font-bold leading-snug text-foreground group-hover:text-primary transition-colors tracking-tight">
          {category.name}
        </h3>

        {/* Short Description */}
        <p className="mt-2 line-clamp-2 min-h-[2.5rem] text-xs sm:text-sm leading-relaxed text-muted-foreground">
          {category.description}
        </p>
      </div>

      {/* Progress & Lesson Count Footer */}
      <div className="mt-5 border-t border-border pt-3.5 space-y-2">
        <div className="flex items-center justify-between text-xs">
          <span className="font-mono text-[11px] font-medium text-muted-foreground">
            {count} {count === 1 ? "lesson" : "lessons"}
          </span>

          {progressPercent > 0 ? (
            <span className="font-mono text-[11px] font-bold text-foreground">
              {progressPercent}% completed
            </span>
          ) : (
            <span
              className="h-2 w-2 rounded-full"
              style={{ backgroundColor: tint, opacity: 0.85 }}
              aria-hidden="true"
            />
          )}
        </div>

        {/* Mini Progress Track */}
        {progressPercent > 0 && (
          <div className="h-1.5 w-full rounded-full bg-secondary overflow-hidden">
            <div
              className={`h-full rounded-full transition-all duration-500 ${
                isCompleted ? "bg-positive" : "bg-primary"
              }`}
              style={{ width: `${progressPercent}%` }}
            />
          </div>
        )}
      </div>
    </Link>
  );
}
