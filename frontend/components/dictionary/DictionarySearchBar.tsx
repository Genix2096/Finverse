"use client";

import { useState, useEffect, useCallback, useRef } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { Search, X, Loader2 } from "lucide-react";
import Link from "next/link";
import { searchDictionary } from "@/lib/dictionary-api";
import type { DictionaryTermSummary } from "@/types/dictionary";

interface DictionarySearchBarProps {
  onSearch?: (query: string) => void;
  autofocus?: boolean;
  fullPage?: boolean;
}

const DIFFICULTY_COLORS: Record<string, string> = {
  BEGINNER:     "text-positive bg-positive/10 border-positive/20",
  INTERMEDIATE: "text-amber-600 dark:text-amber-400 bg-amber-500/10 border-amber-500/20",
  ADVANCED:     "text-destructive bg-destructive/10 border-destructive/20",
};

export function DictionarySearchBar({ onSearch, autofocus = false, fullPage = false }: DictionarySearchBarProps) {
  const [query, setQuery]     = useState("");
  const [results, setResults] = useState<DictionaryTermSummary[]>([]);
  const [loading, setLoading] = useState(false);
  const [open, setOpen]       = useState(false);
  const [focused, setFocused] = useState(false);
  const timerRef = useRef<ReturnType<typeof setTimeout> | undefined>(undefined);
  const inputRef = useRef<HTMLInputElement>(null);
  const dropdownRef = useRef<HTMLDivElement>(null);

  // ── Debounced search ───────────────────────────────────────────
  useEffect(() => {
    if (!query.trim()) {
      setResults([]);
      setOpen(false);
      onSearch?.("");
      return;
    }

    clearTimeout(timerRef.current);
    timerRef.current = setTimeout(async () => {
      setLoading(true);
      try {
        const res = await searchDictionary(query.trim());
        setResults(res.results.slice(0, 8));
        setOpen(true);
        onSearch?.(query.trim());
      } catch {
        setResults([]);
      } finally {
        setLoading(false);
      }
    }, 300);

    return () => clearTimeout(timerRef.current);
  }, [query, onSearch]);

  // ── Click-outside close ────────────────────────────────────────
  useEffect(() => {
    const handleClick = (e: MouseEvent) => {
      if (
        dropdownRef.current &&
        !dropdownRef.current.contains(e.target as Node) &&
        inputRef.current &&
        !inputRef.current.contains(e.target as Node)
      ) {
        setOpen(false);
      }
    };
    document.addEventListener("mousedown", handleClick);
    return () => document.removeEventListener("mousedown", handleClick);
  }, []);

  const clear = () => {
    setQuery("");
    setResults([]);
    setOpen(false);
    inputRef.current?.focus();
  };

  return (
    <div className={`relative w-full ${fullPage ? "max-w-2xl mx-auto" : "max-w-xl"}`}>
      {/* Input */}
      <div
        className={`flex items-center gap-3 px-4 py-3 rounded-2xl border transition-all duration-200 ${
          focused
            ? "border-primary/50 bg-primary/5 shadow-sm"
            : "border-border bg-card hover:border-border-strong shadow-sm"
        }`}
      >
        {loading ? (
          <Loader2 className="w-5 h-5 text-primary animate-spin shrink-0" />
        ) : (
          <Search className="w-5 h-5 text-muted-foreground shrink-0" />
        )}
        <input
          ref={inputRef}
          id="dictionary-search-input"
          type="text"
          value={query}
          onChange={(e) => setQuery(e.target.value)}
          onFocus={() => { setFocused(true); if (results.length > 0) setOpen(true); }}
          onBlur={() => setFocused(false)}
          autoFocus={autofocus}
          placeholder="Search a financial term…"
          className="flex-1 bg-transparent text-foreground placeholder:text-muted-foreground outline-none text-sm"
          aria-label="Search financial terms"
          aria-autocomplete="list"
          aria-controls="dict-search-results"
          aria-expanded={open}
        />
        {query && (
          <button
            onClick={clear}
            className="p-0.5 rounded-full text-muted-foreground hover:text-foreground transition-colors cursor-pointer"
            aria-label="Clear search"
          >
            <X className="w-4 h-4" />
          </button>
        )}
      </div>

      {/* Dropdown results */}
      <AnimatePresence>
        {open && results.length > 0 && (
          <motion.div
            ref={dropdownRef}
            id="dict-search-results"
            role="listbox"
            initial={{ opacity: 0, y: -8, scale: 0.97 }}
            animate={{ opacity: 1, y: 0, scale: 1 }}
            exit={{ opacity: 0, y: -8, scale: 0.97 }}
            transition={{ duration: 0.15 }}
            className="absolute top-full mt-2 left-0 right-0 z-50 bg-popover border border-border rounded-2xl shadow-2xl overflow-hidden"
          >
            {results.map((term, i) => (
              <Link
                key={term.id}
                href={`/dictionary/${term.slug}`}
                role="option"
                onClick={() => setOpen(false)}
                className="flex items-start gap-3 px-4 py-3 hover:bg-accent/50 transition-colors border-b border-border last:border-0"
              >
                <div className="min-w-0 flex-1">
                  <div className="flex items-center gap-2">
                    <span className="text-foreground font-semibold text-sm">{term.term}</span>
                    {term.abbreviation && (
                      <span className="text-xs text-muted-foreground font-mono">({term.abbreviation})</span>
                    )}
                  </div>
                  <p className="text-xs text-muted-foreground mt-0.5 line-clamp-1">{term.shortDefinition}</p>
                </div>
                <div className="flex items-center gap-1.5 shrink-0">
                  <span className="text-xs text-muted-foreground">{term.category}</span>
                  <span className={`text-[10px] font-bold px-1.5 py-0.5 rounded border ${DIFFICULTY_COLORS[term.difficulty]}`}>
                    {term.difficulty[0]}
                  </span>
                </div>
              </Link>
            ))}

            <Link
              href={`/dictionary?q=${encodeURIComponent(query)}`}
              onClick={() => setOpen(false)}
              className="flex items-center gap-2 px-4 py-2.5 text-xs text-primary hover:bg-primary/5 transition-colors font-semibold"
            >
              <Search className="w-3.5 h-3.5" />
              See all results for "{query}"
            </Link>
          </motion.div>
        )}

        {/* Empty state */}
        {open && results.length === 0 && !loading && query.trim().length >= 2 && (
          <motion.div
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
            className="absolute top-full mt-2 left-0 right-0 z-50 bg-popover border border-border rounded-2xl shadow-2xl px-4 py-6 text-center"
          >
            <p className="text-muted-foreground text-sm">
              No terms found for <span className="text-foreground font-semibold">"{query}"</span>
            </p>
            <p className="text-text-muted text-xs mt-1">Try a different keyword or browse by category</p>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
