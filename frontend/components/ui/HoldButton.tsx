"use client";

import { useCallback, useEffect, useRef, useState } from "react";
import { useReducedMotion } from "framer-motion";
import { Loader2 } from "lucide-react";
import { buttonVariants } from "@/components/ui/Button";
import { cn } from "@/lib/utils";

interface HoldButtonProps {
  /** Runs once, and only after the full hold */
  onHoldComplete: () => void;
  /** What screen readers hear, e.g. "Press and hold to delete your account" */
  label: string;
  /** Visible text at rest */
  children: React.ReactNode;
  holdMs?: number;
  disabled?: boolean;
  isLoading?: boolean;
  buttonRef?: React.Ref<HTMLButtonElement>;
  className?: string;
}

/** A destructive button that needs a press-and-hold, by mouse, touch, Space or Enter */
export function HoldButton({
  onHoldComplete,
  label,
  children,
  holdMs = 1800,
  disabled = false,
  isLoading = false,
  buttonRef,
  className,
}: HoldButtonProps) {
  const [holding, setHolding] = useState(false);
  const timer = useRef<ReturnType<typeof setTimeout> | null>(null);
  const reduceMotion = useReducedMotion();
  const inactive = disabled || isLoading;

  const cancel = useCallback(() => {
    if (timer.current) clearTimeout(timer.current);
    timer.current = null;
    setHolding(false);
  }, []);

  function start() {
    if (inactive || timer.current) return;
    setHolding(true);
    timer.current = setTimeout(() => {
      cancel();
      onHoldComplete();
    }, holdMs);
  }

  // A hold must not outlive the button, or carry on once it is disabled
  useEffect(() => cancel, [cancel, inactive]);

  return (
    <button
      ref={buttonRef}
      type="button"
      data-press="off"
      disabled={inactive}
      aria-label={label}
      onPointerDown={(e) => e.button === 0 && start()}
      onPointerUp={cancel}
      onPointerLeave={cancel}
      onPointerCancel={cancel}
      onContextMenu={(e) => e.preventDefault()}
      onKeyDown={(e) => {
        if (e.key !== " " && e.key !== "Enter") return;
        e.preventDefault();
        if (!e.repeat) start();
      }}
      onKeyUp={cancel}
      onBlur={cancel}
      className={cn(
        buttonVariants({ variant: "destructive" }),
        "relative touch-none overflow-hidden",
        className
      )}
    >
      {/* Fills over the length of the hold, and drains quickly on release */}
      <span
        aria-hidden="true"
        className="absolute inset-0 origin-left bg-black/30"
        style={{
          transform: reduceMotion || holding ? "scaleX(1)" : "scaleX(0)",
          opacity: reduceMotion && !holding ? 0 : 1,
          transition: `transform ${holding ? holdMs : 180}ms linear, opacity ${holding ? holdMs : 180}ms linear`,
        }}
      />
      <span className="relative inline-flex items-center gap-2">
        {isLoading && <Loader2 className="h-4 w-4 animate-spin" />}
        {holding ? "Keep holding…" : children}
      </span>
      <span role="status" className="sr-only">
        {holding ? "Keep holding" : ""}
      </span>
    </button>
  );
}
