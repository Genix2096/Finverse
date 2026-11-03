"use client";

import { useState, useEffect, useCallback } from "react";
import { useSearchParams, useRouter } from "next/navigation";
import { AlertCircle, RefreshCw } from "lucide-react";
import { Button } from "@/components/ui/Button";
import CommunityHeader from "@/components/community/CommunityHeader";
import CommunitySearch from "@/components/community/CommunitySearch";
import CommunityCategoryTabs from "@/components/community/CommunityCategoryTabs";
import CommunityFilters from "@/components/community/CommunityFilters";
import CommunityFeed from "@/components/community/CommunityFeed";
import CommunityStatsBar from "@/components/community/CommunityStatsBar";
import { getCommunityFeed, getCommunityCategories, getCommunityStats } from "@/lib/community-api";
import type {
  CommunityPostSummary,
  CommunityCategory,
  CommunityStats,
  CommunitySortOption,
} from "@/types/community";

export default function CommunityPage() {
  const searchParams = useSearchParams();
  const router = useRouter();

  const [posts, setPosts] = useState<CommunityPostSummary[]>([]);
  const [categories, setCategories] = useState<CommunityCategory[]>([]);
  const [stats, setStats] = useState<CommunityStats | null>(null);
  const [totalElements, setTotalElements] = useState(0);
  const [hasNextPage, setHasNextPage] = useState(false);
  const [page, setPage] = useState(0);
  const [isLoading, setIsLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const category = searchParams.get("category") ?? "all";
  const search   = searchParams.get("search")   ?? "";
  const sort     = (searchParams.get("sort") ?? "latest") as CommunitySortOption;

  // Load categories + stats once
  useEffect(() => {
    getCommunityCategories().then(setCategories).catch((err) => {
      console.error("Failed to load community categories:", err);
    });
    getCommunityStats().then(setStats).catch((err) => {
      console.error("Failed to load community stats:", err);
    });
  }, []);

  // Load feed when params change
  const loadFeed = useCallback(async (pageNum: number, append = false) => {
    setIsLoading(true);
    setError(null);
    try {
      const data = await getCommunityFeed({
        category: category === "all" ? undefined : category,
        search:   search || undefined,
        sort,
        page:     pageNum,
        size:     20,
      });
      setPosts((prev) => append ? [...prev, ...data.content] : data.content);
      setTotalElements(data.totalElements);
      setHasNextPage(!data.last);
      setPage(pageNum);
    } catch (err: unknown) {
      console.error("Failed to load community feed", err);
      const msg = err instanceof Error ? err.message : "Unable to load discussions at this time.";
      setError(msg);
    } finally {
      setIsLoading(false);
    }
  }, [category, search, sort]);

  useEffect(() => {
    setPosts([]);
    setPage(0);
    loadFeed(0);
  }, [category, search, sort]);

  const handleCategoryChange = (slug: string) => {
    const params = new URLSearchParams(searchParams.toString());
    if (slug === "all") params.delete("category");
    else params.set("category", slug);
    router.push(`/community?${params.toString()}`);
  };

  const handleSortChange = (newSort: CommunitySortOption) => {
    const params = new URLSearchParams(searchParams.toString());
    params.set("sort", newSort);
    router.push(`/community?${params.toString()}`);
  };

  return (
    <div className="space-y-8">
      <CommunityHeader />

      {/* Search */}
      <CommunitySearch defaultValue={search} className="mb-6" />

      <div className="flex flex-col lg:flex-row gap-8">
            {/* Main feed column */}
            <div className="flex-1 min-w-0">
              {/* Category tabs */}
              <CommunityCategoryTabs
                categories={categories}
                selected={category}
                onSelect={handleCategoryChange}
              />

              {/* Sort filters */}
              <div className="mt-4 mb-5">
                <CommunityFilters activeSort={sort} onSortChange={handleSortChange} />
              </div>

              {/* Feed or Error State */}
              {error ? (
                <div className="rounded-2xl border border-border bg-card p-8 sm:p-10 text-center space-y-4 shadow-sm">
                  <div className="h-12 w-12 rounded-2xl bg-destructive/10 text-destructive flex items-center justify-center mx-auto">
                    <AlertCircle size={24} />
                  </div>
                  <div>
                    <h3 className="text-base font-bold text-foreground">Discussions Unavailable</h3>
                    <p className="text-xs text-muted-foreground mt-1 max-w-sm mx-auto leading-relaxed">
                      {error}
                    </p>
                  </div>
                  <Button
                    variant="outline"
                    size="sm"
                    onClick={() => loadFeed(0)}
                    leftIcon={<RefreshCw size={14} />}
                    className="mt-2"
                  >
                    Try Again
                  </Button>
                </div>
              ) : (
                <CommunityFeed
                  posts={posts}
                  isLoading={isLoading}
                  hasNextPage={hasNextPage}
                  onLoadMore={() => loadFeed(page + 1, true)}
                  totalElements={totalElements}
                />
              )}
            </div>

            {/* Sidebar */}
            <aside className="w-full lg:w-72 shrink-0 flex flex-col gap-5">
              {/* Stats */}
              {stats && <CommunityStatsBar stats={stats} />}

              {/* Category list */}
              <div className="rounded-2xl border border-border bg-card p-5 shadow-sm">
                <h3 className="text-sm font-bold text-foreground mb-3">Categories</h3>
                <ul className="flex flex-col gap-1">
                  {categories.map((cat) => (
                    <li key={cat.id}>
                      <button
                        onClick={() => handleCategoryChange(cat.slug)}
                        className="flex w-full items-center justify-between rounded-xl px-2.5 py-2 text-xs sm:text-sm text-muted-foreground hover:bg-secondary hover:text-foreground transition-all cursor-pointer"
                      >
                        <span className="flex items-center gap-2">
                          <span>{cat.icon}</span>
                          <span>{cat.name}</span>
                        </span>
                      </button>
                    </li>
                  ))}
                </ul>
              </div>
            </aside>
          </div>
        </div>
  );
}
