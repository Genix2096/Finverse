"use client";

import { useRef, useState, type FocusEvent, type KeyboardEvent, type ReactNode } from "react";
import { cn } from "@/lib/utils";

export interface GridOption<T> {
  value: T;
  /** Read out by screen readers */
  label: string;
  /** Can be looked at, but not chosen */
  locked?: boolean;
  content: ReactNode;
}

interface OptionGridProps<T> {
  /** Id of the heading above the grid */
  labelledBy: string;
  options: GridOption<T>[];
  value: T;
  onChange: (value: T) => void;
  className?: string;
  optionClassName?: string;
}

/**
 * Pick one from a grid. Tab moves to the chosen option, the arrow keys move
 * around, and Enter or Space chooses. Moving never chooses by itself, so locked
 * options can be reached and read.
 */
export function OptionGrid<T extends string | number | null>({
  labelledBy, options, value, onChange, className, optionClassName,
}: OptionGridProps<T>) {
  const grid = useRef<HTMLDivElement>(null);
  // Tab leaves from the option that has the focus, and comes back to the chosen one
  const [focused, setFocused] = useState<T | undefined>(undefined);
  const tabStop = focused === undefined ? value : focused;

  function onBlur(e: FocusEvent) {
    if (!grid.current!.contains(e.relatedTarget)) setFocused(undefined);
  }

  function onKeyDown(e: KeyboardEvent) {
    const items = [...grid.current!.querySelectorAll<HTMLElement>("[role=radio]")];
    const at = items.indexOf(document.activeElement as HTMLElement);
    // The number of columns depends on the screen size
    const columns = items.filter((item) => item.offsetTop === items[0].offsetTop).length;
    const next = {
      ArrowRight: at + 1,
      ArrowLeft: at - 1,
      ArrowDown: at + columns,
      ArrowUp: at - columns,
      Home: 0,
      End: items.length - 1,
    }[e.key];
    if (next === undefined || at < 0) return;
    e.preventDefault();
    items[next]?.focus();
  }

  return (
    <div ref={grid} role="radiogroup" aria-labelledby={labelledBy} onKeyDown={onKeyDown} onBlur={onBlur} className={className}>
      {options.map((option) => {
        const checked = option.value === value;
        return (
          <button
            key={option.value}
            type="button"
            role="radio"
            aria-checked={checked}
            aria-disabled={option.locked || undefined}
            aria-label={option.label}
            tabIndex={option.value === tabStop ? 0 : -1}
            onFocus={() => setFocused(option.value)}
            data-press={option.locked ? "off" : undefined}
            onClick={() => !option.locked && onChange(option.value)}
            className={cn(
              // The bottom margin keeps a focused option clear of the dialog's footer
              "relative scroll-mb-40 rounded-xl border-2",
              checked ? "border-primary" : "border-transparent",
              option.locked ? "cursor-not-allowed" : !checked && "cursor-pointer hover:bg-secondary",
              optionClassName
            )}
          >
            {option.content}
          </button>
        );
      })}
    </div>
  );
}
