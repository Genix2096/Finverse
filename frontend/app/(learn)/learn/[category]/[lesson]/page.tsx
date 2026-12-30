"use client";

import { useEffect, useState } from "react";
import { useParams } from "next/navigation";
import Link from "next/link";
import {
  ArrowLeft,
  ArrowRight,
  Clock,
  BookOpen,
  ChevronRight,
} from "lucide-react";
import { getLesson } from "@/lib/learn-api";
import { MarkdownRenderer } from "@/components/learn/MarkdownRenderer";
import { TableOfContents } from "@/components/learn/TableOfContents";
import { ReadingProgress } from "@/components/learn/ReadingProgress";
import { BookmarkButton } from "@/components/learn/BookmarkButton";
import type { LessonDetail } from "@/types/learn";
import { LessonSkeleton } from "@/components/ui/PageSkeletons";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";

const difficultyConfig: Record<
  string,
  { label: string; color: string; bg: string; border: string }
> = {
  BEGINNER: {
    label: "Beginner",
    color: "text-positive",
    bg: "bg-positive/10",
    border: "border-positive/20",
  },
  INTERMEDIATE: {
    label: "Intermediate",
    color: "text-warning",
    bg: "bg-warning/10",
    border: "border-warning/20",
  },
  ADVANCED: {
    label: "Advanced",
    color: "text-destructive",
    bg: "bg-destructive/10",
    border: "border-destructive/20",
  },
};

export default function LessonPage() {
  const params = useParams<{ category: string; lesson: string }>();
  const { lesson: lessonSlug } = params;

  const [lesson, setLesson] = useState<LessonDetail | null>(null);
  const [loading, setLoading] = useState(true);
  const [notFound, setNotFound] = useState(false);

  useEffect(() => {
    async function load() {
      setLoading(true);
      try {
        const data = await getLesson(lessonSlug);
        setLesson(data);
        document.title = `${data.title} | FinVerse`;
      } catch {
        setNotFound(true);
      } finally {
        setLoading(false);
      }
    }
    load();
  }, [lessonSlug]);

  return (
    <SkeletonSwap loading={loading} skeleton={<LessonSkeleton />}>
      {renderPage}
    </SkeletonSwap>
  );

  function renderPage() {
  if (notFound || !lesson) {
      return (
        <div className="flex min-h-[60vh] flex-col items-center justify-center text-center p-8">
          <div className="h-12 w-12 rounded-2xl bg-card border border-border flex items-center justify-center text-muted-foreground mb-4">
            <BookOpen size={24} />
          </div>
          <h2 className="text-xl font-semibold text-foreground mb-2">Lesson Not Found</h2>
          <p className="text-sm text-muted-foreground max-w-sm mb-6">
            The requested financial lesson could not be loaded or may have been relocated.
          </p>
          <Link
            href="/learn"
            className="pressable inline-flex items-center gap-2 px-4 py-2 rounded-xl text-xs font-semibold bg-primary text-primary-foreground hover:bg-primary/90 transition-colors"
          >
            <ArrowLeft size={14} />
            <span>Return to Curriculum</span>
          </Link>
        </div>
      );
    }

    const diff = difficultyConfig[lesson.difficulty] || difficultyConfig.BEGINNER;

    return (
      <>
        <ReadingProgress lessonId={lesson.id} />

        <div className="space-y-6 sm:space-y-8">
          {/* ── Lesson Header ────────────────────────────────────── */}
          <div className="rounded-2xl border border-border bg-card p-6 sm:p-8">
            {/* Breadcrumbs */}
            <nav className="flex flex-wrap items-center gap-2 text-xs text-muted-foreground mb-4">
              <Link href="/learn" className="hover:text-foreground transition-colors">
                Curriculum
              </Link>
              <ChevronRight size={13} className="text-muted-foreground" />
              <Link
                href={`/learn/${lesson.categorySlug}`}
                className="hover:text-foreground transition-colors"
              >
                {lesson.categoryName}
              </Link>
              <ChevronRight size={13} className="text-muted-foreground" />
              <span className="text-foreground font-medium truncate max-w-xs sm:max-w-md">
                {lesson.title}
              </span>
            </nav>

            <div className="flex flex-col sm:flex-row sm:items-start sm:justify-between gap-6">
              <div className="space-y-3 flex-1 min-w-0">
                <div className="flex flex-wrap items-center gap-2.5">
                  <span
                    className="text-xs font-semibold px-2 py-0.5 rounded-md border border-border bg-secondary text-foreground"
                  >
                    {lesson.categoryName}
                  </span>

                  <span
                    className={`text-xs font-semibold px-2 py-0.5 rounded-md border ${diff.bg} ${diff.color} ${diff.border}`}
                  >
                    {diff.label}
                  </span>

                  <span className="flex items-center gap-1 text-xs text-muted-foreground">
                    <Clock size={12} />
                    <span>{lesson.estimatedReadingTime} min read</span>
                  </span>
                </div>

                <h1 className="text-2xl sm:text-3xl lg:text-4xl font-semibold text-foreground leading-tight">
                  {lesson.title}
                </h1>

                <p className="text-sm sm:text-base text-muted-foreground leading-relaxed max-w-3xl">
                  {lesson.description}
                </p>
              </div>

              <div className="shrink-0 flex items-center gap-3">
                <BookmarkButton
                  key={lesson.id}
                  lessonId={lesson.id}
                  initialBookmarked={lesson.bookmarked}
                />
              </div>
            </div>
          </div>

          {/* ── Two-Column Reader Canvas ──────────────────────────── */}
          <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 lg:gap-8 items-start">
            {/* Main Reading Column (8 Columns) */}
            <article className="lg:col-span-8 rounded-2xl border border-border bg-card p-6 sm:p-9 text-foreground">
              <MarkdownRenderer content={lesson.markdownContent} />
            </article>

            {/* Sticky Sidebar Navigation (4 Columns) */}
            <aside className="lg:col-span-4 space-y-5 lg:sticky lg:top-20">
              {/* Table of Contents */}
              <div className="rounded-2xl border border-border bg-card p-5">
                <TableOfContents content={lesson.markdownContent} />
              </div>

              {/* Assessment Shortcut */}
              <div className="rounded-2xl border border-border bg-card p-5 space-y-3">
                <div className="flex items-center gap-2 text-xs font-semibold text-primary">
                  <span>Quiz Assessment</span>
                </div>
                <p className="text-xs text-muted-foreground leading-relaxed">
                  Test your mastery of this lesson's key concepts to lock in retention and claim XP rewards.
                </p>
                <Link
                  href={`/quizzes/${lesson.slug}`}
                  className="pressable flex items-center justify-center gap-2 w-full py-2.5 px-4 rounded-xl text-xs font-semibold text-primary-foreground bg-primary hover:bg-primary/90 transition-all"
                >
                  <span>Take Comprehension Quiz</span>
                  <ArrowRight size={13} />
                </Link>
              </div>
            </aside>
          </div>

          {/* ── Navigation Between Lessons ───────────────────────── */}
          {(lesson.previousLesson || lesson.nextLesson) && (
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-4 pt-4 border-t border-border">
              {lesson.previousLesson ? (
                <Link
                  href={`/learn/${lesson.categorySlug}/${lesson.previousLesson.slug}`}
                  className="pressable group flex flex-col justify-between p-4 rounded-2xl border border-border bg-card hover:border-primary/30 hover:bg-secondary transition-all"
                >
                  <span className="flex items-center gap-1.5 text-xs font-semibold text-muted-foreground mb-1">
                    <ArrowLeft size={13} className="group-hover:-translate-x-1 transition-transform" />
                    <span>Previous Lesson</span>
                  </span>
                  <span className="text-sm font-semibold text-foreground group-hover:text-primary transition-colors line-clamp-1">
                    {lesson.previousLesson.title}
                  </span>
                </Link>
              ) : (
                <div />
              )}

              {lesson.nextLesson ? (
                <Link
                  href={`/learn/${lesson.categorySlug}/${lesson.nextLesson.slug}`}
                  className="pressable group flex flex-col justify-between p-4 rounded-2xl border border-border bg-card hover:border-primary/30 hover:bg-secondary transition-all sm:text-right"
                >
                  <span className="flex items-center gap-1.5 text-xs font-semibold text-muted-foreground mb-1 sm:justify-end">
                    <span>Next Lesson</span>
                    <ArrowRight size={13} className="group-hover:translate-x-1 transition-transform" />
                  </span>
                  <span className="text-sm font-semibold text-foreground group-hover:text-primary transition-colors line-clamp-1">
                    {lesson.nextLesson.title}
                  </span>
                </Link>
              ) : (
                <div />
              )}
            </div>
          )}
        </div>
      </>
    );
  }
}
