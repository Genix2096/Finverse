"use client";

import { useState } from "react";
import { motion } from "framer-motion";
import { Bookmark, BookmarkCheck, Loader2 } from "lucide-react";
import { addDictionaryBookmark, removeDictionaryBookmark } from "@/lib/dictionary-api";
import { useAuth } from "@/context/AuthContext";

interface DictionaryBookmarkButtonProps {
  termId: string;
  termSlug: string;
  isBookmarked: boolean;
  onToggle?: (isNowBookmarked: boolean) => void;
}

export function DictionaryBookmarkButton({
  termId,
  termSlug,
  isBookmarked,
  onToggle,
}: DictionaryBookmarkButtonProps) {
  const { user } = useAuth();
  const [saved, setSaved]   = useState(isBookmarked);
  const [loading, setLoading] = useState(false);

  if (!user) return null;

  const handleClick = async (e: React.MouseEvent) => {
    e.preventDefault();
    e.stopPropagation();
    if (loading) return;

    setLoading(true);
    try {
      if (saved) {
        await removeDictionaryBookmark(termId);
        setSaved(false);
        onToggle?.(false);
      } else {
        await addDictionaryBookmark(termId);
        setSaved(true);
        onToggle?.(true);
      }
    } catch {
      // Silently ignore — state remains unchanged
    } finally {
      setLoading(false);
    }
  };

  return (
    <motion.button
      whileTap={{ scale: 0.85 }}
      onClick={handleClick}
      id={`dict-bookmark-${termSlug}`}
      aria-label={saved ? "Remove bookmark" : "Bookmark this term"}
      aria-pressed={saved}
      className={`flex items-center gap-2 px-4 py-2 rounded-xl border font-medium text-sm transition-all duration-200 cursor-pointer ${
        saved
          ? "bg-primary/15 border-primary/30 text-primary"
          : "bg-secondary border-border text-muted-foreground hover:border-border-strong hover:text-foreground"
      }`}
    >
      {loading ? (
        <Loader2 className="w-4 h-4 animate-spin" />
      ) : saved ? (
        <BookmarkCheck className="w-4 h-4" />
      ) : (
        <Bookmark className="w-4 h-4" />
      )}
      {saved ? "Saved" : "Save"}
    </motion.button>
  );
}
