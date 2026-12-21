"use client";

import Link from "next/link";
import { motion } from "framer-motion";
import {
  MessageSquare, Heart, Eye, CheckCircle2, Pin,
  Lock, BookOpen, Clock, Bookmark
} from "lucide-react";
import { formatDistanceToNow } from "date-fns";
import { cn, readableColor } from "@/lib/utils";
import type { CommunityPostSummary } from "@/types/community";
import SolvedBadge from "./SolvedBadge";
import LikeButton from "./LikeButton";
import CommunityBookmarkButton from "./CommunityBookmarkButton";

interface CommunityPostCardProps {
  post: CommunityPostSummary;
  index?: number;
  onLikeToggle?: (postId: string, liked: boolean) => void;
  onBookmarkToggle?: (postId: string, bookmarked: boolean) => void;
}

export default function CommunityPostCard({
  post,
  index = 0,
  onLikeToggle,
  onBookmarkToggle,
}: CommunityPostCardProps) {
  return (
    <motion.article
      initial={{ opacity: 0, y: 12 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: index * 0.04 }}
      className="group relative rounded-2xl border border-border bg-card p-5 transition-all duration-300 hover:border-primary/30 hover:shadow-[0_0_24px_rgba(255,107,53,0.06)]"
    >
      {/* Pinned / Solved badges */}
      <div className="flex items-center gap-2 mb-3 flex-wrap">
        {post.pinned && (
          <span className="flex items-center gap-1 rounded-md bg-amber-500/10 border border-amber-500/20 px-2 py-0.5 text-[10px] font-semibold text-amber-800 dark:text-amber-400 uppercase tracking-wide">
            <Pin size={10} />
            Pinned
          </span>
        )}
        {post.locked && (
          <span className="flex items-center gap-1 rounded-md bg-destructive/10 border border-destructive/20 px-2 py-0.5 text-[10px] font-semibold text-destructive uppercase tracking-wide">
            <Lock size={10} />
            Locked
          </span>
        )}
        {post.solved && <SolvedBadge size="sm" />}

        {/* Category */}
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
      <Link
        href={`/community/${post.slug}`}
        className="block group-hover:text-primary transition-colors duration-200"
      >
        <h2 className="text-foreground font-semibold text-base leading-snug line-clamp-2 mb-2 transition-colors">
          {post.title}
        </h2>
      </Link>

      {/* Preview */}
      <p className="text-muted-foreground text-sm line-clamp-2 mb-4 leading-relaxed">
        {post.contentPreview}
      </p>

      {/* Related Lesson */}
      {post.relatedLessonTitle && (
        <div className="mb-3 flex items-center gap-2 rounded-lg border border-primary/20 bg-primary/5 px-3 py-1.5">
          <BookOpen size={13} className="text-primary shrink-0" />
          <span className="text-xs text-primary truncate">
            Related: {post.relatedLessonTitle}
          </span>
        </div>
      )}

      {/* Footer */}
      <div className="flex items-center justify-between flex-wrap gap-3">
        {/* Author + time */}
        <div className="flex items-center gap-2">
          <div className="flex h-7 w-7 shrink-0 items-center justify-center rounded-full bg-primary/10 border border-primary/20 text-xs font-bold text-primary">
            {post.author.firstName.charAt(0)}
          </div>
          <span className="text-xs text-muted-foreground">
            {post.author.displayName}
          </span>
          <span className="text-muted-foreground/60">·</span>
          <span className="flex items-center gap-1 text-xs text-muted-foreground">
            <Clock size={11} />
            {formatDistanceToNow(new Date(post.createdAt), { addSuffix: true })}
          </span>
        </div>

        {/* Stats */}
        <div className="flex items-center gap-3">
          <span className="flex items-center gap-1 text-xs text-muted-foreground">
            <Eye size={13} /> {post.viewCount}
          </span>
          <LikeButton
            postId={post.id}
            liked={post.likedByCurrentUser}
            count={post.likeCount}
            size="sm"
            onToggle={onLikeToggle}
          />
          <span className="flex items-center gap-1 text-xs text-muted-foreground">
            <MessageSquare size={13} /> {post.replyCount}
          </span>
          <CommunityBookmarkButton
            postId={post.id}
            bookmarked={post.bookmarkedByCurrentUser}
            size="sm"
            onToggle={onBookmarkToggle}
          />
        </div>
      </div>
    </motion.article>
  );
}
