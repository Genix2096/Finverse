"use client";

import { motion } from "framer-motion";
import Link from "next/link";
import Image from "next/image";
import { Clock, ExternalLink } from "lucide-react";
import type { NewsArticleSummary } from "@/types/news";
import { NewsSourceBadge } from "./NewsSourceBadge";
import { NewsCategoryBadge } from "./NewsSourceBadge";
import { NewsImpactBadge } from "./NewsImpactBadge";
import { NewsBookmarkButton } from "./NewsBookmarkButton";

interface NewsCardProps {
  article: NewsArticleSummary;
  index?: number;
  compact?: boolean;
}

function formatTimeAgo(iso: string | null): string {
  if (!iso) return "Recently";
  const diff = Date.now() - new Date(iso).getTime();
  const mins  = Math.floor(diff / 60000);
  const hours = Math.floor(diff / 3600000);
  const days  = Math.floor(diff / 86400000);
  if (mins  < 60)  return `${mins}m ago`;
  if (hours < 24)  return `${hours}h ago`;
  return `${days}d ago`;
}

export function NewsCard({ article, index = 0, compact = false }: NewsCardProps) {
  return (
    <motion.article
      initial={{ opacity: 0, y: 16 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: index * 0.04, duration: 0.35 }}
      className="group relative flex flex-col rounded-2xl bg-card border border-border
                 hover:border-border-strong hover:bg-secondary/40 transition-all duration-200 overflow-hidden shadow-sm"
    >
      {/* Thumbnail */}
      {!compact && article.imageUrl && (
        <div className="relative w-full h-44 bg-muted overflow-hidden">
          <Image
            src={article.imageUrl}
            alt={article.title}
            fill
            sizes="(max-width: 768px) 100vw, 33vw"
            className="object-cover group-hover:scale-105 transition-transform duration-500"
            unoptimized
            onError={(e) => {
              (e.target as HTMLImageElement).style.display = "none";
            }}
          />
          <div className="absolute inset-0 bg-gradient-to-t from-card/90 to-transparent" />
          {/* Category overlay */}
          <div className="absolute bottom-3 left-3">
            <NewsCategoryBadge category={article.category} />
          </div>
        </div>
      )}

      <div className={`flex flex-col flex-1 p-4 ${compact ? "" : "pt-4"}`}>
        {/* Header row */}
        <div className="flex items-start justify-between gap-2 mb-2">
          <div className="flex items-center flex-wrap gap-2">
            {compact && <NewsCategoryBadge category={article.category} />}
            <NewsSourceBadge source={article.sourceName} />
            <span className="flex items-center gap-1 text-xs text-text-muted font-mono">
              <Clock className="w-3 h-3" />
              {formatTimeAgo(article.publishedAt)}
            </span>
          </div>
          <NewsBookmarkButton
            articleId={article.id}
            initialBookmarked={article.bookmarked}
          />
        </div>

        {/* Title */}
        <Link
          href={`/news/${article.slug}`}
          className="group/title flex-1"
        >
          <h3
            className={`font-bold text-foreground leading-snug mb-2
                        group-hover/title:text-primary transition-colors line-clamp-3
                        ${compact ? "text-sm" : "text-base"}`}
          >
            {article.title}
          </h3>
        </Link>

        {/* Description */}
        {!compact && article.description && (
          <p className="text-muted-foreground text-xs sm:text-sm leading-relaxed line-clamp-2 mb-3">
            {article.description}
          </p>
        )}

        {/* Footer */}
        <div className="flex items-center justify-between mt-auto pt-3 border-t border-border">
          <NewsImpactBadge impact={article.impact} />
          <div className="flex items-center gap-2">
            <Link
              href={`/news/${article.slug}`}
              className="text-xs text-primary hover:underline font-semibold
                         transition-colors flex items-center gap-1"
            >
              <span>Read Analysis</span>
            </Link>
            <a
              href={article.sourceUrl}
              target="_blank"
              rel="noopener noreferrer"
              aria-label="Open original article"
              className="p-1.5 rounded-lg text-text-muted hover:text-foreground
                         hover:bg-accent transition-all"
            >
              <ExternalLink className="w-3.5 h-3.5" />
            </a>
          </div>
        </div>
      </div>
    </motion.article>
  );
}
