"use client";

import { useState, useEffect, use } from "react";
import { notFound } from "next/navigation";
import CommunityPostDetail from "@/components/community/CommunityPostDetail";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";
import { CommunityPostDetailSkeleton } from "@/components/community/CommunitySkeleton";
import { getPostBySlug, getReplies } from "@/lib/community-api";
import type { CommunityPostDetail as PostDetailType, CommunityReply } from "@/types/community";

interface Props {
  params: Promise<{ slug: string }>;
}

export default function CommunityPostDetailPage({ params }: Props) {
  const { slug } = use(params);

  const [post, setPost] = useState<PostDetailType | null>(null);
  const [replies, setReplies] = useState<CommunityReply[]>([]);
  const [isLoadingPost, setIsLoadingPost] = useState(true);
  const [isLoadingReplies, setIsLoadingReplies] = useState(false);
  const [notFoundError, setNotFoundError] = useState(false);

  useEffect(() => {
    let cancelled = false;
    setIsLoadingPost(true);

    getPostBySlug(slug)
      .then(async (p) => {
        if (cancelled) return;
        setPost(p);
        setIsLoadingPost(false);

        // Load replies with the post ID
        setIsLoadingReplies(true);
        try {
          const repliesData = await getReplies(p.id, 0, 50);
          if (!cancelled) {
            setReplies(repliesData.content);
          }
        } catch (err) {
          console.error("Failed to load replies", err);
        } finally {
          if (!cancelled) setIsLoadingReplies(false);
        }
      })
      .catch(() => {
        if (!cancelled) {
          setNotFoundError(true);
          setIsLoadingPost(false);
        }
      });

    return () => { cancelled = true; };
  }, [slug]);

  if (notFoundError) {
    notFound();
  }

  return (
    <div className="w-full max-w-5xl mx-auto px-4 md:px-8 py-6">
      <SkeletonSwap loading={isLoadingPost} skeleton={<CommunityPostDetailSkeleton />}>
        {() => post ? (
        <CommunityPostDetail
          post={post}
          replies={replies}
          totalReplies={post.replyCount}
          isLoadingReplies={isLoadingReplies}
        />
      ) : null}
      </SkeletonSwap>
    </div>
  );
}
