"use client";

import { useState, useCallback, useTransition } from "react";
import { motion } from "framer-motion";
import { TrendingUp, Newspaper } from "lucide-react";
import type { NewsPage, NewsArticleSummary, NewsCategory } from "@/types/news";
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

  const loadNews = useCallback(
    (cat: NewsCategory | null, q: string, p: number) => {
      startTransition(async () => {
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
          // keep existing data
        }
      });
    },
    []
  );

  const handleCategoryChange = (cat: NewsCategory | null) => {
    setActiveCategory(cat);
    setSearchQuery("");
    setPage(0);
    loadNews(cat, "", 0);
  };

  const handleSearch = (q: string) => {
    setSearchQuery(q);
    setActiveCategory(null);
    setPage(0);
    loadNews(null, q, 0);
  };

  const handlePageChange = (p: number) => {
    setPage(p);
    loadNews(activeCategory, searchQuery, p);
    window.scrollTo({ top: 0, behavior: "smooth" });
  };

  const articles = newsPage?.articles ?? [];
  const totalPages = newsPage?.totalPages ?? 1;

  return (
    <div className="space-y-8">
      {/* ── Hero ─────────────────────────────────────────────────────────── */}
        <motion.div
          initial={{ opacity: 0, y: -20 }}
          animate={{ opacity: 1, y: 0 }}
          className="mb-10"
        >
          <div className="flex items-center gap-3 mb-4">
            <div className="flex items-center justify-center w-12 h-12 rounded-2xl
                            bg-orange-500/15 border border-orange-500/20">
              <Newspaper className="w-6 h-6 text-orange-400" />
            </div>
            <div>
              <div className="flex items-center gap-2 text-xs text-primary font-semibold mb-1">
                <TrendingUp className="w-3.5 h-3.5" />
                Finance News & Market Intelligence
              </div>
              <h1 className="text-3xl sm:text-4xl font-black text-foreground">
                Financial News
              </h1>
            </div>
          </div>
          <p className="text-muted-foreground max-w-2xl">
            Stay informed with curated finance news — explained in simple terms
            with educational context for Indian investors.
          </p>

          {/* Quick links */}
          <div className="flex flex-wrap gap-3 mt-5">
            <Link
              href="/news/markets"
              className="flex items-center gap-2 px-4 py-2 rounded-xl
                         bg-primary/10 border border-primary/20 text-primary
                         text-sm font-semibold hover:bg-primary/15 transition-colors"
            >
              <TrendingUp size={15} />
              <span>Live Market Overview</span>
            </Link>
          </div>
        </motion.div>

        {/* ── Featured ─────────────────────────────────────────────────────── */}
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

        {/* ── Search ───────────────────────────────────────────────────────── */}
        <div className="mb-5">
          <NewsSearchBar onSearch={handleSearch} className="max-w-xl" />
        </div>

        {/* ── Category Tabs ────────────────────────────────────────────────── */}
        <div className="mb-6">
          <NewsCategoryTabs
            active={activeCategory}
            onChange={handleCategoryChange}
          />
        </div>

        {/* ── Results header ───────────────────────────────────────────────── */}
        {(searchQuery || activeCategory) && (
          <div className="mb-4">
            <p className="text-sm text-gray-500">
              {searchQuery
                ? `Search results for "${searchQuery}" — ${newsPage?.totalElements ?? 0} articles`
                : `${newsPage?.totalElements ?? 0} articles in ${activeCategory}`}
            </p>
          </div>
        )}

        {/* ── News Grid ────────────────────────────────────────────────────── */}
        <NewsGrid articles={articles} loading={isPending} />

        {/* ── Pagination ───────────────────────────────────────────────────── */}
        {totalPages > 1 && !isPending && (
          <div className="flex items-center justify-center gap-3 mt-10">
            <button
              onClick={() => handlePageChange(page - 1)}
              disabled={page === 0}
              className="px-4 py-2 rounded-xl bg-secondary border border-border text-muted-foreground
                         text-sm disabled:opacity-40 hover:text-foreground hover:bg-accent
                         transition-colors"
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
                         transition-colors"
            >
              Next →
            </button>
          </div>
        )}

        {/* ── Empty state — no articles synced yet ─────────────────────────── */}
        {!isPending && articles.length === 0 && !searchQuery && !activeCategory && (
          <div className="text-center py-20">
            <div className="text-5xl mb-4">📡</div>
            <p className="text-foreground font-semibold text-lg mb-2">
              Syncing latest news…
            </p>
            <p className="text-muted-foreground text-sm max-w-xs mx-auto">
              The news feed is being populated for the first time.
              Check back in a few minutes.
            </p>
          </div>
        )}
      </div>
  );
}
