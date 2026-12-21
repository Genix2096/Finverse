"use client";

import Link from "next/link";
import { Clock, Bookmark, ChevronRight, CheckCircle2 } from "lucide-react";
import type { LessonSummary } from "@/types/learn";

interface LessonCardProps {
  lesson: LessonSummary;
  showBookmark?: boolean;
  isBookmarked?: boolean;
  onBookmarkToggle?: (lessonId: string) => void;
  isCompleted?: boolean;
  progressPercent?: number;
}

const difficultyConfig: Record<
  string,
  { label: string; colorClass: string; bgClass: string; borderClass: string }
> = {
  BEGINNER: {
    label: "Beginner",
    colorClass: "text-positive",
    bgClass: "bg-positive/10",
    borderClass: "border-positive/25",
  },
  INTERMEDIATE: {
    label: "Intermediate",
    colorClass: "text-amber-800 dark:text-amber-400",
    bgClass: "bg-amber-500/10",
    borderClass: "border-amber-500/25",
  },
  ADVANCED: {
    label: "Advanced",
    colorClass: "text-red-700 dark:text-red-400",
    bgClass: "bg-red-500/10",
    borderClass: "border-red-500/25",
  },
};

export function LessonCard({
  lesson,
  showBookmark,
  isBookmarked,
  onBookmarkToggle,
  isCompleted = false,
  progressPercent = 0,
}: LessonCardProps) {
  const diff = difficultyConfig[lesson.difficulty] ?? difficultyConfig.BEGINNER;

  return (
    <div className="group relative flex flex-col justify-between p-5 rounded-2xl border border-border bg-card hover:border-border-strong hover:bg-secondary/40 transition-all duration-200 shadow-xs">
      <div>
        {/* Header Meta: Category, Completion & Difficulty */}
        <div className="flex items-center justify-between gap-2 mb-3">
          <span className="text-[11px] font-semibold text-muted-foreground uppercase tracking-wider truncate">
            {lesson.categoryName}
          </span>

          <div className="flex items-center gap-1.5 shrink-0">
            {isCompleted ? (
              <span className="flex items-center gap-1 font-mono text-[9px] font-bold uppercase tracking-wider px-2 py-0.5 rounded-md border bg-positive/10 text-positive border-positive/25">
                <CheckCircle2 size={10} />
                Completed
              </span>
            ) : progressPercent > 0 ? (
              <span className="font-mono text-[9px] font-bold uppercase tracking-wider px-2 py-0.5 rounded-md border bg-primary/10 text-primary border-primary/25">
                {progressPercent}% Done
              </span>
            ) : null}

            <span
              className={`font-mono text-[9px] font-bold uppercase tracking-wider px-2 py-0.5 rounded-md border ${diff.bgClass} ${diff.colorClass} ${diff.borderClass}`}
            >
              {diff.label}
            </span>
          </div>
        </div>

        {/* Lesson Title */}
        <Link
          href={`/learn/${lesson.categorySlug}/${lesson.slug}`}
          className="text-base font-bold text-foreground group-hover:text-primary transition-colors leading-snug line-clamp-2 mb-2 block tracking-tight"
        >
          {lesson.title}
        </Link>

        {/* Short description */}
        <p className="text-xs text-muted-foreground line-clamp-2 leading-relaxed mb-4">
          {lesson.description}
        </p>
      </div>

      {/* Footer Meta */}
      <div className="flex items-center justify-between pt-3.5 border-t border-border mt-auto">
        <div className="flex items-center gap-1.5 text-xs text-muted-foreground font-mono">
          <Clock size={13} className="text-muted-foreground/80" />
          <span>{lesson.estimatedReadingTime} min read</span>
        </div>

        <div className="flex items-center gap-2">
          {showBookmark && onBookmarkToggle && (
            <button
              onClick={(e) => {
                e.preventDefault();
                onBookmarkToggle(lesson.id);
              }}
              className="p-1.5 rounded-lg text-muted-foreground hover:text-foreground hover:bg-secondary transition-colors cursor-pointer"
              aria-label="Bookmark lesson"
            >
              <Bookmark
                size={15}
                className={isBookmarked ? "text-primary fill-primary" : ""}
              />
            </button>
          )}

          <Link
            href={`/learn/${lesson.categorySlug}/${lesson.slug}`}
            className="flex items-center gap-1 text-xs font-semibold text-primary group-hover:translate-x-0.5 transition-transform"
          >
            <span>{isCompleted ? "Review" : progressPercent > 0 ? "Resume" : "Start"}</span>
            <ChevronRight size={14} />
          </Link>
        </div>
      </div>
    </div>
  );
}
