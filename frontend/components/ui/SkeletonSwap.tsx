"use client";

import { useEffect, useLayoutEffect, useRef, useState } from "react";
import { AnimatePresence, motion, useReducedMotion } from "framer-motion";
import { fade } from "@/lib/motion";

/** Loads faster than this never show a skeleton */
export const SHOW_AFTER_MS = 150;
/** Once visible, a skeleton stays at least this long, so it can't flash */
export const STAY_FOR_MS = 300;

let routeSkeletonLeftAt = 0;

/**
 * For loading.tsx: fades in after the same short delay (see .skeleton-page).
 * A SkeletonSwap that takes over from it carries on without fading in again.
 */
export function RouteSkeleton({ children }: { children: React.ReactNode }) {
  useLayoutEffect(() => {
    const startedAt = Date.now();
    return () => {
      if (Date.now() - startedAt > SHOW_AFTER_MS) routeSkeletonLeftAt = Date.now();
    };
  }, []);

  return (
    <div className="skeleton-page" aria-busy="true">
      <span role="status" className="sr-only">Loading</span>
      {children}
    </div>
  );
}

/** How long a server-drawn skeleton has been on screen before React took over */
function elapsedFade(skeleton: HTMLElement | null) {
  if (!skeleton?.getAnimations) return 0;
  const [fadeIn] = skeleton.getAnimations();
  // No animation left means that it has already finished
  return fadeIn ? Number(fadeIn.currentTime ?? 0) : SHOW_AFTER_MS;
}

function useSkeletonTiming(loading: boolean) {
  const skeletonRef = useRef<HTMLDivElement>(null);
  const [visible, setVisible] = useState(false);
  const [done, setDone] = useState(!loading);
  // The first skeleton fades in with CSS, so it also shows before the scripts load
  const [firstLoad, setFirstLoad] = useState(loading);
  const shownAt = useRef<number | null>(null);

  useLayoutEffect(() => {
    if (Date.now() - routeSkeletonLeftAt < 100) {
      skeletonRef.current?.getAnimations?.().forEach((animation) => animation.finish());
    }
  }, []);

  useEffect(() => {
    if (loading) {
      const elapsed = elapsedFade(skeletonRef.current);
      const timer = setTimeout(() => {
        shownAt.current = Date.now();
        setVisible(true);
        setDone(false);
      }, Math.max(0, SHOW_AFTER_MS - elapsed));
      return () => clearTimeout(timer);
    }

    const finish = () => {
      shownAt.current = null;
      setVisible(false);
      setFirstLoad(false);
      setDone(true);
    };
    if (shownAt.current === null) {
      finish();
      return;
    }
    const timer = setTimeout(finish, Math.max(0, shownAt.current + STAY_FOR_MS - Date.now()));
    return () => clearTimeout(timer);
  }, [loading]);

  return { skeletonRef, visible, firstLoad, showContent: done && !loading };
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
  const { skeletonRef, visible, firstLoad, showContent } = useSkeletonTiming(loading);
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
            ref={skeletonRef}
            className={firstLoad ? "skeleton-page" : undefined}
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            // A skeleton that never became visible must not flash on its way out
            exit={{ opacity: 0, transition: visible ? transition : { duration: 0 } }}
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
