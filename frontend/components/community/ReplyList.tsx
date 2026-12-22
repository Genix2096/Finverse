"use client";

import { useState, useCallback } from "react";
import { motion } from "framer-motion";
import { MessageSquare } from "lucide-react";
import type { CommunityReply } from "@/types/community";
import { acceptReply } from "@/lib/community-api";
import ReplyItem from "./ReplyItem";
import ReplyComposer from "./ReplyComposer";

interface ReplyListProps {
  postId: string;
  replies: CommunityReply[];
  totalReplies: number;
  isLocked: boolean;
  isPostOwner: boolean;
  isLoading?: boolean;
}

export default function ReplyList({
  postId,
  replies: initialReplies,
  totalReplies,
  isLocked,
  isPostOwner,
  isLoading,
}: ReplyListProps) {
  const [replies, setReplies] = useState<CommunityReply[]>(initialReplies);
  const [loadedReplies, setLoadedReplies] = useState(initialReplies);

  // The replies arrive after the post, so this list has already been drawn empty
  if (initialReplies !== loadedReplies) {
    setLoadedReplies(initialReplies);
    setReplies(initialReplies);
  }

  const handleNewReply = useCallback((newReply: CommunityReply) => {
    setReplies((prev) => [
      ...prev,
      { ...newReply, children: [] },
    ]);
  }, []);

  const handleAccept = useCallback(async (replyId: string) => {
    try {
      await acceptReply(postId, replyId);
      setReplies((prev) =>
        prev.map((r) => ({
          ...r,
          accepted: r.id === replyId,
        }))
      );
    } catch (err) {
      console.error("Accept reply failed", err);
    }
  }, [postId]);

  return (
    <div>
      {/* Header */}
      <div className="flex items-center gap-2 mb-6">
        <MessageSquare size={16} className="text-primary" />
        <h2 className="text-base font-semibold text-foreground">
          {totalReplies} {totalReplies === 1 ? "Reply" : "Replies"}
        </h2>
      </div>

      {/* Reply Composer (top) */}
      <div className="mb-8">
        <ReplyComposer
          postId={postId}
          isLocked={isLocked}
          onSuccess={handleNewReply}
        />
      </div>

      {/* Replies */}
      {isLoading ? (
        <div className="space-y-4">
          {Array.from({ length: 3 }).map((_, i) => (
            <div key={i} className="animate-pulse rounded-xl border border-border bg-card p-4">
              <div className="flex gap-3 mb-3">
                <div className="h-8 w-8 rounded-full bg-secondary" />
                <div>
                  <div className="h-3.5 w-24 rounded bg-secondary mb-1" />
                  <div className="h-3 w-16 rounded bg-secondary/80" />
                </div>
              </div>
              <div className="space-y-1.5">
                <div className="h-3.5 w-full rounded bg-secondary/80" />
                <div className="h-3.5 w-4/5 rounded bg-secondary/80" />
              </div>
            </div>
          ))}
        </div>
      ) : replies.length === 0 ? (
        <motion.div
          initial={{ opacity: 0 }}
          animate={{ opacity: 1 }}
          className="py-8 text-center text-sm text-muted-foreground"
        >
          No replies yet. Be the first to share your thoughts!
        </motion.div>
      ) : (
        <div className="flex flex-col gap-4">
          {replies.map((reply) => (
            <ReplyItem
              key={reply.id}
              reply={reply}
              postId={postId}
              isLocked={isLocked}
              canAccept={isPostOwner}
              onAccept={handleAccept}
              onReplyAdded={handleNewReply}
            />
          ))}
        </div>
      )}
    </div>
  );
}
