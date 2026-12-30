"use client";

import { useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { motion } from "framer-motion";
import {
  ChevronRight, Eye, Flag, Lock, Pencil, Pin, Share2, CheckCircle2, Trash2
} from "lucide-react";
import { formatDistanceToNow } from "date-fns";
import { UserAvatar } from "@/components/profile/UserAvatar";
import type { CommunityPostDetail, CommunityReply } from "@/types/community";
import { deletePost, markPostSolved, updatePost, MAX_POST_LENGTH } from "@/lib/community-api";
import { plural } from "@/lib/utils";
import SolvedBadge from "./SolvedBadge";
import LikeButton from "./LikeButton";
import CommunityBookmarkButton from "./CommunityBookmarkButton";
import RelatedLessonCard from "./RelatedLessonCard";
import ReplyList from "./ReplyList";
import ReportDialog from "./ReportDialog";
import DeleteDialog from "./DeleteDialog";
import EditForm, { type EditedText } from "./EditForm";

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
  const [isEditing, setIsEditing] = useState(false);
  const [showDelete, setShowDelete] = useState(false);
  const router = useRouter();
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

  const handleSave = async (text: EditedText) => {
    setPost(await updatePost(post.id, text));
    setIsEditing(false);
  };

  const handleDelete = async () => {
    await deletePost(post.id);
    router.replace("/community");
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
            <span className="flex items-center gap-1 rounded-md bg-warning/10 border border-warning/20 px-2 py-0.5 text-xs font-semibold text-warning">
              <Pin size={10} /> Pinned
            </span>
          )}
          {post.locked && (
            <span className="flex items-center gap-1 rounded-md bg-destructive/10 border border-destructive/20 px-2 py-0.5 text-xs font-semibold text-destructive">
              <Lock size={10} /> Locked
            </span>
          )}
          {post.solved && <SolvedBadge />}
          <span
            className="rounded-md px-2 py-0.5 text-xs font-semibold bg-primary-tint text-primary-tint-foreground"
          >
            {post.category.icon} {post.category.name}
          </span>
        </div>

        {/* Title */}
        {!isEditing && (
          <h1 className="text-2xl md:text-3xl font-semibold text-foreground leading-snug mb-4">
            {post.title}
          </h1>
        )}

        {/* Author row */}
        <div className="flex items-center gap-3 mb-6">
          <UserAvatar look={post.author} size={44} />
          <div>
            <p className="text-sm font-medium text-foreground">{post.author.username}</p>
            <p className="text-xs text-muted-foreground">
              Level {post.author.level} ·{" "}
              {formatDistanceToNow(new Date(post.createdAt), { addSuffix: true })}
            </p>
          </div>
          <div className="ml-auto flex items-center gap-1.5 text-xs text-muted-foreground">
            <Eye size={13} /> {plural(post.viewCount, "view")}
          </div>
        </div>

        {/* Content */}
        {isEditing ? (
          <EditForm
            title={post.title}
            content={post.content}
            minContentLength={10}
            maxContentLength={MAX_POST_LENGTH}
            onSave={handleSave}
            onCancel={() => setIsEditing(false)}
          />
        ) : (
          <div className="prose dark:prose-invert prose-sm max-w-none text-foreground leading-relaxed mb-6 whitespace-pre-wrap">
            {post.content}
          </div>
        )}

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
            isOwn={post.ownedByCurrentUser}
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

          {post.ownedByCurrentUser ? (
            <div className="ml-auto flex items-center">
              <button
                onClick={() => setIsEditing(true)}
                disabled={isEditing}
                className="flex items-center gap-1.5 rounded-lg px-2.5 py-1.5 text-sm text-muted-foreground hover:text-foreground transition-colors disabled:opacity-50"
              >
                <Pencil size={14} />
                Edit
              </button>
              <button
                onClick={() => setShowDelete(true)}
                className="flex items-center gap-1.5 rounded-lg px-2.5 py-1.5 text-sm text-muted-foreground hover:text-destructive transition-colors"
              >
                <Trash2 size={14} />
                Delete
              </button>
            </div>
          ) : (
            <button
              onClick={() => setShowReport(true)}
              className="ml-auto flex items-center gap-1.5 rounded-lg px-2.5 py-1.5 text-sm text-muted-foreground hover:text-destructive transition-colors"
              aria-label="Report this post"
            >
              <Flag size={14} />
            </button>
          )}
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

      {showDelete && (
        <DeleteDialog
          title="Delete this discussion?"
          description="It disappears for everyone, together with its replies, and can't be brought back. The XP you got for writing it is taken back too."
          onDelete={handleDelete}
          onClose={() => setShowDelete(false)}
        />
      )}

      {showReport && (
        <ReportDialog postId={post.id} onClose={() => setShowReport(false)} />
      )}
    </div>
  );
}
