"use client";

import { useState, useCallback, useRef } from "react";
import { Search, X } from "lucide-react";

interface NewsSearchBarProps {
  onSearch: (query: string) => void;
  className?: string;
}

export function NewsSearchBar({ onSearch, className = "" }: NewsSearchBarProps) {
  const [value, setValue] = useState("");
  const debounceRef       = useRef<ReturnType<typeof setTimeout> | null>(null);

  const handleChange = useCallback(
    (e: React.ChangeEvent<HTMLInputElement>) => {
      const q = e.target.value;
      setValue(q);
      if (debounceRef.current) clearTimeout(debounceRef.current);
      debounceRef.current = setTimeout(() => onSearch(q), 400);
    },
    [onSearch]
  );

  const handleClear = useCallback(() => {
    setValue("");
    onSearch("");
  }, [onSearch]);

  return (
    <div className={`relative ${className}`}>
      <Search className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-muted-foreground pointer-events-none" />
      <input
        id="news-search"
        type="text"
        value={value}
        onChange={handleChange}
        placeholder="Search news, topics, terms…"
        aria-label="Search news"
        className="w-full pl-10 pr-10 py-2.5 rounded-xl bg-card border border-border
                   text-foreground placeholder:text-muted-foreground text-sm shadow-sm
                   focus:outline-none focus:border-primary/50 focus:ring-1 focus:ring-primary/50
                   transition-all duration-200"
      />
      {value && (
        <button
          onClick={handleClear}
          aria-label="Clear search"
          className="absolute right-3 top-1/2 -translate-y-1/2 text-muted-foreground
                     hover:text-foreground transition-colors cursor-pointer"
        >
          <X className="w-4 h-4" />
        </button>
      )}
    </div>
  );
}
