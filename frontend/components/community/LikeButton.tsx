"use client";

import { useEffect, useState } from "react";
import { Heart } from "lucide-react";
import { motion } from "framer-motion";
import { cn } from "@/lib/utils";
import { togglePostLike, toggleReplyLike } from "@/lib/community-api";
import { useAuth } from "@/context/AuthContext";
import { loginHref } from "@/lib/login-redirect";
import { useRouter } from "next/navigation";

interface LikeButtonProps {
  postId?: string;
  replyId?: string;
  liked: boolean;
  count: number;
  /** Your own posts and replies can't be liked */
  isOwn?: boolean;
  size?: "sm" | "md";
  onToggle?: (id: string, liked: boolean) => void;
}

export default function LikeButton({
  postId,
  replyId,
  liked: initialLiked,
  count: initialCount,
  isOwn = false,
  size = "md",
  onToggle,
}: LikeButtonProps) {
  const { isAuthenticated } = useAuth();
  const router = useRouter();
  const [liked, setLiked] = useState(initialLiked);
  const [count, setCount] = useState(initialCount);
  const [isLoading, setIsLoading] = useState(false);
  const [burst, setBurst] = useState(false);
  const [message, setMessage] = useState("");

  useEffect(() => {
    if (!message) return;
    const timer = setTimeout(() => setMessage(""), 3000);
    return () => clearTimeout(timer);
  }, [message]);

  const handleClick = async () => {
    if (!isAuthenticated) {
      router.push(loginHref());
      return;
    }
    if (isLoading) return;
    if (isOwn) {
      setMessage(`You can't like your own ${postId ? "post" : "reply"}`);
      return;
    }

    const newLiked = !liked;
    setLiked(newLiked);
    setCount((c) => c + (newLiked ? 1 : -1));
    if (newLiked) setBurst(true);
    setTimeout(() => setBurst(false), 400);

    setIsLoading(true);
    try {
      if (postId) {
        const res = await togglePostLike(postId);
        onToggle?.(postId, res.liked);
      } else if (replyId) {
        const res = await toggleReplyLike(replyId);
        onToggle?.(replyId, res.liked);
      }
    } catch (err) {
      // Revert on error
      setLiked(!newLiked);
      setCount((c) => c + (newLiked ? -1 : 1));
      setMessage(err instanceof Error ? err.message : "That didn't work. Please try again.");
    } finally {
      setIsLoading(false);
    }
  };

  const isSm = size === "sm";

  return (
    <div className="relative">
      <button
        onClick={handleClick}
        disabled={isLoading}
        aria-label={liked ? "Unlike" : "Like"}
        aria-pressed={liked}
        className={cn(
          "relative flex items-center gap-1 rounded-lg transition-all duration-200",
          isSm ? "text-xs px-1.5 py-0.5" : "text-sm px-2.5 py-1.5",
          liked
            ? "text-primary"
            : "text-muted-foreground hover:text-primary"
        )}
      >
        <motion.div
          animate={burst ? { scale: [1, 1.5, 1] } : { scale: 1 }}
          transition={{ duration: 0.3 }}
        >
          <Heart
            size={isSm ? 13 : 15}
            className={liked ? "fill-primary" : ""}
          />
        </motion.div>
        <span>{count}</span>
      </button>
      <span role="status">
        {message && (
          <span className="absolute bottom-full left-0 z-20 mb-1 whitespace-nowrap rounded-lg border border-border bg-popover px-2.5 py-1.5 text-xs text-popover-foreground shadow-popover">
            {message}
          </span>
        )}
      </span>
    </div>
  );
}
