"use client";

import { useState } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { CheckCircle2, Flag, Pencil, Reply, ChevronDown, ChevronUp, Trash2 } from "lucide-react";
import { formatDistanceToNow } from "date-fns";
import { UserAvatar } from "@/components/profile/UserAvatar";
import { cn } from "@/lib/utils";
import { deleteReply, updateReply, MAX_REPLY_LENGTH } from "@/lib/community-api";
import type { CommunityReply } from "@/types/community";
import LikeButton from "./LikeButton";
import ReportDialog from "./ReportDialog";
import ReplyComposer from "./ReplyComposer";
import DeleteDialog from "./DeleteDialog";
import EditForm from "./EditForm";

interface ReplyItemProps {
  reply: CommunityReply;
  postId: string;
  isLocked: boolean;
  canAccept: boolean;
  onAccept?: (replyId: string) => void;
  onReplyAdded?: (reply: CommunityReply) => void;
  onEdited: (replyId: string, content: string) => void;
  onDeleted: (replyId: string) => void;
  depth?: number;
}

export default function ReplyItem({
  reply,
  postId,
  isLocked,
  canAccept,
  onAccept,
  onReplyAdded,
  onEdited,
  onDeleted,
  depth = 0,
}: ReplyItemProps) {
  const [showReport, setShowReport] = useState(false);
  const [showReplyForm, setShowReplyForm] = useState(false);
  const [showChildren, setShowChildren] = useState(true);
  const [isEditing, setIsEditing] = useState(false);
  const [showDelete, setShowDelete] = useState(false);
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

      {reply.deleted ? (
        <p className="rounded-xl border border-border bg-card p-4 text-sm italic text-muted-foreground">
          This reply was deleted by its author.
        </p>
      ) : (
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
              <UserAvatar look={reply.author} size={40} />
              <div>
                <p className="text-sm font-semibold text-foreground leading-none mb-0.5">
                  {reply.author.username}
                </p>
                <p className="text-xs text-muted-foreground">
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
          {isEditing ? (
            <EditForm
              content={reply.content}
              minContentLength={2}
              maxContentLength={MAX_REPLY_LENGTH}
              onSave={async ({ content }) => {
                await updateReply(reply.id, content);
                onEdited(reply.id, content);
                setIsEditing(false);
              }}
              onCancel={() => setIsEditing(false)}
            />
          ) : (
            <div className="prose dark:prose-invert prose-sm max-w-none text-foreground leading-relaxed mb-3">
              <p className="whitespace-pre-wrap">{reply.content}</p>
            </div>
          )}

          {/* Actions */}
          <div className="flex items-center gap-3">
            <LikeButton
              replyId={reply.id}
              liked={reply.likedByCurrentUser}
              count={reply.likeCount}
              isOwn={reply.ownedByCurrentUser}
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

            {reply.ownedByCurrentUser ? (
              <div className="ml-auto flex items-center gap-3">
                <button
                  onClick={() => setIsEditing(true)}
                  disabled={isEditing}
                  className="flex items-center gap-1 text-xs text-muted-foreground hover:text-foreground transition-colors disabled:opacity-50"
                >
                  <Pencil size={12} />
                  Edit
                </button>
                <button
                  onClick={() => setShowDelete(true)}
                  className="flex items-center gap-1 text-xs text-muted-foreground hover:text-destructive transition-colors"
                >
                  <Trash2 size={12} />
                  Delete
                </button>
              </div>
            ) : (
              <button
                onClick={() => setShowReport(true)}
                className="flex items-center gap-1 text-xs text-muted-foreground hover:text-destructive transition-colors ml-auto"
                aria-label="Report this reply"
              >
                <Flag size={12} />
              </button>
            )}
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
      )}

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
                    onEdited={onEdited}
                    onDeleted={onDeleted}
                    depth={depth + 1}
                  />
                ))}
              </motion.div>
            )}
          </AnimatePresence>
        </div>
      )}

      {showDelete && (
        <DeleteDialog
          title="Delete this reply?"
          description="It can't be brought back. The XP you got for writing it is taken back too."
          onDelete={async () => {
            await deleteReply(reply.id);
            setShowDelete(false);
            onDeleted(reply.id);
          }}
          onClose={() => setShowDelete(false)}
        />
      )}

      {showReport && (
        <ReportDialog replyId={reply.id} onClose={() => setShowReport(false)} />
      )}
    </div>
  );
}
