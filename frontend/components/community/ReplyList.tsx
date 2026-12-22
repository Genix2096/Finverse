"use client";

import { useState, useCallback } from "react";
import { motion } from "framer-motion";
import { MessageSquare } from "lucide-react";
import type { CommunityReply } from "@/types/community";
import { acceptReply } from "@/lib/community-api";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";
import { RepliesSkeleton } from "./CommunitySkeleton";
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
      <SkeletonSwap loading={isLoading ?? false} skeleton={<RepliesSkeleton />}>
        {() => replies.length === 0 ? (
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
      </SkeletonSwap>
    </div>
  );
}
