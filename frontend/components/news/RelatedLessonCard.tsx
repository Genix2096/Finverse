"use client";

import Link from "next/link";
import { BookOpen } from "lucide-react";

interface RelatedLessonCardProps {
  title: string;
  slug: string;
  categoryName?: string;
}

export function RelatedLessonCard({ title, slug, categoryName }: RelatedLessonCardProps) {
  return (
    <Link
      href={`/learn/${slug}`}
      className="group flex items-center gap-3 p-3 rounded-xl bg-orange-500/5 border
                 border-orange-500/15 hover:border-orange-500/30 hover:bg-orange-500/10
                 transition-all duration-200"
    >
      <div className="w-8 h-8 rounded-lg bg-orange-500/15 flex items-center justify-center shrink-0">
        <BookOpen className="w-4 h-4 text-orange-400" />
      </div>
      <div className="min-w-0">
        <p className="text-sm font-semibold text-foreground group-hover:text-primary
                      transition-colors line-clamp-1">
          {title}
        </p>
        {categoryName && (
          <p className="text-xs text-muted-foreground">{categoryName}</p>
        )}
      </div>
      <span className="ml-auto text-orange-400 text-sm group-hover:translate-x-0.5 transition-transform">
        →
      </span>
    </Link>
  );
}
