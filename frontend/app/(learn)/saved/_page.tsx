"use client";

import { useCallback, useEffect, useState } from "react";
import Link from "next/link";
import { Bookmark, ChevronRight, X } from "lucide-react";
import { Button, ButtonLink } from "@/components/ui/Button";
import { Notice } from "@/components/ui/Notice";
import { Skeleton } from "@/components/ui/Skeleton";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";
import { getDictionaryBookmarks, removeDictionaryBookmark } from "@/lib/dictionary-api";
import { getBookmarks, removeBookmark } from "@/lib/learn-api";
import { newsApi } from "@/lib/news-api";
import { setNewsSaved } from "@/lib/saved-news";
import { cn, sentenceCase } from "@/lib/utils";
import { getCategoryMeta } from "@/types/news";

type Tab = "lessons" | "news" | "terms";

interface SavedItem {
  id: string;
  href: string;
  title: string;
  detail: string;
  remove: () => Promise<void>;
}

const TABS: Record<Tab, { label: string; empty: string; browse: string; href: string }> = {
  lessons: {
    label: "Lessons",
    empty: "Press Bookmark on a lesson to find it here again.",
    browse: "Browse lessons",
    href: "/learn",
  },
  news: {
    label: "News",
    empty: "Press the bookmark sign on an article to find it here again.",
    browse: "Read the news",
    href: "/news",
  },
  terms: {
    label: "Dictionary terms",
    empty: "Press the bookmark sign on a term to find it here again.",
    browse: "Open the dictionary",
    href: "/dictionary",
  },
};

async function loadSaved(): Promise<Record<Tab, SavedItem[]>> {
  const [lessons, news, terms] = await Promise.all([
    getBookmarks(),
    newsApi.getBookmarks(),
    getDictionaryBookmarks(),
  ]);

  return {
    lessons: lessons.map(({ id, lesson }) => ({
      id,
      href: `/learn/${lesson.categorySlug}/${lesson.slug}`,
      title: lesson.title,
      detail: `${lesson.categoryName} · ${lesson.estimatedReadingTime} min read`,
      remove: () => removeBookmark(lesson.id),
    })),
    news: news.data.map((article) => ({
      id: article.id,
      href: `/news/${article.articleSlug}`,
      title: article.articleTitle,
      detail: `${article.sourceName} · ${getCategoryMeta(article.category).label}`,
      remove: () => setNewsSaved(article.articleId, false),
    })),
    terms: terms.map((term) => ({
      id: term.id,
      href: `/dictionary/${term.termSlug}`,
      title: term.termName,
      detail: `${term.category} · ${sentenceCase(term.difficulty)}`,
      remove: () => removeDictionaryBookmark(term.termId),
    })),
  };
}

export default function SavedPage() {
  const [saved, setSaved] = useState<Record<Tab, SavedItem[]> | null>(null);
  const [loading, setLoading] = useState(true);
  const [tab, setTab] = useState<Tab>("lessons");
  const [removingId, setRemovingId] = useState<string | null>(null);
  const [error, setError] = useState("");

  const load = useCallback(async () => {
    setLoading(true);
    // Without a login, the session-expired listener opens the login page
    setSaved(await loadSaved().catch(() => null));
    setLoading(false);
  }, []);

  useEffect(() => {
    void load();
  }, [load]);

  const handleRemove = async (item: SavedItem) => {
    setRemovingId(item.id);
    setError("");
    try {
      await item.remove();
      setSaved((s) => s && { ...s, [tab]: s[tab].filter((other) => other.id !== item.id) });
    } catch {
      setError(`"${item.title}" couldn't be removed. Please try again in a moment.`);
    } finally {
      setRemovingId(null);
    }
  };

  return (
    <div className="space-y-6 sm:space-y-8">
      <div className="rounded-2xl border border-border bg-card p-6 sm:p-8">
        <div className="mb-3 inline-flex items-center gap-2 rounded-full border border-border bg-secondary px-3 py-1 text-xs font-semibold text-positive">
          <Bookmark size={13} />
          <span>Your library</span>
        </div>
        <h1 className="text-2xl font-semibold text-foreground sm:text-3xl lg:text-4xl">Saved</h1>
        <p className="mt-1.5 text-xs leading-relaxed text-muted-foreground sm:text-sm">
          The lessons, news and dictionary terms you have saved. Saved discussions are{" "}
          <Link href="/community/bookmarks" className="font-semibold text-primary hover:underline">
            in the community
          </Link>
          .
        </p>
      </div>

      <SkeletonSwap loading={loading} skeleton={<ListSkeleton />}>
        {() =>
          saved ? (
            <div className="space-y-6">
              <div className="flex flex-wrap gap-2">
                {(Object.keys(TABS) as Tab[]).map((t) => (
                  <button
                    key={t}
                    aria-pressed={tab === t}
                    onClick={() => {
                      setTab(t);
                      setError("");
                    }}
                    className={cn(
                      "cursor-pointer whitespace-nowrap rounded-xl border px-3 py-2 text-xs font-semibold transition-all sm:px-4 sm:text-sm",
                      tab === t
                        ? "border-primary bg-primary-tint text-primary-tint-foreground"
                        : "border-border bg-card text-muted-foreground hover:bg-secondary/60 hover:text-foreground"
                    )}
                  >
                    {TABS[t].label} ({saved[t].length})
                  </button>
                ))}
              </div>

              {error && (
                <p role="alert" className="text-sm text-destructive">
                  {error}
                </p>
              )}

              {saved[tab].length > 0 ? (
                <ul className="space-y-2.5">
                  {saved[tab].map((item) => (
                    <li
                      key={item.id}
                      className="flex items-center gap-2 rounded-xl border border-border bg-card pr-3 transition-colors hover:border-primary/30"
                    >
                      <Link href={item.href} className="flex min-w-0 flex-1 items-center gap-3 p-4">
                        <span className="min-w-0 flex-1">
                          <span className="block font-semibold text-foreground">{item.title}</span>
                          <span className="mt-0.5 block text-xs text-muted-foreground">{item.detail}</span>
                        </span>
                        <ChevronRight size={16} className="shrink-0 text-muted-foreground" />
                      </Link>
                      <button
                        onClick={() => handleRemove(item)}
                        disabled={removingId !== null}
                        aria-label={`Remove "${item.title}" from saved`}
                        title="Remove"
                        className="cursor-pointer rounded-lg p-2 text-muted-foreground transition-colors hover:bg-secondary hover:text-destructive disabled:opacity-50"
                      >
                        <X size={16} />
                      </button>
                    </li>
                  ))}
                </ul>
              ) : (
                <Notice
                  title="Nothing saved here yet"
                  action={<ButtonLink href={TABS[tab].href}>{TABS[tab].browse}</ButtonLink>}
                >
                  {TABS[tab].empty}
                </Notice>
              )}
            </div>
          ) : (
            <Notice title="Your saved items didn't load" action={<Button onClick={load}>Try again</Button>}>
              Please try again in a moment.
            </Notice>
          )
        }
      </SkeletonSwap>
    </div>
  );
}

function ListSkeleton() {
  return (
    <div className="space-y-6">
      <div className="flex flex-wrap gap-2">
        {["w-28", "w-24", "w-40"].map((width) => (
          <Skeleton key={width} className={cn("h-[38px] rounded-xl", width)} />
        ))}
      </div>
      <div className="space-y-2.5">
        {Array.from({ length: 4 }, (_, i) => (
          <Skeleton key={i} className="h-[74px] rounded-xl" />
        ))}
      </div>
    </div>
  );
}
