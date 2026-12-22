"use client";

import Link from "next/link";
import { BookOpen, ChevronRight } from "lucide-react";

interface RelatedLessonCardProps {
  title: string;
  slug: string;
  categorySlug?: string | null;
  description?: string | null;
}

export default function RelatedLessonCard({ title, slug, categorySlug, description }: RelatedLessonCardProps) {
  return (
    <Link
      href={categorySlug ? `/learn/${categorySlug}/${slug}` : "/learn"}
      className="pressable group flex items-start gap-3 rounded-xl border border-primary/20 bg-primary/5 p-4 transition-all duration-200 hover:border-primary/40 hover:bg-primary/10"
      aria-label={`View lesson: ${title}`}
    >
      <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-lg bg-primary/10 border border-primary/20">
        <BookOpen size={16} className="text-primary" />
      </div>
      <div className="flex-1 min-w-0">
        <p className="text-xs font-semibold uppercase tracking-widest text-primary mb-0.5">
          Related Lesson
        </p>
        <p className="text-sm font-semibold text-foreground group-hover:text-primary transition-colors line-clamp-1">
          {title}
        </p>
        {description && (
          <p className="text-xs text-muted-foreground mt-0.5 line-clamp-2">{description}</p>
        )}
      </div>
      <ChevronRight size={16} className="shrink-0 text-muted-foreground group-hover:text-primary transition-colors mt-0.5" />
    </Link>
  );
}
