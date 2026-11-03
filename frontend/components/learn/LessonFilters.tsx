"use client";

import { useState, useEffect } from "react";
import { Search, X } from "lucide-react";

interface LessonFiltersProps {
  onSearch: (q: string) => void;
  onDifficulty: (d: string) => void;
  onSort: (s: string) => void;
  initialSearch?: string;
  totalResults?: number;
}

const DIFFICULTIES = [
  { value: "", label: "All Levels" },
  { value: "BEGINNER", label: "Beginner" },
  { value: "INTERMEDIATE", label: "Intermediate" },
  { value: "ADVANCED", label: "Advanced" },
];

const SORTS = [
  { value: "order", label: "Default Order" },
  { value: "title", label: "Title A–Z" },
  { value: "time_asc", label: "Shortest First" },
  { value: "time_desc", label: "Longest First" },
];

export function LessonFilters({
  onSearch,
  onDifficulty,
  onSort,
  initialSearch = "",
  totalResults,
}: LessonFiltersProps) {
  const [searchValue, setSearchValue] = useState(initialSearch);

  // Debounce search
  useEffect(() => {
    const timer = setTimeout(() => {
      onSearch(searchValue);
    }, 250);
    return () => clearTimeout(timer);
  }, [searchValue, onSearch]);

  return (
    <div className="flex flex-wrap items-center gap-3">
      {/* Search Input */}
      <div className="relative flex-1 min-w-[220px] flex items-center">
        <Search
          size={16}
          className="absolute left-3.5 text-muted-foreground pointer-events-none"
        />
        <input
          id="lesson-search"
          type="text"
          placeholder="Search lessons..."
          value={searchValue}
          onChange={(e) => setSearchValue(e.target.value)}
          className="w-full h-10 pl-10 pr-9 rounded-xl border border-border bg-card text-sm text-foreground placeholder:text-muted-foreground focus:outline-none focus:border-border-strong focus:ring-1 focus:ring-ring transition-all"
        />
        {searchValue && (
          <button
            onClick={() => setSearchValue("")}
            className="absolute right-3 p-1 rounded-md text-muted-foreground hover:text-foreground cursor-pointer"
            aria-label="Clear search"
          >
            <X size={14} />
          </button>
        )}
      </div>

      {/* Difficulty Select */}
      <select
        id="difficulty-filter"
        aria-label="Filter by difficulty"
        onChange={(e) => onDifficulty(e.target.value)}
        className="h-10 px-3.5 rounded-xl border border-border bg-card text-xs sm:text-sm text-foreground focus:outline-none focus:border-border-strong focus:ring-1 focus:ring-ring transition-all cursor-pointer"
      >
        {DIFFICULTIES.map((d) => (
          <option key={d.value} value={d.value} className="bg-popover text-popover-foreground">
            {d.label}
          </option>
        ))}
      </select>

      {/* Sort Select */}
      <select
        id="sort-filter"
        aria-label="Sort lessons"
        onChange={(e) => onSort(e.target.value)}
        className="h-10 px-3.5 rounded-xl border border-border bg-card text-xs sm:text-sm text-foreground focus:outline-none focus:border-border-strong focus:ring-1 focus:ring-ring transition-all cursor-pointer"
      >
        {SORTS.map((s) => (
          <option key={s.value} value={s.value} className="bg-popover text-popover-foreground">
            {s.label}
          </option>
        ))}
      </select>

      {totalResults !== undefined && (
        <span className="font-mono text-xs text-muted-foreground font-semibold shrink-0 px-2">
          {totalResults} {totalResults === 1 ? "lesson" : "lessons"}
        </span>
      )}
    </div>
  );
}
