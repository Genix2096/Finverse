"use client";

import { useState } from "react";
import { Bookmark } from "lucide-react";
import { addBookmark, removeBookmark } from "@/lib/learn-api";
import { getStoredUser } from "@/lib/auth";
import { ApiError } from "@/lib/api";
import { useLoginHref } from "@/lib/login-redirect";

interface BookmarkButtonProps {
  lessonId: string;
  initialBookmarked: boolean;
}

export function BookmarkButton({ lessonId, initialBookmarked }: BookmarkButtonProps) {
  const [bookmarked, setBookmarked] = useState(initialBookmarked);
  const [loading, setLoading] = useState(false);
  const [showPrompt, setShowPrompt] = useState(false);
  const loginHref = useLoginHref();

  const handleClick = async () => {
    if (!getStoredUser()) {
      setShowPrompt(true);
      setTimeout(() => setShowPrompt(false), 3000);
      return;
    }

    setLoading(true);
    try {
      if (bookmarked) {
        await removeBookmark(lessonId);
        setBookmarked(false);
      } else {
        await addBookmark(lessonId);
        setBookmarked(true);
      }
    } catch (err) {
      if (err instanceof ApiError && err.status === 401) {
        setShowPrompt(true);
        setTimeout(() => setShowPrompt(false), 3000);
      }
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="relative inline-block">
      <button
        id={`bookmark-lesson-${lessonId}`}
        onClick={handleClick}
        disabled={loading}
        aria-label={bookmarked ? "Remove bookmark" : "Bookmark this lesson"}
        className={`flex items-center gap-2 px-3.5 py-2 rounded-xl text-xs font-semibold border transition-all cursor-pointer ${
          bookmarked
            ? "bg-primary/10 border-primary/30 text-primary"
            : "bg-card border-border text-muted-foreground hover:text-foreground hover:border-border-strong hover:bg-secondary"
        } ${loading ? "opacity-60 cursor-wait" : ""}`}
      >
        <Bookmark
          size={15}
          className={bookmarked ? "fill-primary text-primary" : "text-muted-foreground"}
        />
        <span>{bookmarked ? "Bookmarked" : "Bookmark"}</span>
      </button>

      {showPrompt && (
        <div className="absolute bottom-[115%] left-1/2 -translate-x-1/2 rounded-xl border border-border bg-popover text-popover-foreground px-3 py-2 text-xs font-medium shadow-popover whitespace-nowrap z-50 animate-in fade-in-0 zoom-in-95">
          <a href={loginHref} className="text-primary font-semibold hover:underline">
            Sign in
          </a>{" "}
          to save bookmarks
        </div>
      )}
    </div>
  );
}
