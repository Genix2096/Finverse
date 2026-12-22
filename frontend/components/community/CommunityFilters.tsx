"use client";

import { TrendingUp, Clock, HelpCircle, MessageSquare } from "lucide-react";
import { ScrollRow } from "@/components/ui/ScrollRow";
import { cn } from "@/lib/utils";
import type { CommunitySortOption } from "@/types/community";

interface CommunityFiltersProps {
  activeSort: CommunitySortOption;
  onSortChange: (sort: CommunitySortOption) => void;
}

const sortOptions: { label: string; value: CommunitySortOption; icon: React.ElementType }[] = [
  { label: "Latest",       value: "latest",       icon: Clock },
  { label: "Popular",      value: "popular",      icon: TrendingUp },
  { label: "Unanswered",   value: "unanswered",   icon: HelpCircle },
  { label: "Most Replied", value: "most-replied", icon: MessageSquare },
];

export default function CommunityFilters({ activeSort, onSortChange }: CommunityFiltersProps) {
  return (
    <ScrollRow className="items-center gap-2 pb-1">
      {sortOptions.map(({ label, value, icon: Icon }) => (
        <button
          key={value}
          onClick={() => onSortChange(value)}
          className={cn(
            "flex shrink-0 items-center gap-1.5 rounded-xl border px-3 py-2 text-xs font-medium transition-all duration-200",
            activeSort === value
              ? "border-primary/40 bg-primary/10 text-primary font-semibold"
              : "border-border bg-card text-muted-foreground hover:bg-secondary hover:text-foreground"
          )}
          aria-pressed={activeSort === value}
        >
          <Icon size={13} />
          {label}
        </button>
      ))}
    </ScrollRow>
  );
}
