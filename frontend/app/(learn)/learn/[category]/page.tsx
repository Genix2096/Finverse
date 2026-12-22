"use client";

import { useEffect, useState, useCallback, useMemo } from "react";
import { useParams } from "next/navigation";
import Link from "next/link";
import { ArrowLeft, ChevronRight, Layers, BookOpen, CheckCircle2 } from "lucide-react";
import { getCategory, getLessonsByCategory, getProgress } from "@/lib/learn-api";
import { useAuth } from "@/context/AuthContext";
import { CategoryIcon } from "@/components/ui/CategoryIcon";
import { LessonCard } from "@/components/learn/LessonCard";
import { LessonFilters } from "@/components/learn/LessonFilters";
import { Button, ButtonLink } from "@/components/ui/Button";
import type { Category, LessonSummary, LessonProgress } from "@/types/learn";
import { LessonListSkeleton } from "@/components/ui/PageSkeletons";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";

export default function CategoryPage() {
  const params = useParams<{ category: string }>();
  const slug = params.category;
  const { isAuthenticated } = useAuth();

  const [category, setCategory] = useState<Category | null>(null);
  const [lessons, setLessons] = useState<LessonSummary[]>([]);
  const [progress, setProgress] = useState<LessonProgress[]>([]);
  const [loading, setLoading] = useState(true);
  const [notFoundFlag, setNotFoundFlag] = useState(false);

  // Filter state
  const [search, setSearch] = useState("");
  const [difficulty, setDifficulty] = useState("");
  const [sort, setSort] = useState("order");

  useEffect(() => {
    if (!slug) return;
    async function load() {
      setLoading(true);
      try {
        const [cat, lessns] = await Promise.all([
          getCategory(slug),
          getLessonsByCategory(slug),
        ]);
        setCategory(cat);
        setLessons(lessns || []);
      } catch {
        setNotFoundFlag(true);
      } finally {
        setLoading(false);
      }
    }
    load();
  }, [slug]);

  // Load user progress when authenticated
  useEffect(() => {
    if (!isAuthenticated) return;
    getProgress()
      .then((data) => setProgress(data || []))
      .catch(() => setProgress([]));
  }, [isAuthenticated]);

  // Map completed lessons
  const completedLessonIds = useMemo(() => {
    return new Set(
      progress.filter((p) => p.completed).map((p) => p.lessonId)
    );
  }, [progress]);

  // Track completion percentage
  const trackStats = useMemo(() => {
    const total = lessons.length;
    if (total === 0) return { completed: 0, percent: 0 };
    const completedCount = lessons.filter((l) => completedLessonIds.has(l.id)).length;
    const percent = Math.min(100, Math.round((completedCount / total) * 100));
    return { completed: completedCount, percent };
  }, [lessons, completedLessonIds]);

  // Filtered and sorted lessons
  const filtered = useMemo(() => {
    let result = [...lessons];

    if (search.trim()) {
      const q = search.toLowerCase();
      result = result.filter(
        (l) =>
          l.title.toLowerCase().includes(q) ||
          (l.description && l.description.toLowerCase().includes(q))
      );
    }

    if (difficulty) {
      result = result.filter((l) => l.difficulty === difficulty);
    }

    switch (sort) {
      case "title":
        result.sort((a, b) => a.title.localeCompare(b.title));
        break;
      case "time_asc":
        result.sort((a, b) => (a.estimatedReadingTime || 0) - (b.estimatedReadingTime || 0));
        break;
      case "time_desc":
        result.sort((a, b) => (b.estimatedReadingTime || 0) - (a.estimatedReadingTime || 0));
        break;
      case "order":
      default:
        break;
    }

    return result;
  }, [lessons, search, difficulty, sort]);

  const handleSearch = useCallback((q: string) => setSearch(q), []);
  const handleDifficulty = useCallback((d: string) => setDifficulty(d), []);
  const handleSort = useCallback((s: string) => setSort(s), []);

  return (
    <SkeletonSwap loading={loading} skeleton={<LessonListSkeleton />}>
      {renderPage}
    </SkeletonSwap>
  );

  function renderPage() {
  if (notFoundFlag) {
      return (
        <div className="flex min-h-[60vh] flex-col items-center justify-center text-center p-8">
          <div className="h-12 w-12 rounded-2xl bg-secondary border border-border flex items-center justify-center text-muted-foreground mb-4">
            <Layers size={24} />
          </div>
          <h2 className="text-xl font-semibold text-foreground mb-2">Track Not Found</h2>
          <p className="text-sm text-muted-foreground max-w-sm mb-6 leading-relaxed">
            The curriculum track you are looking for does not exist or has been relocated.
          </p>
          <ButtonLink href="/learn" size="sm" leftIcon={<ArrowLeft size={14} />}>
              Return to Curriculum
            </ButtonLink>
        </div>
      );
    }

    return (
      <div className="space-y-6 sm:space-y-8 animate-in fade-in-50 duration-300">
        {/* ── 1. Track Header Banner ─────────────────────────────────── */}
        <div className="rounded-2xl border border-border bg-card p-6 sm:p-8">
          {/* Breadcrumb Hierarchy */}
          <nav className="flex items-center gap-2 text-xs text-muted-foreground mb-4">
            <Link
              href="/learn"
              className="hover:text-foreground transition-colors font-medium flex items-center gap-1.5"
            >
              <span>Curriculum</span>
            </Link>
            <ChevronRight size={13} className="text-muted-foreground/60" />
            <span className="text-foreground font-semibold truncate">
              {category?.name}
            </span>
          </nav>

          <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-6">
            <div className="space-y-2.5 max-w-2xl">
              <div className="flex items-center gap-3.5">
                <div className="flex h-12 w-12 shrink-0 items-center justify-center rounded-xl border border-border/80 bg-secondary/80 text-primary">
                  <CategoryIcon name={category?.icon} size={24} className="shrink-0" />
                </div>
                <div>
                  <h1 className="text-2xl sm:text-3xl font-semibold text-foreground">
                    {category?.name}
                  </h1>
                  <span className="text-xs text-muted-foreground font-semibold">
                    Curriculum Track
                  </span>
                </div>
              </div>

              <p className="text-xs sm:text-sm text-muted-foreground leading-relaxed pt-1">
                {category?.description}
              </p>
            </div>

            {/* Right: Telemetry & Progress Strip */}
            <div className="shrink-0 flex flex-col sm:flex-row lg:flex-col items-start lg:items-end gap-3">
              <div className="flex items-center gap-2">
                <span className="text-xs font-semibold px-3 py-1.5 rounded-xl border border-border bg-secondary text-foreground">
                  {lessons.length} {lessons.length === 1 ? "lesson" : "lessons"} available
                </span>
                {trackStats.percent === 100 && (
                  <span className="flex items-center gap-1 text-xs font-semibold px-3 py-1.5 rounded-xl border border-positive/25 bg-positive/10 text-positive">
                    <CheckCircle2 size={13} />
                    Mastered
                  </span>
                )}
              </div>

              {lessons.length > 0 && (
                <div className="w-full sm:w-48 lg:w-56 space-y-1.5 pt-1">
                  <div className="flex items-center justify-between text-xs text-muted-foreground">
                    <span>Track Completion</span>
                    <span className="font-mono font-medium text-foreground">
                      {trackStats.completed}/{lessons.length} ({trackStats.percent}%)
                    </span>
                  </div>
                  <div className="h-1.5 w-full rounded-full bg-secondary overflow-hidden">
                    <div
                      className="h-full rounded-full bg-primary transition-all duration-500"
                      style={{ width: `${Math.max(trackStats.percent, 3)}%` }}
                    />
                  </div>
                </div>
              )}
            </div>
          </div>
        </div>

        {/* ── 2. Lesson Filters Toolbar ───────────────────────────────── */}
        <LessonFilters
          onSearch={handleSearch}
          onDifficulty={handleDifficulty}
          onSort={handleSort}
          initialSearch={search}
          totalResults={filtered.length}
        />

        {/* ── 3. Lessons Grid ────────────────────────────────────────── */}
        {filtered.length === 0 ? (
          <div className="rounded-2xl border border-dashed border-border bg-card p-12 text-center space-y-3">
            <BookOpen size={24} className="mx-auto text-muted-foreground mb-1" />
            <p className="text-base font-semibold text-foreground">No lessons match your filters</p>
            <p className="text-xs text-muted-foreground max-w-sm mx-auto leading-relaxed">
              Try adjusting your search query or reset the difficulty selector to see all lessons in this track.
            </p>
            <Button
              variant="outline"
              size="sm"
              onClick={() => {
                setSearch("");
                setDifficulty("");
                setSort("order");
              }}
            >
              Reset Filters
            </Button>
          </div>
        ) : (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4 sm:gap-5">
            {filtered.map((lesson) => (
              <LessonCard
                key={lesson.id}
                lesson={lesson}
                isCompleted={completedLessonIds.has(lesson.id)}
              />
            ))}
          </div>
        )}
      </div>
    );
  }
}
