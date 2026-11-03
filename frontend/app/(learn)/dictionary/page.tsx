"use client";

import { useState, useEffect, useCallback } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { BookOpen, ChevronLeft, ChevronRight, Filter, X } from "lucide-react";
import {
  browseDictionary,
  getFeaturedTerms,
  getDictionaryCategories,
  getUsedLetters,
  getTermsByLetter,
  getRecentTerms,
  searchDictionary,
} from "@/lib/dictionary-api";
import type {
  DictionaryTermSummary,
  DictionaryCategoryDto,
  DictionaryPage,
} from "@/types/dictionary";
import { DictionarySearchBar } from "@/components/dictionary/DictionarySearchBar";
import { DictionaryTermCard } from "@/components/dictionary/DictionaryTermCard";
import { DictionaryCategoryCard } from "@/components/dictionary/DictionaryCategoryCard";
import { FeaturedTermCard } from "@/components/dictionary/FeaturedTermCard";
import { AlphabetNav } from "@/components/dictionary/AlphabetNav";
import { DictionaryTermSkeleton, DictionaryCategorySkeleton } from "@/components/dictionary/DictionarySkeletons";

type Difficulty = "BEGINNER" | "INTERMEDIATE" | "ADVANCED";

const DIFFICULTIES: Difficulty[] = ["BEGINNER", "INTERMEDIATE", "ADVANCED"];

const DIFFICULTY_STYLES: Record<Difficulty, string> = {
  BEGINNER:     "text-positive bg-positive/10 border-positive/25",
  INTERMEDIATE: "text-amber-600 dark:text-amber-400 bg-amber-500/10 border-amber-500/25",
  ADVANCED:     "text-red-600 dark:text-red-400 bg-red-500/10 border-red-500/25",
};

export default function DictionaryPage() {
  const [featured, setFeatured] = useState<DictionaryTermSummary[]>([]);
  const [categories, setCategories] = useState<DictionaryCategoryDto[]>([]);
  const [usedLetters, setUsedLetters] = useState<string[]>([]);
  const [recentTerms, setRecentTerms] = useState<DictionaryTermSummary[]>([]);

  const [terms, setTerms]         = useState<DictionaryPage<DictionaryTermSummary> | null>(null);
  const [loading, setLoading]     = useState(true);
  const [catLoading, setCatLoading] = useState(true);

  const [activeCategory, setActiveCategory] = useState<string | null>(null);
  const [activeDifficulty, setActiveDifficulty] = useState<Difficulty | null>(null);
  const [activeLetter, setActiveLetter] = useState<string | null>(null);
  const [currentPage, setCurrentPage] = useState(0);
  const [searchQuery, setSearchQuery] = useState("");
  const [searchResults, setSearchResults] = useState<DictionaryTermSummary[] | null>(null);
  const [searchLoading, setSearchLoading] = useState(false);

  // ── Load static data once ─────────────────────────────────────
  useEffect(() => {
    setCatLoading(true);
    Promise.all([
      getFeaturedTerms(),
      getDictionaryCategories(),
      getUsedLetters(),
      getRecentTerms(6),
    ]).then(([feat, cats, letters, recent]) => {
      setFeatured(feat);
      setCategories(cats);
      setUsedLetters(letters);
      setRecentTerms(recent);
    }).catch(() => {}).finally(() => setCatLoading(false));
  }, []);

  // ── Load terms when filters change ───────────────────────────
  const loadTerms = useCallback(async () => {
    setLoading(true);
    try {
      if (activeLetter) {
        const letterTerms = await getTermsByLetter(activeLetter);
        setTerms({
          content: letterTerms,
          totalElements: letterTerms.length,
          totalPages: 1,
          size: letterTerms.length,
          number: 0,
          first: true,
          last: true,
        });
      } else {
        const page = await browseDictionary({
          category: activeCategory ?? undefined,
          difficulty: activeDifficulty ?? undefined,
          page: currentPage,
          size: 16,
          sort: "order",
        });
        setTerms(page);
      }
    } catch {
      setTerms(null);
    } finally {
      setLoading(false);
    }
  }, [activeCategory, activeDifficulty, activeLetter, currentPage]);

  useEffect(() => {
    if (searchQuery.trim()) return; // Don't browse when searching
    loadTerms();
  }, [loadTerms, searchQuery]);

  // ── Handle search ────────────────────────────────────────────
  const handleSearch = useCallback(async (q: string) => {
    setSearchQuery(q);
    if (!q.trim()) {
      setSearchResults(null);
      return;
    }
    setSearchLoading(true);
    try {
      const res = await searchDictionary(q);
      setSearchResults(res.results);
    } catch {
      setSearchResults([]);
    } finally {
      setSearchLoading(false);
    }
  }, []);

  const clearFilters = () => {
    setActiveCategory(null);
    setActiveDifficulty(null);
    setActiveLetter(null);
    setCurrentPage(0);
    setSearchQuery("");
    setSearchResults(null);
  };

  const hasFilters = !!(activeCategory || activeDifficulty || activeLetter || searchQuery);
  const displayTerms = searchResults ?? terms?.content ?? [];
  const isSearchMode = !!searchQuery.trim();

  return (
    <div className="space-y-8">
      {/* ── Hero ───────────────────────────────────────────────── */}
        <motion.div
          initial={{ opacity: 0, y: -20 }}
          animate={{ opacity: 1, y: 0 }}
          className="text-center mb-10"
        >
          <div className="flex items-center justify-center gap-3 mb-4">
            <div className="flex items-center justify-center w-12 h-12 rounded-2xl bg-[#FF6B35]/15 border border-[#FF6B35]/20">
              <BookOpen className="w-6 h-6 text-[#FF6B35]" />
            </div>
          </div>
          <h1 className="text-4xl sm:text-5xl font-black text-foreground mb-3">
            Finance <span className="text-primary">Dictionary</span>
          </h1>
          <p className="text-muted-foreground text-base max-w-xl mx-auto mb-8">
            Clear, beginner-friendly definitions for 100+ financial terms — from SIP to CIBIL, EMI to ELSS.
          </p>

          {/* Search bar */}
          <div className="flex justify-center">
            <DictionarySearchBar onSearch={handleSearch} fullPage />
          </div>
        </motion.div>

        {/* ── Featured Terms ─────────────────────────────────────── */}
        {!isSearchMode && featured.length > 0 && (
          <section className="mb-12">
            <div className="flex items-center gap-2 mb-5">
              <span className="flex h-6 w-6 items-center justify-center rounded-lg bg-primary/10 border border-primary/20 text-primary">
                <BookOpen size={13} />
              </span>
              <h2 className="text-foreground font-bold text-lg">Featured Key Terms</h2>
              <span className="text-xs text-muted-foreground ml-1">Essential concepts to know</span>
            </div>
            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
              {featured.slice(0, 8).map((term, i) => (
                <FeaturedTermCard key={term.id} term={term} index={i} />
              ))}
            </div>
          </section>
        )}

        {/* ── Main Layout: Sidebar + Terms ──────────────────────── */}
        <div className="grid lg:grid-cols-[260px_1fr] gap-8">

          {/* ── Sidebar ─────────────────────────────────────────── */}
          <aside className="space-y-6 lg:sticky lg:top-6 lg:self-start">

            {/* Active filters indicator */}
            {hasFilters && (
              <motion.button
                initial={{ opacity: 0, y: -8 }}
                animate={{ opacity: 1, y: 0 }}
                onClick={clearFilters}
                className="w-full flex items-center gap-2 px-4 py-2.5 rounded-xl bg-primary/10 border border-primary/25 text-primary text-sm font-semibold hover:bg-primary/15 transition-colors cursor-pointer"
              >
                <X className="w-4 h-4" />
                Clear All Filters
              </motion.button>
            )}

            {/* Difficulty filter */}
            <div>
              <h3 className="text-xs font-bold text-muted-foreground uppercase tracking-wider mb-3">Difficulty</h3>
              <div className="space-y-2">
                {DIFFICULTIES.map((d) => (
                  <button
                    key={d}
                    id={`dict-difficulty-${d.toLowerCase()}`}
                    onClick={() => {
                      setActiveDifficulty(prev => prev === d ? null : d);
                      setCurrentPage(0);
                    }}
                    className={`w-full flex items-center gap-2.5 px-3 py-2.5 rounded-xl border text-xs font-bold transition-all duration-200 cursor-pointer ${
                      activeDifficulty === d
                        ? DIFFICULTY_STYLES[d]
                        : "border-border text-muted-foreground hover:text-foreground hover:border-border-strong bg-card"
                    }`}
                  >
                    <span className={`w-2 h-2 rounded-full ${
                      d === "BEGINNER" ? "bg-positive" :
                      d === "INTERMEDIATE" ? "bg-amber-500" : "bg-destructive"
                    }`} />
                    {d}
                    {activeDifficulty === d && <span className="ml-auto">✓</span>}
                  </button>
                ))}
              </div>
            </div>

            {/* Category filter */}
            <div>
              <h3 className="text-xs font-bold text-muted-foreground uppercase tracking-wider mb-3">Category</h3>
              {catLoading ? (
                <div className="space-y-2">
                  {Array.from({ length: 6 }).map((_, i) => (
                    <DictionaryCategorySkeleton key={i} />
                  ))}
                </div>
              ) : (
                <div className="space-y-2">
                  {categories.map((cat, i) => (
                    <DictionaryCategoryCard
                      key={cat.name}
                      category={cat}
                      isActive={activeCategory === cat.name}
                      index={i}
                      onClick={() => {
                        setActiveCategory(prev => prev === cat.name ? null : cat.name);
                        setActiveLetter(null);
                        setCurrentPage(0);
                      }}
                    />
                  ))}
                </div>
              )}
            </div>

            {/* Recently Added */}
            {recentTerms.length > 0 && (
              <div>
                <h3 className="text-xs font-bold text-muted-foreground uppercase tracking-wider mb-3">Recently Added</h3>
                <div className="space-y-2">
                  {recentTerms.map((term) => (
                    <a
                      key={term.id}
                      href={`/dictionary/${term.slug}`}
                      className="flex items-center gap-2 text-xs text-muted-foreground hover:text-foreground transition-colors py-1"
                    >
                      <span className="w-1 h-1 rounded-full bg-primary shrink-0" />
                      {term.term}
                    </a>
                  ))}
                </div>
              </div>
            )}
          </aside>

          {/* ── Terms Main Area ─────────────────────────────────── */}
          <div>
            {/* Alphabet Navigation */}
            {!isSearchMode && (
              <div className="mb-6">
                <AlphabetNav
                  usedLetters={usedLetters}
                  activeLetter={activeLetter}
                  onLetterClick={(l) => {
                    setActiveLetter(l);
                    setActiveCategory(null);
                    setCurrentPage(0);
                  }}
                />
              </div>
            )}

            {/* Results header */}
            <div className="flex items-center justify-between mb-4">
              <div>
                {isSearchMode ? (
                  <p className="text-sm text-muted-foreground">
                    <span className="text-foreground font-semibold">{searchResults?.length ?? 0}</span>{" "}
                    results for{" "}
                    <span className="text-primary font-semibold">"{searchQuery}"</span>
                  </p>
                ) : (
                  <p className="text-sm text-muted-foreground">
                    {terms?.totalElements ?? 0} terms
                    {activeCategory && ` · ${activeCategory}`}
                    {activeDifficulty && ` · ${activeDifficulty}`}
                    {activeLetter && ` · Starting with ${activeLetter}`}
                  </p>
                )}
              </div>
            </div>

            {/* Terms Grid */}
            {loading && !isSearchMode ? (
              <div className="space-y-3">
                {Array.from({ length: 8 }).map((_, i) => (
                  <DictionaryTermSkeleton key={i} />
                ))}
              </div>
            ) : displayTerms.length > 0 ? (
              <div className="space-y-3">
                {displayTerms.map((term, i) => (
                  <DictionaryTermCard key={term.id} term={term} index={i} />
                ))}
              </div>
            ) : (
              <motion.div
                initial={{ opacity: 0 }}
                animate={{ opacity: 1 }}
                className="text-center py-20"
              >
                <p className="text-4xl mb-4">🔍</p>
                <p className="text-foreground font-semibold mb-2">
                  {isSearchMode
                    ? `No terms found for "${searchQuery}"`
                    : "No terms match these filters"}
                </p>
                <p className="text-sm text-muted-foreground mb-4">Try different keywords or clear the filters.</p>
                <button
                  onClick={clearFilters}
                  className="text-sm text-primary hover:underline cursor-pointer"
                >
                  Clear filters →
                </button>
              </motion.div>
            )}

            {/* Pagination */}
            {!isSearchMode && terms && terms.totalPages > 1 && (
              <div className="flex items-center justify-center gap-3 mt-8">
                <button
                  onClick={() => setCurrentPage(p => Math.max(0, p - 1))}
                  disabled={terms.first}
                  id="dict-prev-page"
                  className="flex items-center gap-1.5 px-4 py-2 rounded-xl bg-secondary border border-border text-muted-foreground text-sm disabled:opacity-40 hover:text-foreground hover:border-border-strong transition-colors cursor-pointer"
                >
                  <ChevronLeft className="w-4 h-4" />
                  Previous
                </button>
                <span className="text-muted-foreground text-sm">
                  {terms.number + 1} / {terms.totalPages}
                </span>
                <button
                  onClick={() => setCurrentPage(p => p + 1)}
                  disabled={terms.last}
                  id="dict-next-page"
                  className="flex items-center gap-1.5 px-4 py-2 rounded-xl bg-secondary border border-border text-muted-foreground text-sm disabled:opacity-40 hover:text-foreground hover:border-border-strong transition-colors cursor-pointer"
                >
                  Next
                  <ChevronRight className="w-4 h-4" />
                </button>
              </div>
            )}
          </div>
        </div>
      </div>
  );
}
