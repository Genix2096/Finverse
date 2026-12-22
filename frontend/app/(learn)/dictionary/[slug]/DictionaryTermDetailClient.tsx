"use client";

import { useState, useEffect } from "react";
import { motion } from "framer-motion";
import Link from "next/link";
import {
  ChevronRight, BookOpen, Volume2, ArrowLeft,
  Lightbulb, AlertCircle, BookMarked
} from "lucide-react";
import { getTermDetail } from "@/lib/dictionary-api";
import type { DictionaryTermDetail } from "@/types/dictionary";
import { DictionaryDetailSkeleton } from "@/components/dictionary/DictionarySkeletons";
import { RelatedTermCard } from "@/components/dictionary/RelatedTermCard";
import { DictionaryBookmarkButton } from "@/components/dictionary/DictionaryBookmarkButton";
import { sentenceCase } from "@/lib/utils";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";

interface Props {
  slug: string;
}

const DIFFICULTY_STYLES: Record<string, string> = {
  BEGINNER:     "text-positive bg-positive/10 border-positive/20",
  INTERMEDIATE: "text-warning bg-warning/10 border-warning/20",
  ADVANCED:     "text-destructive bg-destructive/10 border-destructive/20",
};

const CATEGORY_ICONS: Record<string, string> = {
  "Personal Finance": "💰", "Banking": "🏦", "Saving": "🐷",
  "Investing": "📈", "Stocks": "📊", "Mutual Funds": "🧩",
  "ETFs": "⚡", "Bonds": "📜", "Loans": "🏠",
  "Insurance": "🛡️", "Taxation": "🧾", "Retirement": "🌅",
  "Credit": "💳", "Economics": "🌐",
};

export function DictionaryTermDetailClient({ slug }: Props) {
  const [term, setTerm] = useState<DictionaryTermDetail | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [bookmarked, setBookmarked] = useState(false);

  useEffect(() => {
    setLoading(true);
    setError(null);
    getTermDetail(slug)
      .then((t) => {
        setTerm(t);
        setBookmarked(t.bookmarked);
      })
      .catch(() => setError("Term not found"))
      .finally(() => setLoading(false));
  }, [slug]);

  return (
    <SkeletonSwap loading={loading} skeleton={<DictionaryDetailSkeleton />}>
      {renderPage}
    </SkeletonSwap>
  );

  function renderPage() {
  if (error || !term) {
      return (
        <div className="flex min-h-[50vh] items-center justify-center">
          <div className="text-center rounded-2xl border border-border bg-card p-8 max-w-md">
            <p className="text-4xl mb-3">📚</p>
            <h1 className="text-xl font-semibold text-foreground mb-2">Term Not Found</h1>
            <p className="text-muted-foreground text-xs sm:text-sm mb-5">
              The term &ldquo;<span className="text-foreground">{slug}</span>&rdquo; doesn&apos;t exist in our dictionary.
            </p>
            <Link
              href="/dictionary"
              className="pressable inline-flex items-center gap-2 px-4 py-2 rounded-xl bg-primary text-primary-foreground font-semibold text-xs hover:bg-primary/90 transition-colors"
            >
              <ArrowLeft className="w-4 h-4" />
              <span>Back to Dictionary</span>
            </Link>
          </div>
        </div>
      );
    }

    const icon = CATEGORY_ICONS[term.category] ?? "📚";

    return (
      <div className="space-y-6 sm:space-y-8">
        {/* ── Breadcrumb ──────────────────────────────────────── */}
        <nav aria-label="breadcrumb" className="flex items-center gap-2 text-xs text-muted-foreground">
          <Link href="/dictionary" className="hover:text-foreground transition-colors">Dictionary</Link>
          <ChevronRight className="w-3 h-3 text-muted-foreground" />
          <span className="text-muted-foreground">{term.category}</span>
          <ChevronRight className="w-3 h-3 text-muted-foreground" />
          <span className="text-foreground font-medium">{term.term}</span>
        </nav>

        <div className="grid grid-cols-1 lg:grid-cols-[minmax(0,1fr)_280px] gap-8">
          {/* ── Main Content ──────────────────────────────────── */}
          <div className="space-y-6">
            {/* Term Header Card */}
            <motion.div
              initial={{ opacity: 0, y: -10 }}
              animate={{ opacity: 1, y: 0 }}
              className="rounded-2xl border border-border bg-card p-6 sm:p-8"
            >
              <div className="flex items-start gap-4 mb-4">
                <div className="w-12 h-12 rounded-xl bg-secondary border border-border flex items-center justify-center text-2xl shrink-0">
                  {icon}
                </div>
                <div className="flex-1 min-w-0">
                  <h1 className="text-2xl sm:text-3xl font-semibold text-foreground leading-tight">
                    {term.term}
                    {term.abbreviation && (
                      <span className="text-muted-foreground font-normal text-lg ml-2">({term.abbreviation})</span>
                    )}
                  </h1>
                  {term.pronunciation && (
                    <p className="text-muted-foreground text-xs mt-1 flex items-center gap-1.5">
                      <Volume2 className="w-3.5 h-3.5" />
                      /{term.pronunciation}/
                    </p>
                  )}
                </div>
              </div>

              {/* Meta badges */}
              <div className="flex flex-wrap items-center gap-2 pt-3 border-t border-border">
                <span className={`text-xs font-semibold px-2.5 py-0.5 rounded-md border ${DIFFICULTY_STYLES[term.difficulty]}`}>
                  {sentenceCase(term.difficulty)}
                </span>
                <span className="text-xs font-semibold px-2.5 py-0.5 rounded-md bg-secondary border border-border text-muted-foreground">
                  {icon} {term.category}
                </span>
                {term.featured && (
                  <span className="text-xs font-semibold px-2.5 py-0.5 rounded-md bg-primary/10 border border-primary/20 text-primary">
                    ★ Featured
                  </span>
                )}
              </div>
            </motion.div>

            {/* Short Definition */}
            <motion.div
              initial={{ opacity: 0, y: 8 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.05 }}
              className="p-5 sm:p-6 rounded-2xl bg-card border border-border"
            >
              <p className="text-foreground text-base font-medium leading-relaxed">{term.shortDefinition}</p>
            </motion.div>

            {/* Full Definition */}
            <motion.div
              initial={{ opacity: 0, y: 8 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: 0.1 }}
              className="p-5 sm:p-6 rounded-2xl bg-card border border-border space-y-2"
            >
              <h2 className="text-foreground font-semibold text-base flex items-center gap-2">
                <BookOpen className="w-4 h-4 text-positive" />
                <span>Explanation</span>
              </h2>
              <p className="text-muted-foreground leading-relaxed text-sm whitespace-pre-line">
                {term.fullDefinition}
              </p>
            </motion.div>

            {/* Example */}
            {term.example && (
              <motion.div
                initial={{ opacity: 0, y: 8 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: 0.15 }}
                className="p-5 sm:p-6 rounded-2xl border border-border bg-card"
              >
                <h3 className="flex items-center gap-2 text-warning font-semibold text-sm mb-2">
                  <Lightbulb className="w-4 h-4" />
                  <span>Example</span>
                </h3>
                <p className="text-muted-foreground text-sm leading-relaxed">{term.example}</p>
              </motion.div>
            )}

            {/* Why It Matters */}
            {term.whyItMatters && (
              <motion.div
                initial={{ opacity: 0, y: 8 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: 0.2 }}
                className="p-5 sm:p-6 rounded-2xl border border-border bg-card"
              >
                <h3 className="flex items-center gap-2 text-positive font-semibold text-sm mb-2">
                  <AlertCircle className="w-4 h-4" />
                  <span>Why It Matters</span>
                </h3>
                <p className="text-muted-foreground text-sm leading-relaxed">{term.whyItMatters}</p>
              </motion.div>
            )}

            {/* Related Lesson */}
            {term.relatedLesson && (
              <motion.div
                initial={{ opacity: 0, y: 8 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: 0.25 }}
                className="p-5 sm:p-6 rounded-2xl border border-border bg-card"
              >
                <h3 className="flex items-center gap-2 text-positive font-semibold text-sm mb-3">
                  <BookMarked className="w-4 h-4" />
                  <span>Learn More in FinVerse</span>
                </h3>
                <Link
                  href={`/learn/${term.relatedLesson.categorySlug}/${term.relatedLesson.slug}`}
                  id={`related-lesson-${term.relatedLesson.slug}`}
                  className="pressable flex items-center justify-between gap-3 p-3.5 rounded-xl bg-secondary border border-border hover:border-border-strong hover:bg-secondary/70 transition-all group"
                >
                  <div>
                    <p className="text-foreground font-semibold text-sm group-hover:text-primary transition-colors">
                      {term.relatedLesson.title}
                    </p>
                    <p className="text-xs text-muted-foreground mt-0.5">{term.relatedLesson.categoryName}</p>
                  </div>
                  <ChevronRight className="w-4 h-4 text-muted-foreground group-hover:text-positive transition-colors shrink-0" />
                </Link>
              </motion.div>
            )}

            {/* Mobile: Related Terms */}
            {term.relatedTerms.length > 0 && (
              <motion.div
                initial={{ opacity: 0, y: 8 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: 0.3 }}
                className="lg:hidden space-y-3"
              >
                <h3 className="text-foreground font-semibold text-base">Related Terms</h3>
                <div className="space-y-2">
                  {term.relatedTerms.map((rt) => (
                    <RelatedTermCard key={rt.id} term={rt} />
                  ))}
                </div>
              </motion.div>
            )}
          </div>

          {/* ── Sidebar ───────────────────────────────────────── */}
          <aside className="space-y-5 lg:sticky lg:top-20 lg:self-start">
            {/* Bookmark */}
            <motion.div
              initial={{ opacity: 0, x: 12 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ delay: 0.1 }}
            >
              <DictionaryBookmarkButton
                termId={term.id}
                termSlug={term.slug}
                isBookmarked={bookmarked}
                onToggle={setBookmarked}
              />
            </motion.div>

            {/* Term Info Card */}
            <motion.div
              initial={{ opacity: 0, x: 12 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ delay: 0.15 }}
              className="p-5 rounded-2xl border border-border bg-card space-y-3"
            >
              <h3 className="text-xs font-semibold text-muted-foreground">Term Info</h3>
              {[
                { label: "Category",   value: `${icon} ${term.category}` },
                { label: "Difficulty", value: sentenceCase(term.difficulty) },
                { label: "Abbreviation", value: term.abbreviation || "—" },
                { label: "Pronunciation", value: term.pronunciation ? `/${term.pronunciation}/` : "—" },
              ].map((row) => (
                <div key={row.label} className="flex justify-between items-start gap-2 text-xs">
                  <span className="text-muted-foreground">{row.label}</span>
                  <span className="text-foreground text-right max-w-[150px]">{row.value}</span>
                </div>
              ))}
            </motion.div>

            {/* Related Terms */}
            {term.relatedTerms.length > 0 && (
              <motion.div
                initial={{ opacity: 0, x: 12 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ delay: 0.2 }}
                className="space-y-3 hidden lg:block"
              >
                <h3 className="text-foreground font-semibold text-sm">Related Terms</h3>
                <div className="space-y-2">
                  {term.relatedTerms.map((rt) => (
                    <RelatedTermCard key={rt.id} term={rt} />
                  ))}
                </div>
              </motion.div>
            )}

            {/* CTA */}
            <motion.div
              initial={{ opacity: 0, x: 12 }}
              animate={{ opacity: 1, x: 0 }}
              transition={{ delay: 0.25 }}
              className="p-4 rounded-2xl border border-dashed border-border text-center bg-card"
            >
              <p className="text-xs text-muted-foreground mb-3">Continue learning</p>
              <Link
                href="/dictionary"
                id="dict-back-link"
                className="pressable block px-4 py-2 rounded-xl bg-secondary border border-border text-foreground text-xs font-semibold hover:bg-accent transition-colors"
              >
                ← Browse All Terms
              </Link>
            </motion.div>
          </aside>
        </div>
      </div>
    );
  }
}
