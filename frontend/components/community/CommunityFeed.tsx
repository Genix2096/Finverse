"use client";

import { useState, useCallback } from "react";
import { AnimatePresence, motion } from "framer-motion";
import CommunityPostCard from "./CommunityPostCard";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";
import CommunitySkeleton from "./CommunitySkeleton";
import EmptyCommunityState from "./EmptyCommunityState";
import type { CommunityPostSummary } from "@/types/community";
import { formatNumber } from "@/lib/utils";

interface CommunityFeedProps {
  posts: CommunityPostSummary[];
  isLoading: boolean;
  hasNextPage: boolean;
  onLoadMore: () => void;
  totalElements?: number;
}

export default function CommunityFeed({
  posts,
  isLoading,
  hasNextPage,
  onLoadMore,
  totalElements,
}: CommunityFeedProps) {
  const [optimisticPosts, setOptimisticPosts] = useState<CommunityPostSummary[]>(posts);

  // Sync when parent props change
  if (JSON.stringify(posts) !== JSON.stringify(optimisticPosts) && !isLoading) {
    setOptimisticPosts(posts);
  }

  const handleLikeToggle = useCallback((postId: string, liked: boolean) => {
    setOptimisticPosts((prev) =>
      prev.map((p) =>
        p.id === postId
          ? { ...p, likedByCurrentUser: liked, likeCount: liked ? p.likeCount + 1 : p.likeCount - 1 }
          : p
      )
    );
  }, []);

  const handleBookmarkToggle = useCallback((postId: string, bookmarked: boolean) => {
    setOptimisticPosts((prev) =>
      prev.map((p) =>
        p.id === postId ? { ...p, bookmarkedByCurrentUser: bookmarked } : p
      )
    );
  }, []);

  return (
    <SkeletonSwap loading={isLoading && posts.length === 0} skeleton={<CommunitySkeleton />}>
      {renderPosts}
    </SkeletonSwap>
  );

  function renderPosts() {
    if (posts.length === 0) {
      return <EmptyCommunityState />;
    }

    return (
      <div>
        {totalElements != null && (
          <p className="text-xs text-muted-foreground mb-4">
            {formatNumber(totalElements)} discussion{totalElements !== 1 ? "s" : ""}
          </p>
        )}

        <div className="flex flex-col gap-3">
          <AnimatePresence mode="popLayout">
            {optimisticPosts.map((post, i) => (
              <CommunityPostCard
                key={post.id}
                post={post}
                index={i}
                onLikeToggle={handleLikeToggle}
                onBookmarkToggle={handleBookmarkToggle}
              />
            ))}
          </AnimatePresence>
        </div>

        {/* Load More */}
        {hasNextPage && (
          <div className="mt-6 flex justify-center">
            <motion.button
              onClick={onLoadMore}
              disabled={isLoading}
              className="rounded-xl border border-border bg-card px-6 py-2.5 text-sm text-muted-foreground hover:bg-secondary hover:text-foreground transition-all disabled:opacity-50"
            >
              {isLoading ? "Loading…" : "Load more discussions"}
            </motion.button>
          </div>
        )}
      </div>
    );
  }
}
