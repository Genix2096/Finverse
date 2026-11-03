"use client";

import { useState } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { CheckCircle2, Flag, Reply, ChevronDown, ChevronUp } from "lucide-react";
import { formatDistanceToNow } from "date-fns";
import { cn } from "@/lib/utils";
import type { CommunityReply } from "@/types/community";
import LikeButton from "./LikeButton";
import ReportDialog from "./ReportDialog";
import ReplyComposer from "./ReplyComposer";

interface ReplyItemProps {
  reply: CommunityReply;
  postId: string;
  isLocked: boolean;
  canAccept: boolean;
  onAccept?: (replyId: string) => void;
  onReplyAdded?: (reply: CommunityReply) => void;
  depth?: number;
}

export default function ReplyItem({
  reply,
  postId,
  isLocked,
  canAccept,
  onAccept,
  onReplyAdded,
  depth = 0,
}: ReplyItemProps) {
  const [showReport, setShowReport] = useState(false);
  const [showReplyForm, setShowReplyForm] = useState(false);
  const [showChildren, setShowChildren] = useState(true);
  const hasChildren = reply.children && reply.children.length > 0;

  return (
    <div className={cn("relative", depth > 0 && "ml-8 border-l border-border pl-4")}>
      {/* Accepted Answer Banner */}
      {reply.accepted && (
        <div className="mb-2 flex items-center gap-2 rounded-lg border border-positive/30 bg-positive/10 px-3 py-1.5">
          <CheckCircle2 size={13} className="text-positive shrink-0" />
          <span className="text-xs font-semibold text-positive">Accepted Answer</span>
        </div>
      )}

      <motion.div
        initial={{ opacity: 0, y: 8 }}
        animate={{ opacity: 1, y: 0 }}
        className={cn(
          "rounded-xl border p-4 transition-all",
          reply.accepted
            ? "border-positive/30 bg-positive/5"
            : "border-border bg-card"
        )}
      >
        {/* Author row */}
        <div className="flex items-start justify-between gap-3 mb-3">
          <div className="flex items-center gap-2.5">
            <div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-full border border-primary/20 bg-primary/10 text-xs font-bold text-primary">
              {reply.author.firstName.charAt(0)}
            </div>
            <div>
              <p className="text-sm font-semibold text-foreground leading-none mb-0.5">
                {reply.author.displayName}
              </p>
              <p className="text-[11px] text-muted-foreground">
                Level {reply.author.level} ·{" "}
                {formatDistanceToNow(new Date(reply.createdAt), { addSuffix: true })}
              </p>
            </div>
          </div>

          {/* Accept button (post owner only, top-level only) */}
          {canAccept && !reply.accepted && depth === 0 && (
            <button
              onClick={() => onAccept?.(reply.id)}
              className="rounded-lg border border-positive/30 px-2.5 py-1 text-xs font-medium text-positive hover:bg-positive/10 transition-all"
              aria-label="Mark as accepted answer"
            >
              Accept
            </button>
          )}
        </div>

        {/* Content */}
        <div className="prose dark:prose-invert prose-sm max-w-none text-foreground leading-relaxed mb-3">
          <p className="whitespace-pre-wrap">{reply.content}</p>
        </div>

        {/* Actions */}
        <div className="flex items-center gap-3">
          <LikeButton
            replyId={reply.id}
            liked={reply.likedByCurrentUser}
            count={reply.likeCount}
            size="sm"
          />

          {!isLocked && depth < 1 && (
            <button
              onClick={() => setShowReplyForm((v) => !v)}
              className="flex items-center gap-1 text-xs text-muted-foreground hover:text-foreground transition-colors"
              aria-label="Reply to this comment"
            >
              <Reply size={12} />
              Reply
            </button>
          )}

          <button
            onClick={() => setShowReport(true)}
            className="flex items-center gap-1 text-xs text-muted-foreground hover:text-destructive transition-colors ml-auto"
            aria-label="Report this reply"
          >
            <Flag size={12} />
          </button>
        </div>

        {/* Inline reply composer */}
        <AnimatePresence>
          {showReplyForm && (
            <motion.div
              initial={{ opacity: 0, height: 0 }}
              animate={{ opacity: 1, height: "auto" }}
              exit={{ opacity: 0, height: 0 }}
              className="mt-3 overflow-hidden"
            >
              <ReplyComposer
                postId={postId}
                parentReplyId={reply.id}
                isLocked={isLocked}
                onSuccess={(newReply) => {
                  setShowReplyForm(false);
                  onReplyAdded?.(newReply);
                }}
                compact
              />
            </motion.div>
          )}
        </AnimatePresence>
      </motion.div>

      {/* Children */}
      {hasChildren && (
        <div className="mt-3">
          {reply.children.length > 2 && (
            <button
              onClick={() => setShowChildren((v) => !v)}
              className="flex items-center gap-1 text-xs text-muted-foreground hover:text-foreground mb-2 transition-colors"
            >
              {showChildren ? <ChevronUp size={13} /> : <ChevronDown size={13} />}
              {showChildren ? "Hide" : `Show ${reply.children.length}`} replies
            </button>
          )}
          <AnimatePresence>
            {showChildren && (
              <motion.div
                initial={{ opacity: 0 }}
                animate={{ opacity: 1 }}
                exit={{ opacity: 0 }}
                className="flex flex-col gap-3"
              >
                {reply.children.map((child) => (
                  <ReplyItem
                    key={child.id}
                    reply={child}
                    postId={postId}
                    isLocked={isLocked}
                    canAccept={false}
                    depth={depth + 1}
                  />
                ))}
              </motion.div>
            )}
          </AnimatePresence>
        </div>
      )}

      {showReport && (
        <ReportDialog replyId={reply.id} onClose={() => setShowReport(false)} />
      )}
    </div>
  );
}
