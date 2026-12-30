import type { HTMLAttributes } from "react";
import { pressable } from "@/lib/motion";
import { cn } from "@/lib/utils";

export interface CardProps extends HTMLAttributes<HTMLDivElement> {
  hoverable?: boolean;
}

export function Card({
  hoverable = false,
  className,
  children,
  ...props
}: CardProps) {
  return (
    <div
      className={cn(
        "rounded-2xl border border-border bg-card p-5 text-card-foreground shadow-panel sm:p-6",
        hoverable && [pressable, "hover:border-border-strong"],
        className
      )}
      {...props}
    >
      {children}
    </div>
  );
}
