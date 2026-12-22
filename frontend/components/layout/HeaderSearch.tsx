"use client";

import { useCallback, useEffect, useRef, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { Search, X } from "lucide-react";
import { searchDictionary } from "@/lib/dictionary-api";
import { searchLessons } from "@/lib/learn-api";
import { cn } from "@/lib/utils";

interface Result {
  id: string;
  href: string;
  title: string;
  detail: string;
}

interface Results {
  lessons: Result[];
  terms: Result[];
  /** Set when one of the two searches, or both, could not be reached */
  error: string | null;
}

const MIN_LENGTH = 2;
const MAX_PER_GROUP = 5;
const TYPING_PAUSE_MS = 200;

async function search(query: string): Promise<Results> {
  const [lessons, terms] = await Promise.allSettled([searchLessons(query), searchDictionary(query)]);
  const lessonsFailed = lessons.status === "rejected";
  const termsFailed = terms.status === "rejected";

  let error: string | null = null;
  if (lessonsFailed && termsFailed) error = "Search isn't available right now. Please try again in a moment.";
  else if (lessonsFailed) error = "Lessons couldn't be searched just now.";
  else if (termsFailed) error = "The dictionary couldn't be searched just now.";

  return {
    lessons: lessonsFailed
      ? []
      : lessons.value.slice(0, MAX_PER_GROUP).map((l) => ({
          id: `search-lesson-${l.id}`,
          href: `/learn/${l.categorySlug}/${l.slug}`,
          title: l.title,
          detail: l.categoryName,
        })),
    terms: termsFailed
      ? []
      : terms.value.results.slice(0, MAX_PER_GROUP).map((t) => ({
          id: `search-term-${t.id}`,
          href: `/dictionary/${t.slug}`,
          title: t.abbreviation ? `${t.term} (${t.abbreviation})` : t.term,
          detail: t.shortDefinition,
        })),
    error,
  };
}

function isTyping(target: EventTarget | null): boolean {
  return (
    target instanceof HTMLElement &&
    (target.isContentEditable || /^(INPUT|TEXTAREA|SELECT)$/.test(target.tagName))
  );
}

/** Header search over lessons and dictionary terms. Opens with a click, "/" or Ctrl/Cmd+K */
export function HeaderSearch() {
  const router = useRouter();
  const [open, setOpen] = useState(false);
  const [query, setQuery] = useState("");
  const [results, setResults] = useState<Results | null>(null);
  const [showResults, setShowResults] = useState(true);
  const [active, setActive] = useState(0);

  const root = useRef<HTMLDivElement>(null);
  const trigger = useRef<HTMLButtonElement>(null);
  const input = useRef<HTMLInputElement>(null);
  const cameFrom = useRef<HTMLElement | null>(null);

  const trimmed = query.trim();
  const options = results ? [...results.lessons, ...results.terms] : [];
  const panelOpen = open && showResults && trimmed.length >= MIN_LENGTH;

  const expand = useCallback(() => {
    if (document.activeElement !== input.current) {
      cameFrom.current = document.activeElement as HTMLElement | null;
    }
    setOpen(true);
    setShowResults(true);
    input.current?.focus();
  }, []);

  const collapse = useCallback((returnFocus: boolean) => {
    setOpen(false);
    setQuery("");
    setResults(null);
    if (!returnFocus) return;
    const previous = cameFrom.current;
    const target = previous?.isConnected && previous !== document.body ? previous : trigger.current;
    target?.focus();
  }, []);

  // The field can only take focus once it is no longer inert
  useEffect(() => {
    if (open) input.current?.focus();
  }, [open]);

  useEffect(() => {
    function onKeyDown(e: KeyboardEvent) {
      const isShortcut = (e.ctrlKey || e.metaKey) && !e.shiftKey && !e.altKey && e.key.toLowerCase() === "k";
      const isSlash = e.key === "/" && !e.ctrlKey && !e.metaKey && !e.altKey && !isTyping(e.target);
      if (!isShortcut && !isSlash) return;
      if (document.querySelector('[aria-modal="true"]')) return;
      e.preventDefault();
      expand();
    }
    document.addEventListener("keydown", onKeyDown);
    return () => document.removeEventListener("keydown", onKeyDown);
  }, [expand]);

  // A click elsewhere closes an empty search, and only hides the results of a filled one
  useEffect(() => {
    if (!open) return;
    function onPointerDown(e: PointerEvent) {
      if (root.current?.contains(e.target as Node)) return;
      if (query === "") collapse(false);
      else setShowResults(false);
    }
    document.addEventListener("pointerdown", onPointerDown);
    return () => document.removeEventListener("pointerdown", onPointerDown);
  }, [open, query, collapse]);

  useEffect(() => {
    if (trimmed.length < MIN_LENGTH) return;
    let current = true;
    const timer = setTimeout(async () => {
      const found = await search(trimmed);
      if (!current) return;
      setResults(found);
      setActive(0);
    }, TYPING_PAUSE_MS);
    return () => {
      current = false;
      clearTimeout(timer);
    };
  }, [trimmed]);

  function moveTo(index: number) {
    const next = (index + options.length) % options.length;
    setActive(next);
    document.getElementById(options[next].id)?.scrollIntoView({ block: "nearest" });
  }

  function onInputKeyDown(e: React.KeyboardEvent) {
    if (e.key === "Escape") {
      e.preventDefault();
      e.stopPropagation();
      collapse(true);
      return;
    }
    if (options.length === 0) return;
    if (e.key === "ArrowDown" || e.key === "ArrowUp") {
      e.preventDefault();
      if (!panelOpen) setShowResults(true);
      else moveTo(active + (e.key === "ArrowDown" ? 1 : -1));
    } else if (e.key === "Enter" && panelOpen && !e.nativeEvent.isComposing) {
      e.preventDefault();
      const href = options[active].href;
      collapse(false);
      router.push(href);
    }
  }

  function status(): string {
    if (!panelOpen) return "";
    if (!results) return "Searching…";
    if (options.length === 0) return results.error ?? `Nothing found for "${trimmed}".`;
    return `${options.length} ${options.length === 1 ? "result" : "results"}`;
  }

  const groups = results
    ? [
        { label: "Lessons", items: results.lessons },
        { label: "Dictionary", items: results.terms },
      ].filter((g) => g.items.length > 0)
    : [];

  return (
    <div
      ref={root}
      className="sm:relative"
      onBlur={(e) => {
        // Tabbing away; clicks elsewhere are handled above
        if (e.relatedTarget && !e.currentTarget.contains(e.relatedTarget)) collapse(false);
      }}
    >
      <button
        ref={trigger}
        type="button"
        onClick={expand}
        tabIndex={open ? -1 : 0}
        aria-label="Search lessons and dictionary"
        aria-expanded={open}
        aria-keyshortcuts="/ Control+K Meta+K"
        className="flex h-10 w-10 cursor-pointer items-center justify-center gap-2 rounded-lg border border-border bg-card text-sm text-muted-foreground hover:border-border-strong hover:text-foreground md:w-44 md:justify-start md:px-3"
      >
        <Search size={16} aria-hidden="true" className="shrink-0" />
        <span className="hidden flex-1 text-left md:inline">Search</span>
        <kbd className="hidden rounded bg-secondary px-1.5 py-0.5 font-mono text-xs md:inline">/</kbd>
      </button>

      {/* Grows from the button. On phones it takes over the whole header */}
      <div
        inert={!open}
        className={cn(
          "absolute right-0 top-0 z-50 flex h-full items-center bg-background transition-[width,opacity] duration-250 ease-out motion-reduce:transition-none sm:h-10 sm:bg-transparent",
          open ? "w-full px-4 opacity-100 sm:w-96 sm:px-0" : "pointer-events-none w-10 opacity-0 md:w-44"
        )}
      >
        <div className="flex h-10 w-full items-center gap-2 overflow-hidden rounded-lg border border-border-strong bg-card pl-3 pr-1 focus-within:outline-2 focus-within:outline-offset-2 focus-within:outline-ring">
          <Search size={16} aria-hidden="true" className="shrink-0 text-muted-foreground" />
          <input
            ref={input}
            type="text"
            role="combobox"
            aria-label="Search lessons and dictionary"
            aria-autocomplete="list"
            aria-expanded={panelOpen && options.length > 0}
            aria-controls="header-search-results"
            aria-activedescendant={panelOpen ? options[active]?.id : undefined}
            autoComplete="off"
            spellCheck={false}
            placeholder="Search lessons and terms"
            value={query}
            onChange={(e) => {
              setQuery(e.target.value);
              setShowResults(true);
              if (e.target.value.trim().length < MIN_LENGTH) setResults(null);
            }}
            onFocus={() => setShowResults(true)}
            onKeyDown={onInputKeyDown}
            className="h-full min-w-0 flex-1 bg-transparent text-base text-foreground outline-none placeholder:text-muted-foreground sm:text-sm"
          />
          <button
            type="button"
            onClick={() => collapse(true)}
            aria-label="Close search"
            className="flex h-8 w-8 shrink-0 cursor-pointer items-center justify-center rounded-md text-muted-foreground hover:bg-secondary hover:text-foreground"
          >
            <X size={16} aria-hidden="true" />
          </button>
        </div>

        {panelOpen && (
          <div className="absolute inset-x-4 top-full mt-1 max-h-[min(28rem,70vh)] overflow-y-auto rounded-xl border border-border bg-popover p-2 text-popover-foreground shadow-popover sm:inset-x-0 sm:mt-2">
            <div id="header-search-results" role="listbox" aria-label="Search results">
              {groups.map((group) => (
                <div key={group.label} role="group" aria-label={group.label} className="mb-1">
                  <p aria-hidden="true" className="px-3 py-1.5 text-xs font-medium text-muted-foreground">
                    {group.label}
                  </p>
                  {group.items.map((item) => {
                    const index = options.indexOf(item);
                    return (
                      <Link
                        key={item.id}
                        id={item.id}
                        href={item.href}
                        role="option"
                        aria-selected={index === active}
                        tabIndex={-1}
                        onPointerMove={() => setActive(index)}
                        onClick={() => collapse(false)}
                        className={cn(
                          "block rounded-lg px-3 py-2",
                          index === active && "bg-primary-tint text-primary-tint-foreground"
                        )}
                      >
                        <span className="block truncate text-sm font-medium">{item.title}</span>
                        <span
                          className={cn("block truncate text-xs", index !== active && "text-muted-foreground")}
                        >
                          {item.detail}
                        </span>
                      </Link>
                    );
                  })}
                </div>
              ))}
            </div>
            {options.length > 0 && results?.error && (
              <p className="px-3 py-2 text-xs text-muted-foreground">{results.error}</p>
            )}
            {options.length === 0 && (
              <p className="px-3 py-4 text-sm text-muted-foreground">{status()}</p>
            )}
          </div>
        )}
        <span role="status" className="sr-only">
          {status()}
        </span>
      </div>
    </div>
  );
}
