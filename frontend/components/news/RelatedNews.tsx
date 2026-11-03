"use client";

import Link from "next/link";
import type { NewsArticleSummary } from "@/types/news";
import { NewsCard } from "./NewsCard";

interface RelatedNewsProps {
  articles: NewsArticleSummary[];
}

export function RelatedNews({ articles }: RelatedNewsProps) {
  if (articles.length === 0) return null;

  return (
    <section aria-label="Related news">
      <h2 className="text-lg font-bold text-foreground mb-4 flex items-center gap-2">
        <span className="text-primary">📰</span>
        Related Articles
      </h2>
      <div className="space-y-3">
        {articles.map((article, i) => (
          <Link
            key={article.id}
            href={`/news/${article.slug}`}
            className="group flex gap-3 p-3 rounded-xl bg-secondary/40 border border-border
                       hover:border-primary/30 hover:bg-secondary transition-all duration-200"
          >
            {article.imageUrl && (
              // eslint-disable-next-line @next/next/no-img-element
              <img
                src={article.imageUrl}
                alt=""
                className="w-16 h-16 rounded-lg object-cover shrink-0"
                onError={(e) => {
                  (e.target as HTMLImageElement).style.display = "none";
                }}
              />
            )}
            <div className="min-w-0">
              <p className="text-sm font-semibold text-foreground line-clamp-2
                            group-hover:text-primary transition-colors">
                {article.title}
              </p>
              <p className="text-xs text-muted-foreground mt-1">{article.sourceName}</p>
            </div>
          </Link>
        ))}
      </div>
    </section>
  );
}
