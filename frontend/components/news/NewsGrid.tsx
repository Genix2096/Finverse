"use client";

import type { NewsArticleSummary } from "@/types/news";
import { NewsCard } from "./NewsCard";
import { NewsGridSkeleton } from "./NewsSkeleton";

interface NewsGridProps {
  articles: NewsArticleSummary[];
  loading?: boolean;
  compact?: boolean;
  emptyMessage?: string;
}

export function NewsGrid({
  articles,
  loading = false,
  compact = false,
  emptyMessage = "No articles found.",
}: NewsGridProps) {
  if (loading) return <NewsGridSkeleton count={6} />;

  if (articles.length === 0) {
    return (
      <div className="flex flex-col items-center justify-center py-24 text-center">
        <div className="text-5xl mb-4">📰</div>
        <p className="text-foreground font-semibold text-lg mb-2">No articles yet</p>
        <p className="text-muted-foreground text-sm max-w-xs">{emptyMessage}</p>
      </div>
    );
  }

  return (
    <div className="grid md:grid-cols-2 xl:grid-cols-3 gap-5">
      {articles.map((article, i) => (
        <NewsCard
          key={article.id}
          article={article}
          index={i}
          compact={compact}
        />
      ))}
    </div>
  );
}
