"use client";

import { useState } from "react";
import { Bookmark } from "lucide-react";
import { motion } from "framer-motion";
import { cn } from "@/lib/utils";
import { addCommunityBookmark, removeCommunityBookmark } from "@/lib/community-api";
import { useAuth } from "@/context/AuthContext";
import { loginHref } from "@/lib/login-redirect";
import { useRouter } from "next/navigation";

interface CommunityBookmarkButtonProps {
  postId: string;
  bookmarked: boolean;
  size?: "sm" | "md";
  onToggle?: (postId: string, bookmarked: boolean) => void;
}

export default function CommunityBookmarkButton({
  postId,
  bookmarked: initialBookmarked,
  size = "md",
  onToggle,
}: CommunityBookmarkButtonProps) {
  const { isAuthenticated } = useAuth();
  const router = useRouter();
  const [bookmarked, setBookmarked] = useState(initialBookmarked);
  const [isLoading, setIsLoading] = useState(false);

  const handleClick = async (e: React.MouseEvent) => {
    e.preventDefault();
    e.stopPropagation();
    if (!isAuthenticated) {
      router.push(loginHref());
      return;
    }
    if (isLoading) return;

    const newBookmarked = !bookmarked;
    setBookmarked(newBookmarked);
    setIsLoading(true);
    try {
      if (newBookmarked) {
        await addCommunityBookmark(postId);
      } else {
        await removeCommunityBookmark(postId);
      }
      onToggle?.(postId, newBookmarked);
    } catch {
      setBookmarked(!newBookmarked);
    } finally {
      setIsLoading(false);
    }
  };

  const isSm = size === "sm";

  return (
    <motion.button
      onClick={handleClick}
      disabled={isLoading}
      aria-label={bookmarked ? "Remove bookmark" : "Bookmark this post"}
      aria-pressed={bookmarked}
      className={cn(
        "flex items-center justify-center rounded-lg transition-all duration-200",
        isSm ? "p-1" : "p-1.5",
        bookmarked
          ? "text-primary"
          : "text-muted-foreground hover:text-primary"
      )}
    >
      <Bookmark
        size={isSm ? 13 : 15}
        className={bookmarked ? "fill-primary" : ""}
      />
    </motion.button>
  );
}
