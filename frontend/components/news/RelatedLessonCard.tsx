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
      className="pressable group flex items-center gap-3 p-3 rounded-xl bg-primary/5 border
                 border-primary/15 hover:border-primary/30 hover:bg-primary/10
                 transition-all duration-200"
    >
      <div className="w-8 h-8 rounded-lg bg-primary/15 flex items-center justify-center shrink-0">
        <BookOpen className="w-4 h-4 text-primary" />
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
      <span className="ml-auto text-primary text-sm group-hover:translate-x-0.5 transition-transform">
        →
      </span>
    </Link>
  );
}
