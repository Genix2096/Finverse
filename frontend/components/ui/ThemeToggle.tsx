"use client";

import { useEffect, useState } from "react";
import { AnimatePresence, motion } from "framer-motion";
import { useTheme } from "next-themes";
import { Sun, Moon } from "lucide-react";
import { fade, spring, squash } from "@/lib/motion";
import { cn } from "@/lib/utils";

interface ThemeToggleProps {
  className?: string;
}

export function ThemeToggle({ className }: ThemeToggleProps) {
  const { setTheme, resolvedTheme } = useTheme();
  const [mounted, setMounted] = useState(false);

  // The server doesn't know the theme, so the icon waits for the browser
  useEffect(() => {
    setMounted(true);
  }, []);

  const isDark = resolvedTheme === "dark";
  const label = `Switch to ${isDark ? "light" : "dark"} theme`;
  const Icon = isDark ? Moon : Sun;

  return (
    <motion.button
      type="button"
      data-press="off"
      disabled={!mounted}
      onClick={() => setTheme(isDark ? "light" : "dark")}
      whileTap="pressed"
      className={cn(
        "relative flex h-10 w-10 shrink-0 items-center justify-center rounded-lg border border-border bg-card text-muted-foreground transition-colors duration-150 hover:bg-secondary hover:text-foreground cursor-pointer",
        className
      )}
      aria-label={mounted ? label : "Switch theme"}
      title={mounted ? label : undefined}
    >
      {/* Squashes while pressed; the icons cross-fade with a small turn */}
      <motion.span
        variants={{ pressed: squash }}
        transition={spring}
        className="relative flex h-5 w-5 items-center justify-center"
      >
        <AnimatePresence initial={false}>
          {mounted && (
            <motion.span
              key={isDark ? "moon" : "sun"}
              initial={{ opacity: 0, rotate: -45 }}
              animate={{ opacity: 1, rotate: 0 }}
              exit={{ opacity: 0, rotate: 45 }}
              transition={fade}
              className="absolute"
            >
              <Icon size={18} aria-hidden="true" />
            </motion.span>
          )}
        </AnimatePresence>
      </motion.span>
    </motion.button>
  );
}
