"use client";

import { useState } from "react";
import { motion } from "framer-motion";
import Link from "next/link";
import { Trophy, Search, ArrowRight, HelpCircle } from "lucide-react";
import type { LessonSummaryWithQuiz } from "@/types/quiz";

const DIFFICULTY_BADGE: Record<string, { bg: string; text: string; border: string }> = {
  BEGINNER: {
    bg: "bg-positive/10",
    text: "text-positive",
    border: "border-positive/20",
  },
  INTERMEDIATE: {
    bg: "bg-amber-500/10",
    text: "text-amber-600 dark:text-amber-400",
    border: "border-amber-500/20",
  },
  ADVANCED: {
    bg: "bg-red-500/10",
    text: "text-red-600 dark:text-red-400",
    border: "border-red-500/20",
  },
};

interface QuizListClientProps {
  quizzes: LessonSummaryWithQuiz[];
}

export default function QuizListClient({ quizzes }: QuizListClientProps) {
  const [search, setSearch] = useState("");
  const [filter, setFilter] = useState<string>("ALL");

  const FILTERS = ["ALL", "BEGINNER", "INTERMEDIATE", "ADVANCED"];

  const filtered = quizzes.filter((q) => {
    const matchesSearch =
      q.lessonTitle.toLowerCase().includes(search.toLowerCase()) ||
      q.categoryName.toLowerCase().includes(search.toLowerCase());
    const matchesDiff = filter === "ALL" || q.difficulty === filter;
    return matchesSearch && matchesDiff;
  });

  return (
    <div className="space-y-6 sm:space-y-8">
      {/* ── Header Banner ─────────────────────────────────────── */}
      <div className="rounded-2xl border border-border bg-card p-6 sm:p-8 shadow-sm">
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-6">
          <div className="space-y-2 max-w-2xl">
            <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-secondary border border-border text-positive text-xs font-semibold">
              <Trophy size={13} />
              <span className="uppercase tracking-wider font-mono text-[10px]">Assessment Arena</span>
            </div>
            <h1 className="text-2xl sm:text-3xl lg:text-4xl font-extrabold text-foreground tracking-tight">
              Test Your Financial Mastery
            </h1>
            <p className="text-xs sm:text-sm text-muted-foreground leading-relaxed pt-1">
              Validate your knowledge, unlock achievement badges, and earn XP through interactive assessments.
            </p>
          </div>

          <div className="shrink-0 flex items-center gap-3">
            <span className="font-mono text-xs font-semibold text-foreground px-3.5 py-2 rounded-xl bg-secondary border border-border">
              {quizzes.length} Quizzes Available
            </span>
          </div>
        </div>
      </div>

      {/* ── Search & Filter Controls ───────────────────────────── */}
      <div className="flex flex-col sm:flex-row gap-3">
        <div className="relative flex-1">
          <Search size={15} className="absolute left-3.5 top-1/2 -translate-y-1/2 text-muted-foreground" />
          <input
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            placeholder="Search quizzes by title or category…"
            className="w-full pl-10 pr-4 py-2.5 rounded-xl bg-card border border-border text-sm text-foreground placeholder:text-muted-foreground focus:outline-none focus:border-primary/50 transition-colors shadow-sm"
          />
        </div>

        <div className="flex gap-2 flex-wrap">
          {FILTERS.map((f) => (
            <button
              key={f}
              onClick={() => setFilter(f)}
              className={`px-3.5 py-2 rounded-xl text-xs font-semibold border transition-all cursor-pointer ${
                filter === f
                  ? "bg-primary border-primary text-primary-foreground shadow-sm"
                  : "bg-card border-border text-muted-foreground hover:text-foreground hover:border-border-strong"
              }`}
            >
              {f === "ALL" ? "All Levels" : f.charAt(0) + f.slice(1).toLowerCase()}
            </button>
          ))}
        </div>
      </div>

      {/* ── Quiz Cards Grid ───────────────────────────────────── */}
      {filtered.length === 0 ? (
        <div className="rounded-2xl border border-dashed border-border bg-card p-12 text-center">
          <HelpCircle size={24} className="mx-auto text-text-muted mb-2" />
          <p className="text-sm font-semibold text-foreground">No quizzes found</p>
          <p className="text-xs text-muted-foreground mt-1">
            Try adjusting your search query or level filter.
          </p>
        </div>
      ) : (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {filtered.map((quiz, i) => {
            const badge = DIFFICULTY_BADGE[quiz.difficulty] || DIFFICULTY_BADGE.BEGINNER;
            return (
              <motion.div
                key={quiz.lessonSlug}
                initial={{ opacity: 0, y: 10 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: i * 0.02, duration: 0.25 }}
                className="group flex flex-col justify-between p-5 rounded-2xl border border-border bg-card hover:border-border-strong hover:bg-secondary/40 transition-all duration-200 shadow-sm"
              >
                <div>
                  <div className="flex items-center justify-between gap-2 mb-2.5">
                    <span className="text-[11px] font-semibold text-muted-foreground uppercase tracking-wider truncate">
                      {quiz.categoryName}
                    </span>
                    <span
                      className={`font-mono text-[9px] font-bold uppercase tracking-wider px-2 py-0.5 rounded-md border ${badge.bg} ${badge.text} ${badge.border}`}
                    >
                      {quiz.difficulty}
                    </span>
                  </div>

                  <h3 className="text-base font-bold text-foreground group-hover:text-primary transition-colors leading-snug line-clamp-2 mb-3">
                    {quiz.lessonTitle}
                  </h3>
                </div>

                <div className="pt-3.5 border-t border-border flex items-center justify-between mt-auto">
                  <span className="font-mono text-xs text-muted-foreground">
                    {quiz.questionCount} Questions
                  </span>

                  <Link
                    href={`/quizzes/${quiz.lessonSlug}`}
                    className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-xs font-semibold text-primary-foreground bg-primary hover:bg-primary/90 transition-all shadow-sm"
                  >
                    <span>Start</span>
                    <ArrowRight size={12} />
                  </Link>
                </div>
              </motion.div>
            );
          })}
        </div>
      )}
    </div>
  );
}
