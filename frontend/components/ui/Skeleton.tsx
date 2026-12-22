import type { HTMLAttributes } from "react";
import { cn } from "@/lib/utils";

/** One placeholder block with a slow shimmer (see .skeleton in globals.css) */
export function Skeleton({ className, ...props }: HTMLAttributes<HTMLDivElement>) {
  return <div aria-hidden="true" className={cn("skeleton rounded-md", className)} {...props} />;
}

/** The card outline that real cards use, so nothing moves when they arrive */
export function SkeletonCard({ className, ...props }: HTMLAttributes<HTMLDivElement>) {
  return (
    <div
      aria-hidden="true"
      className={cn("rounded-2xl border border-border bg-card p-5 sm:p-6", className)}
      {...props}
    />
  );
}
