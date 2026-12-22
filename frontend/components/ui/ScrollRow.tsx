"use client";

import { useEffect, useRef, useState } from "react";
import type { HTMLAttributes, MouseEvent, PointerEvent } from "react";
import { useReducedMotion } from "framer-motion";
import { ChevronLeft, ChevronRight } from "lucide-react";
import { cn } from "@/lib/utils";

/** Movement in pixels before a press counts as a drag instead of a click */
const DRAG_THRESHOLD = 5;

interface ScrollRowProps extends HTMLAttributes<HTMLDivElement> {
  /** Opens scrolled to the right, for rows where the newest item comes last */
  startAtEnd?: boolean;
}

/**
 * A row that scrolls sideways when its items don't fit. Touch and trackpads
 * swipe it; a mouse can drag it or use the arrows, which show only when there
 * is more to see on that side.
 */
export function ScrollRow({ className, children, startAtEnd = false, ...props }: ScrollRowProps) {
  const viewport = useRef<HTMLDivElement>(null);
  const content = useRef<HTMLDivElement>(null);
  const drag = useRef<{ x: number; left: number } | null>(null);
  const dragged = useRef(false);
  const [more, setMore] = useState({ left: false, right: false });
  const reducedMotion = useReducedMotion();

  const measure = () => {
    const el = viewport.current;
    if (!el) return;
    const left = el.scrollLeft > 1;
    const right = el.scrollLeft + el.clientWidth < el.scrollWidth - 1;
    setMore((now) => (now.left === left && now.right === right ? now : { left, right }));
  };

  useEffect(() => {
    const observer = new ResizeObserver(measure);
    if (viewport.current) observer.observe(viewport.current);
    if (content.current) observer.observe(content.current);
    return () => observer.disconnect();
  }, []);

  useEffect(() => {
    if (startAtEnd && viewport.current) viewport.current.scrollLeft = viewport.current.scrollWidth;
  }, [startAtEnd]);

  const step = (direction: 1 | -1) => {
    const el = viewport.current;
    el?.scrollBy({
      left: direction * el.clientWidth * 0.8,
      behavior: reducedMotion ? "auto" : "smooth",
    });
  };

  const onPointerDown = (e: PointerEvent<HTMLDivElement>) => {
    dragged.current = false;
    if (e.pointerType !== "mouse" || e.button !== 0 || !(more.left || more.right)) return;
    drag.current = { x: e.clientX, left: e.currentTarget.scrollLeft };
  };

  const onPointerMove = (e: PointerEvent<HTMLDivElement>) => {
    if (!drag.current) return;
    const distance = e.clientX - drag.current.x;
    if (!dragged.current) {
      if (Math.abs(distance) < DRAG_THRESHOLD) return;
      dragged.current = true;
      // Keeps the drag going when the mouse leaves the row
      e.currentTarget.setPointerCapture(e.pointerId);
    }
    e.currentTarget.scrollLeft = drag.current.left - distance;
  };

  const endDrag = () => {
    drag.current = null;
    // After the click that follows this event, so a later key press still works
    setTimeout(() => {
      dragged.current = false;
    });
  };

  /** Letting go after a drag must not select the item under the mouse */
  const onClickCapture = (e: MouseEvent) => {
    if (!dragged.current) return;
    e.preventDefault();
    e.stopPropagation();
  };

  const scrollable = more.left || more.right;

  return (
    <div className="relative min-w-0">
      <div
        ref={viewport}
        onScroll={measure}
        onPointerDown={onPointerDown}
        onPointerMove={onPointerMove}
        onPointerUp={endDrag}
        onPointerCancel={endDrag}
        onClickCapture={onClickCapture}
        onDragStart={(e) => e.preventDefault()}
        className={cn(
          // The padding leaves room for the focus ring
          "-m-1 overflow-x-auto p-1 [scrollbar-width:none] [&::-webkit-scrollbar]:hidden",
          scrollable && "select-none"
        )}
      >
        <div ref={content} className={cn("flex w-max min-w-full", className)} {...props}>
          {children}
        </div>
      </div>
      {more.left && <Arrow side="left" onClick={() => step(-1)} />}
      {more.right && <Arrow side="right" onClick={() => step(1)} />}
    </div>
  );
}

/** For the mouse only: the keyboard already scrolls the row by moving through its items */
function Arrow({ side, onClick }: { side: "left" | "right"; onClick: () => void }) {
  const Icon = side === "left" ? ChevronLeft : ChevronRight;
  return (
    <div
      aria-hidden="true"
      className={cn(
        "pointer-events-none absolute inset-y-0 hidden w-16 items-center from-background [@media(any-pointer:fine)]:flex",
        side === "left" ? "-left-1 justify-start bg-linear-to-r" : "-right-1 justify-end bg-linear-to-l"
      )}
    >
      <button
        type="button"
        tabIndex={-1}
        onClick={onClick}
        data-scroll={side}
        className="pointer-events-auto flex h-8 w-8 cursor-pointer items-center justify-center rounded-full border border-border-strong bg-card text-foreground shadow-popover hover:bg-secondary"
      >
        <Icon size={16} />
      </button>
    </div>
  );
}
