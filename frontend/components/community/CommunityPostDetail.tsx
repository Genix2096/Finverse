"use client";

import { useState } from "react";
import Link from "next/link";
import { motion } from "framer-motion";
import {
  ChevronRight, Eye, Flag, Lock, Pin, Share2, CheckCircle2
} from "lucide-react";
import { formatDistanceToNow } from "date-fns";
import type { CommunityPostDetail, CommunityReply } from "@/types/community";
import { markPostSolved } from "@/lib/community-api";
import SolvedBadge from "./SolvedBadge";
import LikeButton from "./LikeButton";
import CommunityBookmarkButton from "./CommunityBookmarkButton";
import RelatedLessonCard from "./RelatedLessonCard";
import ReplyList from "./ReplyList";
import ReportDialog from "./ReportDialog";
import { readableColor } from "@/lib/utils";

interface CommunityPostDetailProps {
  post: CommunityPostDetail;
  replies: CommunityReply[];
  totalReplies: number;
  isLoadingReplies?: boolean;
}

export default function CommunityPostDetail({
  post: initialPost,
  replies,
  totalReplies,
  isLoadingReplies,
}: CommunityPostDetailProps) {
  const [post, setPost] = useState(initialPost);
  const [showReport, setShowReport] = useState(false);
  const [copySuccess, setCopySuccess] = useState(false);

  const handleCopyLink = () => {
    navigator.clipboard.writeText(window.location.href);
    setCopySuccess(true);
    setTimeout(() => setCopySuccess(false), 2000);
  };

  const handleMarkSolved = async () => {
    try {
      const updated = await markPostSolved(post.id);
      setPost(updated);
    } catch (err) {
      console.error("Mark solved failed", err);
    }
  };

  return (
    <div className="max-w-4xl mx-auto">
      {/* Breadcrumb */}
      <nav aria-label="Breadcrumb" className="flex items-center gap-1.5 text-xs text-muted-foreground mb-6">
        <Link href="/community" className="hover:text-foreground transition-colors">Community</Link>
        <ChevronRight size={12} />
        <Link
          href={`/community?category=${post.category.slug}`}
          className="hover:text-foreground transition-colors"
        >
          {post.category.name}
        </Link>
        <ChevronRight size={12} />
        <span className="text-foreground font-medium truncate max-w-[200px]">{post.title}</span>
      </nav>

      {/* Post */}
      <motion.div
        initial={{ opacity: 0, y: 12 }}
        animate={{ opacity: 1, y: 0 }}
        className="rounded-2xl border border-border bg-card p-6 md:p-8 mb-6"
      >
        {/* Status badges */}
        <div className="flex flex-wrap items-center gap-2 mb-4">
          {post.pinned && (
            <span className="flex items-center gap-1 rounded-md bg-amber-500/10 border border-amber-500/20 px-2 py-0.5 text-[10px] font-semibold text-amber-800 dark:text-amber-400 uppercase tracking-wide">
              <Pin size={10} /> Pinned
            </span>
          )}
          {post.locked && (
            <span className="flex items-center gap-1 rounded-md bg-destructive/10 border border-destructive/20 px-2 py-0.5 text-[10px] font-semibold text-destructive uppercase tracking-wide">
              <Lock size={10} /> Locked
            </span>
          )}
          {post.solved && <SolvedBadge />}
          <span
            className="rounded-md px-2 py-0.5 text-[10px] font-semibold uppercase tracking-wide"
            style={{
              backgroundColor: post.category.color + "18",
              color: readableColor(post.category.color),
              border: `1px solid ${post.category.color}30`,
            }}
          >
            {post.category.icon} {post.category.name}
          </span>
        </div>

        {/* Title */}
        <h1 className="text-2xl md:text-3xl font-bold text-foreground leading-snug mb-4">
          {post.title}
        </h1>

        {/* Author row */}
        <div className="flex items-center gap-3 mb-6">
          <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full bg-primary/10 border border-primary/20 text-sm font-bold text-primary">
            {post.author.firstName.charAt(0)}
          </div>
          <div>
            <p className="text-sm font-medium text-foreground">{post.author.displayName}</p>
            <p className="text-xs text-muted-foreground">
              Level {post.author.level} ·{" "}
              {formatDistanceToNow(new Date(post.createdAt), { addSuffix: true })}
            </p>
          </div>
          <div className="ml-auto flex items-center gap-1.5 text-xs text-muted-foreground">
            <Eye size={13} /> {post.viewCount} views
          </div>
        </div>

        {/* Content */}
        <div className="prose dark:prose-invert prose-sm max-w-none text-foreground leading-relaxed mb-6 whitespace-pre-wrap">
          {post.content}
        </div>

        {/* Related Lesson */}
        {post.relatedLessonTitle && post.relatedLessonSlug && (
          <div className="mb-6">
            <RelatedLessonCard
              title={post.relatedLessonTitle}
              slug={post.relatedLessonSlug}
              categorySlug={post.relatedLessonCategorySlug}
              description={post.relatedLessonDescription}
            />
          </div>
        )}

        {/* Action bar */}
        <div className="flex items-center flex-wrap gap-3 pt-4 border-t border-border">
          <LikeButton
            postId={post.id}
            liked={post.likedByCurrentUser}
            count={post.likeCount}
            size="md"
          />

          <CommunityBookmarkButton
            postId={post.id}
            bookmarked={post.bookmarkedByCurrentUser}
            size="md"
          />

          <button
            onClick={handleCopyLink}
            className="flex items-center gap-1.5 rounded-lg px-2.5 py-1.5 text-sm text-muted-foreground hover:text-foreground transition-colors"
            aria-label="Copy link to this discussion"
          >
            <Share2 size={15} />
            {copySuccess ? "Copied!" : "Share"}
          </button>

          {post.ownedByCurrentUser && !post.solved && (
            <button
              onClick={handleMarkSolved}
              className="flex items-center gap-1.5 rounded-lg border border-positive/30 px-2.5 py-1.5 text-xs font-medium text-positive hover:bg-positive/10 transition-all"
            >
              <CheckCircle2 size={14} />
              Mark Solved
            </button>
          )}

          <button
            onClick={() => setShowReport(true)}
            className="ml-auto flex items-center gap-1.5 rounded-lg px-2.5 py-1.5 text-sm text-muted-foreground hover:text-destructive transition-colors"
            aria-label="Report this post"
          >
            <Flag size={14} />
          </button>
        </div>
      </motion.div>

      {/* Reply list */}
      <ReplyList
        postId={post.id}
        replies={replies}
        totalReplies={totalReplies}
        isLocked={post.locked}
        isPostOwner={post.ownedByCurrentUser}
        isLoading={isLoadingReplies}
      />

      {showReport && (
        <ReportDialog postId={post.id} onClose={() => setShowReport(false)} />
      )}
    </div>
  );
}
