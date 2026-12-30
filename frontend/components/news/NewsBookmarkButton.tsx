"use client";

import { useState, useCallback } from "react";
import { Bookmark, BookmarkCheck } from "lucide-react";
import { setNewsSaved, useSavedNews } from "@/lib/saved-news";
import { useAuth } from "@/context/AuthContext";
import { loginHref } from "@/lib/login-redirect";
import { useRouter } from "next/navigation";

interface NewsBookmarkButtonProps {
  articleId: string;
  initialBookmarked: boolean;
  className?: string;
}

export function NewsBookmarkButton({
  articleId,
  initialBookmarked,
  className = "",
}: NewsBookmarkButtonProps) {
  const [loading, setLoading]       = useState(false);
  const { user, isAuthenticated }   = useAuth();
  const savedNews                   = useSavedNews(user?.id);
  const router                      = useRouter();
  const bookmarked                  = savedNews?.has(articleId) ?? initialBookmarked;

  const handleToggle = useCallback(async () => {
    if (!isAuthenticated) {
      router.push(loginHref());
      return;
    }
    setLoading(true);
    try {
      await setNewsSaved(articleId, !bookmarked);
    } catch {
      // ignore
    } finally {
      setLoading(false);
    }
  }, [articleId, bookmarked, isAuthenticated, router]);

  const Icon = bookmarked ? BookmarkCheck : Bookmark;

  return (
    <button
      onClick={handleToggle}
      disabled={loading}
      aria-label={bookmarked ? "Remove bookmark" : "Bookmark article"}
      className={`p-2 rounded-xl border transition-all duration-200 disabled:opacity-50 cursor-pointer ${
        bookmarked
          ? "bg-primary/15 border-primary/30 text-primary hover:bg-primary/20"
          : "bg-secondary border-border text-muted-foreground hover:text-foreground hover:border-border-strong"
      } ${className}`}
    >
      <Icon className="w-4 h-4" />
    </button>
  );
}
