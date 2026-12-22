"use client";

import { useEffect, useRef, useState } from "react";
import { AnimatePresence, motion, useReducedMotion } from "framer-motion";
import { fade } from "@/lib/motion";

/** Loads faster than this never show a skeleton */
export const SHOW_AFTER_MS = 150;
/** Once visible, a skeleton stays at least this long, so it can't flash */
export const STAY_FOR_MS = 300;

/** True while the skeleton should be in place, visible or still invisible */
function useSkeletonTiming(loading: boolean) {
  const [visible, setVisible] = useState(false);
  const [done, setDone] = useState(!loading);
  const shownAt = useRef<number | null>(null);

  useEffect(() => {
    if (loading) {
      const timer = setTimeout(() => {
        shownAt.current = Date.now();
        setVisible(true);
        setDone(false);
      }, SHOW_AFTER_MS);
      return () => clearTimeout(timer);
    }

    const finish = () => {
      shownAt.current = null;
      setVisible(false);
      setDone(true);
    };
    if (shownAt.current === null) {
      finish();
      return;
    }
    const timer = setTimeout(finish, Math.max(0, shownAt.current + STAY_FOR_MS - Date.now()));
    return () => clearTimeout(timer);
  }, [loading]);

  return { visible, showContent: done && !loading };
}

interface SkeletonSwapProps {
  loading: boolean;
  skeleton: React.ReactNode;
  /** A function, so content that needs the data is only built once it is there */
  children: () => React.ReactNode;
  className?: string;
}

/**
 * Holds the page's shape with a skeleton, then cross-fades to the content.
 * The skeleton takes up its space from the start, even while invisible.
 */
export function SkeletonSwap({ loading, skeleton, children, className }: SkeletonSwapProps) {
  const { visible, showContent } = useSkeletonTiming(loading);
  const reduceMotion = useReducedMotion();
  const transition = reduceMotion ? { duration: 0 } : fade;

  return (
    <div className={className} style={{ position: "relative" }} aria-busy={!showContent}>
      <AnimatePresence initial={false} mode="popLayout">
        {showContent ? (
          <motion.div key="content" initial={{ opacity: 0 }} animate={{ opacity: 1 }} transition={transition}>
            {children()}
          </motion.div>
        ) : (
          <motion.div
            key="skeleton"
            initial={{ opacity: 0 }}
            animate={{ opacity: visible ? 1 : 0 }}
            exit={{ opacity: 0 }}
            transition={transition}
          >
            <span role="status" className="sr-only">{visible ? "Loading" : ""}</span>
            {skeleton}
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
