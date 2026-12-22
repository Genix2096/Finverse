"use client";

import Link from "next/link";
import type { DictionaryTermSummary } from "@/types/dictionary";

interface RelatedTermCardProps {
  term: DictionaryTermSummary;
}

export function RelatedTermCard({ term }: RelatedTermCardProps) {
  return (
    <Link
      href={`/dictionary/${term.slug}`}
      id={`related-term-${term.slug}`}
      className="pressable flex items-center gap-3 p-3 rounded-xl border border-border bg-card hover:border-primary/30 hover:bg-secondary/40 transition-all duration-200 group shadow-sm"
    >
      <div className="min-w-0 flex-1">
        <p className="text-sm font-semibold text-foreground group-hover:text-primary transition-colors truncate">
          {term.term}
          {term.abbreviation && (
            <span className="text-muted-foreground font-normal text-xs ml-1 font-mono">({term.abbreviation})</span>
          )}
        </p>
        <p className="text-xs text-muted-foreground truncate mt-0.5">{term.shortDefinition}</p>
      </div>
      <span className="text-muted-foreground group-hover:text-primary transition-colors text-xs shrink-0">→</span>
    </Link>
  );
}
