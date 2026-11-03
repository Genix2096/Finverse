"use client";

import { useState, useCallback, useTransition } from "react";
import { motion } from "framer-motion";
import { TrendingUp, Newspaper, X } from "lucide-react";
import type { NewsPage, NewsArticleSummary, NewsCategory } from "@/types/news";
import { getCategoryMeta } from "@/types/news";
import { newsApi } from "@/lib/news-api";
import { NewsGrid } from "@/components/news/NewsGrid";
import { NewsSearchBar } from "@/components/news/NewsSearchBar";
import { NewsCategoryTabs } from "@/components/news/NewsCategoryTabs";
import { NewsCard } from "@/components/news/NewsCard";
import Link from "next/link";

interface NewsPageClientProps {
  initialPage: NewsPage | null;
  featuredArticles: NewsArticleSummary[];
}

export default function NewsPageClient({
  initialPage,
  featuredArticles,
}: NewsPageClientProps) {
  const [newsPage, setNewsPage] = useState<NewsPage | null>(initialPage);
  const [activeCategory, setActiveCategory] = useState<NewsCategory | null>(null);
  const [searchQuery, setSearchQuery]       = useState("");
  const [isPending, startTransition]        = useTransition();
  const [page, setPage]                     = useState(0);
  const [error, setError]                   = useState(false);

  const loadNews = useCallback(
    (cat: NewsCategory | null, q: string, p: number) => {
      startTransition(async () => {
        setError(false);
        try {
          let result;
          if (q.trim()) {
            result = await newsApi.search(q, p, 20);
          } else if (cat) {
            result = await newsApi.getByCategory(cat, p, 20);
          } else {
            result = await newsApi.getLatest(p, 20);
          }
          setNewsPage(result.data);
        } catch {
          setError(true);
        }
      });
    },
    []
  );

  const handleCategoryChange = (cat: NewsCategory | null) => {
    setActiveCategory(cat);
    setSearchQuery("");
    setPage(0);
    setError(false);
    loadNews(cat, "", 0);
  };

  const handleSearch = (q: string) => {
    setSearchQuery(q);
    setActiveCategory(null);
    setPage(0);
    setError(false);
    loadNews(null, q, 0);
  };

  const handlePageChange = (p: number) => {
    setPage(p);
    loadNews(activeCategory, searchQuery, p);
    window.scrollTo({ top: 0, behavior: "smooth" });
  };

  const articles = newsPage?.articles ?? [];
  const totalPages = newsPage?.totalPages ?? 1;
  const activeMeta = activeCategory ? getCategoryMeta(activeCategory) : null;

  return (
    <div className="space-y-8">
      {/* ── Sub-navigation & Header ───────────────────────────────────────── */}
      <motion.div
        initial={{ opacity: 0, y: -20 }}
        animate={{ opacity: 1, y: 0 }}
        className="mb-8"
      >
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 mb-4">
          <div className="flex items-center gap-3">
            <div className="flex items-center justify-center w-12 h-12 rounded-2xl bg-orange-500/15 border border-orange-500/20 text-orange-400">
              <Newspaper className="w-6 h-6" />
            </div>
            <div>
              <div className="flex items-center gap-2 text-xs text-primary font-semibold mb-0.5">
                <TrendingUp className="w-3.5 h-3.5" />
                Finance News &amp; Market Intelligence
              </div>
              <h1 className="text-3xl sm:text-4xl font-black text-foreground tracking-tight">
                Financial News
              </h1>
            </div>
          </div>

          {/* Navigation Switcher Pills */}
          <div className="inline-flex items-center p-1 rounded-xl bg-secondary border border-border text-xs font-medium self-start sm:self-auto">
            <span className="flex items-center gap-1.5 px-3 py-1.5 rounded-lg bg-card text-foreground shadow-xs font-semibold">
              <Newspaper className="w-3.5 h-3.5 text-primary" />
              <span>News Feed</span>
            </span>
            <Link
              href="/news/markets"
              className="flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-muted-foreground hover:text-foreground transition-colors"
            >
              <TrendingUp className="w-3.5 h-3.5 text-positive" />
              <span>Market Dashboard</span>
            </Link>
          </div>
        </div>

        <p className="text-muted-foreground max-w-2xl text-sm sm:text-base">
          Curated finance news with clear educational insights for Indian investors — covering domestic equities, global markets, mutual funds, taxation, and macro policy.
        </p>
      </motion.div>

      {/* ── Featured Intelligence (only on all news, page 0) ───────────────── */}
      {featuredArticles.length > 0 && !searchQuery && !activeCategory && page === 0 && (
        <section className="mb-10">
          <h2 className="text-base font-bold text-foreground mb-4 flex items-center gap-2">
            <span className="h-2 w-2 rounded-full bg-primary" />
            <span>Featured Market Intelligence</span>
          </h2>
          <div className="grid md:grid-cols-2 xl:grid-cols-3 gap-5">
            {featuredArticles.map((article, i) => (
              <NewsCard key={article.id} article={article} index={i} />
            ))}
          </div>
        </section>
      )}

      {/* ── Search & Filter Controls ───────────────────────────────────────── */}
      <div className="space-y-4">
        <NewsSearchBar onSearch={handleSearch} className="max-w-xl" />

        {/* Category Tabs */}
        <NewsCategoryTabs
          active={activeCategory}
          onChange={handleCategoryChange}
        />
      </div>

      {/* ── Active Filter Bar ─────────────────────────────────────────────── */}
      {(searchQuery || activeCategory) && (
        <div className="flex items-center justify-between py-2 px-3 rounded-xl bg-secondary/50 border border-border text-xs sm:text-sm">
          <div className="flex items-center gap-2 text-foreground font-medium">
            {activeMeta ? (
              <>
                <span className="text-base">{activeMeta.emoji}</span>
                <span>{activeMeta.label}</span>
                <span className="text-muted-foreground font-normal">
                  — {newsPage?.totalElements ?? 0} {newsPage?.totalElements === 1 ? "article" : "articles"} found
                </span>
              </>
            ) : (
              <span>
                Search results for &ldquo;{searchQuery}&rdquo; — {newsPage?.totalElements ?? 0} {newsPage?.totalElements === 1 ? "article" : "articles"}
              </span>
            )}
          </div>

          <button
            onClick={() => handleCategoryChange(null)}
            className="inline-flex items-center gap-1 text-xs text-muted-foreground hover:text-foreground transition-colors cursor-pointer"
          >
            <X className="w-3.5 h-3.5" />
            <span>Clear filter</span>
          </button>
        </div>
      )}

      {/* ── News Grid with Enhanced Empty & Error States ────────────────────── */}
      <NewsGrid
        articles={articles}
        loading={isPending}
        error={error}
        onRetry={() => loadNews(activeCategory, searchQuery, page)}
        emptyTitle={
          activeMeta
            ? `${activeMeta.emoji} No articles available in ${activeMeta.label}`
            : searchQuery
            ? `No matching results for "${searchQuery}"`
            : "No articles available"
        }
        emptyMessage={
          activeMeta
            ? `We could not find any active articles in ${activeMeta.label} right now. Feeds sync every 30 minutes. You can explore all news or try another category.`
            : searchQuery
            ? "Try using different keywords, checking your spelling, or exploring one of the category filters."
            : "The news feed is being populated. Please check back shortly."
        }
        onReset={
          activeCategory || searchQuery
            ? () => handleCategoryChange(null)
            : undefined
        }
        resetLabel="Return to All News"
      />

      {/* ── Pagination ───────────────────────────────────────────────────── */}
      {totalPages > 1 && !isPending && !error && (
        <div className="flex items-center justify-center gap-3 mt-10">
          <button
            onClick={() => handlePageChange(page - 1)}
            disabled={page === 0}
            className="px-4 py-2 rounded-xl bg-secondary border border-border text-muted-foreground
                       text-sm disabled:opacity-40 hover:text-foreground hover:bg-accent
                       transition-colors cursor-pointer"
          >
            ← Previous
          </button>
          <span className="text-muted-foreground text-sm font-mono">
            {page + 1} / {totalPages}
          </span>
          <button
            onClick={() => handlePageChange(page + 1)}
            disabled={page + 1 >= totalPages}
            className="px-4 py-2 rounded-xl bg-secondary border border-border text-muted-foreground
                       text-sm disabled:opacity-40 hover:text-foreground hover:bg-accent
                       transition-colors cursor-pointer"
          >
            Next →
          </button>
        </div>
      )}
    </div>
  );
}
