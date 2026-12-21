"use client";

import { useState } from "react";
import type { CommunityReply } from "@/types/community";
import { createReply, MAX_REPLY_LENGTH } from "@/lib/community-api";
import { useAuth } from "@/context/AuthContext";
import { useRouter } from "next/navigation";
import { Send } from "lucide-react";
import { cn } from "@/lib/utils";

interface ReplyComposerProps {
  postId: string;
  parentReplyId?: string;
  isLocked?: boolean;
  onSuccess?: (reply: CommunityReply) => void;
  compact?: boolean;
}

export default function ReplyComposer({
  postId,
  parentReplyId,
  isLocked = false,
  onSuccess,
  compact = false,
}: ReplyComposerProps) {
  const { isAuthenticated, user } = useAuth();
  const router = useRouter();
  const [content, setContent] = useState("");
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState("");

  if (isLocked) {
    return (
      <div className="rounded-xl border border-border bg-card p-4 text-center text-sm text-muted-foreground">
        🔒 This discussion is locked and no longer accepting replies.
      </div>
    );
  }

  if (!isAuthenticated) {
    return (
      <div className="rounded-xl border border-primary/20 bg-primary/5 p-4 text-center">
        <p className="text-sm text-muted-foreground mb-3">Sign in to reply to this discussion</p>
        <button
          onClick={() => router.push("/login")}
          className="rounded-xl bg-primary px-4 py-2 text-sm font-semibold text-primary-foreground hover:bg-primary/90 transition-all shadow-sm"
        >
          Sign In
        </button>
      </div>
    );
  }

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!content.trim() || content.trim().length < 2) {
      setError("Reply must be at least 2 characters");
      return;
    }
    setIsLoading(true);
    setError("");
    try {
      const newReply = await createReply(postId, {
        content: content.trim(),
        parentReplyId,
      });
      setContent("");
      onSuccess?.(newReply);
    } catch (err: any) {
      setError(err?.message ?? "Failed to post reply. Please try again.");
    } finally {
      setIsLoading(false);
    }
  };

  return (
    <form onSubmit={handleSubmit} className="flex flex-col gap-3">
      {!compact && (
        <div className="flex items-center gap-2">
          <div className="flex h-7 w-7 shrink-0 items-center justify-center rounded-full bg-primary/10 border border-primary/20 text-xs font-bold text-primary">
            {user?.firstName.charAt(0)}
          </div>
          <span className="text-sm text-muted-foreground">{user?.firstName}</span>
        </div>
      )}

      <div className="relative">
        <textarea
          value={content}
          onChange={(e) => setContent(e.target.value)}
          placeholder={parentReplyId ? "Write a reply…" : "Share your thoughts, insights, or ask a follow-up question…"}
          rows={compact ? 2 : 4}
          maxLength={MAX_REPLY_LENGTH}
          disabled={isLoading}
          className={cn(
            "w-full rounded-xl border border-border bg-card px-4 py-3 text-sm text-foreground placeholder:text-muted-foreground outline-none resize-none transition-all",
            "focus:border-primary/50 focus:ring-1 focus:ring-primary/20",
            "disabled:opacity-60"
          )}
          aria-label="Write your reply"
        />
        <div className="absolute bottom-2.5 right-3 text-[11px] text-muted-foreground/60">
          {content.length}/{MAX_REPLY_LENGTH}
        </div>
      </div>

      {error && <p className="text-destructive text-xs">{error}</p>}

      <div className="flex justify-end">
        <button
          type="submit"
          disabled={isLoading || content.trim().length < 2}
          className="flex items-center gap-2 rounded-xl bg-primary hover:bg-primary/90 px-4 py-2 text-sm font-semibold text-primary-foreground transition-all disabled:opacity-50 shadow-sm"
        >
          <Send size={14} />
          {isLoading ? "Posting…" : parentReplyId ? "Reply" : "Post Reply"}
        </button>
      </div>
    </form>
  );
}
