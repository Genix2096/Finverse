"use client";

import { useEffect, useState, useMemo } from "react";
import Link from "next/link";
import {
  Layers,
  GraduationCap,
  BookOpen,
  CheckCircle2,
  Trophy,
  Search,
  X,
  Sparkles,
  ArrowRight,
} from "lucide-react";
import { useAuth } from "@/context/AuthContext";
import { getProgress } from "@/lib/learn-api";
import { CategoryCard } from "@/components/learn/CategoryCard";
import { LessonCard } from "@/components/learn/LessonCard";
import { Button } from "@/components/ui/Button";
import type { Category, LessonSummary, LessonProgress } from "@/types/learn";

interface CurriculumHubClientProps {
  initialCategories: Category[];
  initialRecent: LessonSummary[];
}

type ProgressFilter = "all" | "not_started" | "in_progress" | "completed";
type SortOption = "order" | "title" | "lessons_desc";

export default function CurriculumHubClient({
  initialCategories,
  initialRecent,
}: CurriculumHubClientProps) {
  const { isAuthenticated } = useAuth();
  const [categories] = useState<Category[]>(initialCategories);
  const [recentLessons] = useState<LessonSummary[]>(initialRecent);
  const [progress, setProgress] = useState<LessonProgress[]>([]);

  // Search, filter, and sort state
  const [search, setSearch] = useState("");
  const [progressFilter, setProgressFilter] = useState<ProgressFilter>("all");
  const [sortBy, setSortBy] = useState<SortOption>("order");

  // Load authenticated user's progress
  useEffect(() => {
    if (!isAuthenticated) return;
    getProgress()
      .then((data) => setProgress(data || []))
      .catch(() => setProgress([]));
  }, [isAuthenticated]);

  // Aggregate user statistics
  const stats = useMemo(() => {
    const totalLessons = categories.reduce((acc, cat) => acc + (cat.lessonCount || 0), 0);
    const completedSet = new Set(
      progress.filter((p) => p.completed).map((p) => p.lessonId)
    );
    const inProgressSet = new Set(
      progress.filter((p) => !p.completed && p.progressPercentage > 0).map((p) => p.lessonId)
    );

    const completedLessons = completedSet.size;
    const inProgressLessons = inProgressSet.size;
    const overallPercent = totalLessons > 0 ? Math.min(100, Math.round((completedLessons / totalLessons) * 100)) : 0;

    // Track progression mapping: categorySlug -> { completed, inProgress, percent }
    const trackMap: Record<string, { completed: number; inProgress: number; percent: number }> = {};

    categories.forEach((cat) => {
      const catLessons = progress.filter((p) => p.lesson?.categorySlug === cat.slug);
      const catCompleted = catLessons.filter((p) => p.completed).length;
      const catInProgress = catLessons.filter((p) => !p.completed && p.progressPercentage > 0).length;
      const count = cat.lessonCount || 0;
      const percent = count > 0 ? Math.min(100, Math.round((catCompleted / count) * 100)) : 0;

      trackMap[cat.slug] = {
        completed: catCompleted,
        inProgress: catInProgress,
        percent,
      };
    });

    return {
      totalTracks: categories.length,
      totalLessons,
      completedLessons,
      inProgressLessons,
      overallPercent,
      trackMap,
    };
  }, [categories, progress]);

  // Filter & sort categories
  const filteredCategories = useMemo(() => {
    let result = [...categories];

    // Search query
    if (search.trim()) {
      const q = search.toLowerCase();
      result = result.filter(
        (cat) =>
          cat.name.toLowerCase().includes(q) ||
          (cat.description && cat.description.toLowerCase().includes(q))
      );
    }

    // Progress filter
    if (progressFilter !== "all") {
      result = result.filter((cat) => {
        const trackData = stats.trackMap[cat.slug];
        const percent = trackData?.percent || 0;
        const inProg = trackData?.inProgress || 0;

        if (progressFilter === "completed") {
          return percent === 100;
        }
        if (progressFilter === "in_progress") {
          return percent > 0 && percent < 100 || inProg > 0;
        }
        if (progressFilter === "not_started") {
          return percent === 0 && inProg === 0;
        }
        return true;
      });
    }

    // Sort order
    switch (sortBy) {
      case "title":
        result.sort((a, b) => a.name.localeCompare(b.name));
        break;
      case "lessons_desc":
        result.sort((a, b) => (b.lessonCount || 0) - (a.lessonCount || 0));
        break;
      case "order":
      default:
        result.sort((a, b) => (a.displayOrder || 0) - (b.displayOrder || 0));
        break;
    }

    return result;
  }, [categories, search, progressFilter, sortBy, stats.trackMap]);

  // Counts for filter pills
  const filterCounts = useMemo(() => {
    let notStarted = 0;
    let inProgress = 0;
    let completed = 0;

    categories.forEach((cat) => {
      const t = stats.trackMap[cat.slug];
      const percent = t?.percent || 0;
      const inProg = t?.inProgress || 0;

      if (percent === 100) {
        completed++;
      } else if (percent > 0 || inProg > 0) {
        inProgress++;
      } else {
        notStarted++;
      }
    });

    return { notStarted, inProgress, completed };
  }, [categories, stats.trackMap]);

  const hasActiveFilters = search.trim() !== "" || progressFilter !== "all" || sortBy !== "order";

  return (
    <div className="space-y-6 sm:space-y-8 animate-in fade-in-50 duration-300">
      {/* ── 1. Compact Curriculum Hero ─────────────────────────────── */}
      <div className="relative rounded-2xl border border-border bg-card p-6 sm:p-8 shadow-xs overflow-hidden">
        <div className="relative max-w-3xl space-y-3">
          <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-primary/10 border border-primary/20 text-primary text-xs font-semibold">
            <GraduationCap size={15} />
            <span className="uppercase tracking-wider font-mono text-[10px]">
              Financial Curriculum
            </span>
          </div>

          <h1 className="text-2xl sm:text-3xl lg:text-4xl font-extrabold text-foreground tracking-tight leading-tight">
            Master the Mechanics of{" "}
            <span className="text-primary">Wealth Creation</span>
          </h1>

          <p className="text-xs sm:text-sm text-muted-foreground leading-relaxed max-w-2xl">
            Structured, self-paced financial education designed for real-world execution.
            From foundational cashflow management and debt elimination to equities, asset allocation, and retirement planning.
          </p>

          {/* Telemetry Strip */}
          <div className="flex flex-wrap items-center gap-4 sm:gap-6 pt-4 border-t border-border text-xs">
            <div className="flex items-center gap-2">
              <span className="font-mono text-base font-bold text-foreground">
                {categories.length}
              </span>
              <span className="text-muted-foreground font-medium">Core Tracks</span>
            </div>
            <div className="h-3 w-px bg-border hidden sm:block" />
            <div className="flex items-center gap-2">
              <span className="font-mono text-base font-bold text-foreground">
                {stats.totalLessons}+
              </span>
              <span className="text-muted-foreground font-medium">Curated Lessons</span>
            </div>
            <div className="h-3 w-px bg-border hidden sm:block" />
            <div className="flex items-center gap-2">
              <span className="font-mono text-base font-bold text-primary">
                100% Free
              </span>
              <span className="text-muted-foreground font-medium">Open Access</span>
            </div>
            <div className="h-3 w-px bg-border hidden sm:block" />
            <div className="flex items-center gap-2">
              <span className="font-mono text-base font-bold text-positive">
                Paced
              </span>
              <span className="text-muted-foreground font-medium">Self-Directed</span>
            </div>
          </div>
        </div>
      </div>

      {/* ── 2. Curriculum Overview (User Learning Progress) ────────── */}
      <section aria-label="Curriculum Overview">
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 sm:gap-5">
          {/* Total Tracks */}
          <div className="rounded-2xl border border-border bg-card p-5 shadow-xs hover:border-border-strong transition-all flex flex-col justify-between">
            <div className="flex items-center justify-between gap-3 mb-2">
              <span className="text-xs font-semibold uppercase tracking-wider text-muted-foreground">
                Curriculum Tracks
              </span>
              <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-foreground">
                <Layers size={16} />
              </div>
            </div>
            <div>
              <p className="font-mono text-2xl font-bold text-foreground tracking-tight">
                {stats.totalTracks}
              </p>
              <p className="text-xs text-muted-foreground mt-0.5">Comprehensive domains</p>
            </div>
          </div>

          {/* Total Lessons */}
          <div className="rounded-2xl border border-border bg-card p-5 shadow-xs hover:border-border-strong transition-all flex flex-col justify-between">
            <div className="flex items-center justify-between gap-3 mb-2">
              <span className="text-xs font-semibold uppercase tracking-wider text-muted-foreground">
                Total Lessons
              </span>
              <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-foreground">
                <BookOpen size={16} />
              </div>
            </div>
            <div>
              <p className="font-mono text-2xl font-bold text-foreground tracking-tight">
                {stats.totalLessons}
              </p>
              <p className="text-xs text-muted-foreground mt-0.5">Bite-sized modules</p>
            </div>
          </div>

          {/* Lessons Completed */}
          <div className="rounded-2xl border border-border bg-card p-5 shadow-xs hover:border-border-strong transition-all flex flex-col justify-between">
            <div className="flex items-center justify-between gap-3 mb-2">
              <span className="text-xs font-semibold uppercase tracking-wider text-muted-foreground">
                Lessons Completed
              </span>
              <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-positive">
                <CheckCircle2 size={16} />
              </div>
            </div>
            <div>
              <p className="font-mono text-2xl font-bold text-foreground tracking-tight">
                {stats.completedLessons}
              </p>
              <p className="text-xs text-muted-foreground mt-0.5">
                {stats.inProgressLessons} in progress
              </p>
            </div>
          </div>

          {/* Overall Curriculum Mastery */}
          <div className="rounded-2xl border border-border bg-card p-5 shadow-xs hover:border-border-strong transition-all flex flex-col justify-between">
            <div className="flex items-center justify-between gap-3 mb-2">
              <span className="text-xs font-semibold uppercase tracking-wider text-muted-foreground">
                Curriculum Mastery
              </span>
              <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-xl bg-secondary/80 border border-border/60 text-primary">
                <Trophy size={16} />
              </div>
            </div>
            <div className="space-y-2">
              <div className="flex items-baseline justify-between">
                <p className="font-mono text-2xl font-bold text-foreground tracking-tight">
                  {stats.overallPercent}%
                </p>
                <span className="font-mono text-[11px] text-muted-foreground">
                  {stats.completedLessons}/{stats.totalLessons}
                </span>
              </div>
              <div className="h-1.5 w-full rounded-full bg-secondary overflow-hidden">
                <div
                  className="h-full rounded-full bg-primary transition-all duration-500"
                  style={{ width: `${Math.max(stats.overallPercent, 3)}%` }}
                />
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* ── 3. Catalogue Toolbar & Category Tracks ───────────────────── */}
      <section aria-label="Curriculum Track Catalogue" className="space-y-4">
        {/* Section Heading & Filter Bar */}
        <div className="flex flex-col md:flex-row md:items-center justify-between gap-4 pb-1">
          <div>
            <h2 className="text-lg sm:text-xl font-bold text-foreground tracking-tight flex items-center gap-2">
              <Layers size={19} className="text-primary" />
              <span>Curriculum Tracks</span>
            </h2>
            <p className="text-xs text-muted-foreground mt-0.5">
              Explore finance domains organized for structured progression
            </p>
          </div>

          <div className="flex items-center gap-2 self-start md:self-auto">
            <span className="font-mono text-xs text-muted-foreground font-semibold px-3 py-1 rounded-lg bg-card border border-border shadow-xs">
              {filteredCategories.length} of {categories.length} tracks
            </span>
          </div>
        </div>

        {/* Toolbar: Search, Filter Pills & Sort */}
        <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-3 p-3 sm:p-4 rounded-2xl border border-border bg-card shadow-xs">
          {/* Left: Search input */}
          <div className="relative flex-1 min-w-[220px]">
            <Search size={16} className="absolute left-3.5 top-1/2 -translate-y-1/2 text-muted-foreground pointer-events-none" />
            <input
              id="curriculum-search"
              type="text"
              placeholder="Search curriculum tracks by topic..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              className="w-full h-10 pl-10 pr-9 rounded-xl border border-border bg-secondary/40 text-sm text-foreground placeholder:text-muted-foreground focus:outline-none focus:border-border-strong focus:ring-1 focus:ring-ring transition-all"
            />
            {search && (
              <button
                onClick={() => setSearch("")}
                className="absolute right-3 top-1/2 -translate-y-1/2 p-1 rounded-md text-muted-foreground hover:text-foreground cursor-pointer"
                aria-label="Clear search"
              >
                <X size={14} />
              </button>
            )}
          </div>

          {/* Middle: Progress Filter Pills */}
          <div className="flex flex-wrap items-center gap-1.5 sm:gap-2">
            <button
              onClick={() => setProgressFilter("all")}
              className={`px-3 py-1.5 rounded-xl text-xs font-semibold transition-all cursor-pointer border ${
                progressFilter === "all"
                  ? "bg-foreground text-background border-foreground shadow-xs"
                  : "bg-secondary/60 text-muted-foreground border-border hover:text-foreground hover:bg-secondary"
              }`}
            >
              All ({categories.length})
            </button>

            <button
              onClick={() => setProgressFilter("not_started")}
              className={`px-3 py-1.5 rounded-xl text-xs font-semibold transition-all cursor-pointer border ${
                progressFilter === "not_started"
                  ? "bg-foreground text-background border-foreground shadow-xs"
                  : "bg-secondary/60 text-muted-foreground border-border hover:text-foreground hover:bg-secondary"
              }`}
            >
              Not Started ({filterCounts.notStarted})
            </button>

            <button
              onClick={() => setProgressFilter("in_progress")}
              className={`px-3 py-1.5 rounded-xl text-xs font-semibold transition-all cursor-pointer border ${
                progressFilter === "in_progress"
                  ? "bg-primary text-primary-foreground border-primary shadow-xs"
                  : "bg-secondary/60 text-muted-foreground border-border hover:text-foreground hover:bg-secondary"
              }`}
            >
              In Progress ({filterCounts.inProgress})
            </button>

            <button
              onClick={() => setProgressFilter("completed")}
              className={`px-3 py-1.5 rounded-xl text-xs font-semibold transition-all cursor-pointer border ${
                progressFilter === "completed"
                  ? "bg-positive text-positive-foreground border-positive shadow-xs"
                  : "bg-secondary/60 text-muted-foreground border-border hover:text-foreground hover:bg-secondary"
              }`}
            >
              Completed ({filterCounts.completed})
            </button>
          </div>

          {/* Right: Sort Dropdown & Reset */}
          <div className="flex items-center gap-2">
            <select
              id="curriculum-sort"
              aria-label="Sort tracks"
              value={sortBy}
              onChange={(e) => setSortBy(e.target.value as SortOption)}
              className="h-10 px-3.5 rounded-xl border border-border bg-secondary/40 text-xs sm:text-sm text-foreground focus:outline-none focus:border-border-strong focus:ring-1 focus:ring-ring transition-all cursor-pointer"
            >
              <option value="order" className="bg-popover text-popover-foreground">
                Default Order
              </option>
              <option value="title" className="bg-popover text-popover-foreground">
                Alphabetical (A–Z)
              </option>
              <option value="lessons_desc" className="bg-popover text-popover-foreground">
                Most Lessons
              </option>
            </select>

            {hasActiveFilters && (
              <Button
                variant="ghost"
                size="sm"
                onClick={() => {
                  setSearch("");
                  setProgressFilter("all");
                  setSortBy("order");
                }}
                className="text-xs text-muted-foreground hover:text-foreground"
              >
                Reset
              </Button>
            )}
          </div>
        </div>

        {/* ── Track Grid ────────────────────────────────────────────── */}
        {filteredCategories.length === 0 ? (
          <div className="rounded-2xl border border-dashed border-border bg-card p-12 text-center space-y-3">
            <div className="flex h-12 w-12 items-center justify-center rounded-2xl bg-secondary text-muted-foreground mx-auto">
              <Layers size={22} />
            </div>
            <p className="text-base font-bold text-foreground">No curriculum tracks match your criteria</p>
            <p className="text-xs text-muted-foreground max-w-sm mx-auto leading-relaxed">
              Try adjusting your search query or reset the progress filter to explore all available financial tracks.
            </p>
            <Button
              variant="outline"
              size="sm"
              onClick={() => {
                setSearch("");
                setProgressFilter("all");
                setSortBy("order");
              }}
              className="mt-2"
            >
              Clear Filters
            </Button>
          </div>
        ) : (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-4 sm:gap-5">
            {filteredCategories.map((cat) => (
              <CategoryCard
                key={cat.id}
                category={cat}
                progressPercent={stats.trackMap[cat.slug]?.percent || 0}
                completedLessons={stats.trackMap[cat.slug]?.completed || 0}
              />
            ))}
          </div>
        )}
      </section>

      {/* ── 4. Recently Added Lessons ───────────────────────────────── */}
      {recentLessons.length > 0 && (
        <section aria-label="Recently Added Lessons" className="space-y-4 pt-6 border-t border-border">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
            <div>
              <h2 className="text-lg sm:text-xl font-bold text-foreground tracking-tight flex items-center gap-2">
                <Sparkles size={18} className="text-primary" />
                <span>Recently Added Lessons</span>
              </h2>
              <p className="text-xs text-muted-foreground mt-0.5">
                Latest updates across the FinVerse financial knowledge base
              </p>
            </div>
          </div>

          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4 sm:gap-5">
            {recentLessons.map((lesson) => (
              <LessonCard key={lesson.id} lesson={lesson} />
            ))}
          </div>
        </section>
      )}
    </div>
  );
}
