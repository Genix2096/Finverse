"use client";

import React from "react";
import type { NewsArticleSummary } from "@/types/news";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";
import { NewsCard } from "./NewsCard";
import { NewsGridSkeleton } from "./NewsSkeleton";
import { AlertCircle, RotateCcw, ArrowLeft } from "lucide-react";

interface NewsGridProps {
  articles: NewsArticleSummary[];
  loading?: boolean;
  compact?: boolean;
  emptyTitle?: string;
  emptyMessage?: string;
  error?: boolean;
  onRetry?: () => void;
  onReset?: () => void;
  resetLabel?: string;
}

export function NewsGrid({
  articles,
  loading = false,
  compact = false,
  emptyTitle = "No articles available",
  emptyMessage = "No matching articles are currently available in this view.",
  error = false,
  onRetry,
  onReset,
  resetLabel = "Return to All News",
}: NewsGridProps) {
  return (
    <SkeletonSwap loading={loading} skeleton={<NewsGridSkeleton count={6} />}>
      {renderArticles}
    </SkeletonSwap>
  );

  function renderArticles() {
    if (error) {
      return (
        <div className="flex flex-col items-center justify-center py-20 px-4 text-center rounded-2xl bg-destructive/5 border border-destructive/20 my-4">
          <div className="w-12 h-12 rounded-full bg-destructive/10 text-destructive flex items-center justify-center mb-3">
            <AlertCircle className="w-6 h-6" />
          </div>
          <h3 className="text-foreground font-semibold text-lg mb-1">Unable to Load News</h3>
          <p className="text-muted-foreground text-sm max-w-md mb-5">
            We encountered an issue retrieving news articles. Please verify your connection or try again.
          </p>
          {onRetry && (
            <button
              onClick={onRetry}
              className="inline-flex items-center gap-2 px-4 py-2 rounded-xl bg-primary text-primary-foreground text-sm font-semibold hover:opacity-90 transition-opacity cursor-pointer"
            >
              <RotateCcw className="w-4 h-4" />
              <span>Try Again</span>
            </button>
          )}
        </div>
      );
    }

    if (articles.length === 0) {
      return (
        <div className="flex flex-col items-center justify-center py-20 px-4 text-center rounded-2xl bg-card border border-border my-4">
          <div className="text-5xl mb-4">📰</div>
          <h3 className="text-foreground font-semibold text-lg mb-1">{emptyTitle}</h3>
          <p className="text-muted-foreground text-sm max-w-md mb-6">{emptyMessage}</p>
          {onReset && (
            <button
              onClick={onReset}
              className="inline-flex items-center gap-2 px-4 py-2 rounded-xl bg-secondary border border-border text-foreground hover:bg-accent text-sm font-semibold transition-colors cursor-pointer"
            >
              <ArrowLeft className="w-4 h-4" />
              <span>{resetLabel}</span>
            </button>
          )}
        </div>
      );
    }

    return (
      <div className="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-5">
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
}
