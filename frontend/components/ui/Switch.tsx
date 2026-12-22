"use client";

import { useState } from "react";
import { motion, useReducedMotion } from "framer-motion";
import { spring, squash } from "@/lib/motion";
import { cn } from "@/lib/utils";

interface SwitchProps {
  checked: boolean;
  onCheckedChange: (checked: boolean) => void;
  disabled?: boolean;
  id?: string;
  className?: string;
  "aria-label"?: string;
  "aria-labelledby"?: string;
  "aria-describedby"?: string;
}

/** An on/off switch. The knob squashes while pressed and springs back as it slides */
export function Switch({ checked, onCheckedChange, disabled, className, ...props }: SwitchProps) {
  const [pressed, setPressed] = useState(false);
  const reduceMotion = useReducedMotion();
  const release = () => setPressed(false);

  return (
    <button
      type="button"
      role="switch"
      aria-checked={checked}
      disabled={disabled}
      data-press="off"
      onClick={() => onCheckedChange(!checked)}
      onPointerDown={() => setPressed(true)}
      onPointerUp={release}
      onPointerLeave={release}
      onPointerCancel={release}
      onKeyDown={(e) => (e.key === " " || e.key === "Enter") && setPressed(true)}
      onKeyUp={release}
      onBlur={release}
      className={cn(
        "relative inline-flex h-7 w-12 shrink-0 cursor-pointer items-center rounded-full border p-0.5 transition-colors duration-200 disabled:cursor-not-allowed disabled:opacity-50",
        checked ? "border-primary bg-primary" : "border-muted-foreground bg-secondary",
        className
      )}
      {...props}
    >
      <motion.span
        aria-hidden="true"
        initial={false}
        animate={{
          x: checked ? 20 : 0,
          scaleX: pressed && !reduceMotion ? squash.scaleX : 1,
          scaleY: pressed && !reduceMotion ? squash.scaleY : 1,
        }}
        transition={reduceMotion ? { duration: 0 } : spring}
        className={cn(
          "h-[22px] w-[22px] rounded-full",
          checked ? "bg-primary-foreground" : "bg-muted-foreground"
        )}
      />
    </button>
  );
}
