"use client";

import { useState, useEffect } from "react";
import { useRouter } from "next/navigation";
import { motion } from "framer-motion";
import { Bookmark } from "lucide-react";
import CommunityPostCard from "@/components/community/CommunityPostCard";
import EmptyCommunityState from "@/components/community/EmptyCommunityState";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";
import { CommunityFeedSkeleton } from "@/components/community/CommunitySkeleton";
import { getCommunityBookmarks } from "@/lib/community-api";
import type { CommunityPostSummary } from "@/types/community";
import { useAuth } from "@/context/AuthContext";

export default function CommunityBookmarksPage() {
  const { isAuthenticated, isLoading: authLoading } = useAuth();
  const router = useRouter();
  const [posts, setPosts] = useState<CommunityPostSummary[]>([]);
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    if (!authLoading && !isAuthenticated) {
      router.replace("/login?redirect=/community/bookmarks");
    }
  }, [isAuthenticated, authLoading, router]);

  useEffect(() => {
    if (!isAuthenticated) return;
    getCommunityBookmarks()
      .then(setPosts)
      .catch(console.error)
      .finally(() => setIsLoading(false));
  }, [isAuthenticated]);

  const handleBookmarkToggle = (postId: string, bookmarked: boolean) => {
    if (!bookmarked) {
      setPosts((prev) => prev.filter((p) => p.id !== postId));
    }
  };

  if (authLoading) return null;

  return (
    <div className="w-full max-w-4xl mx-auto px-4 md:px-8 py-6">
      {/* Header */}
      <motion.div
        initial={{ opacity: 0, y: 12 }}
        animate={{ opacity: 1, y: 0 }}
        className="mb-8 flex items-center gap-3"
      >
        <div className="flex h-9 w-9 items-center justify-center rounded-xl bg-primary/10 border border-primary/20">
          <Bookmark size={18} className="text-primary" />
        </div>
        <div>
          <h1 className="text-2xl font-semibold text-foreground">Bookmarked Discussions</h1>
          <p className="text-sm text-muted-foreground mt-0.5">
            {posts.length} saved discussion{posts.length !== 1 ? "s" : ""}
          </p>
        </div>
      </motion.div>

      <SkeletonSwap loading={isLoading} skeleton={<CommunityFeedSkeleton />}>
        {() => posts.length === 0 ? (
        <EmptyCommunityState message="You haven't bookmarked any discussions yet. Browse the community and save what's useful!" />
      ) : (
        <div className="flex flex-col gap-3">
          {posts.map((post, i) => (
            <CommunityPostCard
              key={post.id}
              post={post}
              index={i}
              onBookmarkToggle={handleBookmarkToggle}
            />
          ))}
        </div>
      )}
      </SkeletonSwap>
    </div>
  );
}
