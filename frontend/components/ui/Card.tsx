import type { HTMLAttributes } from "react";
import { pressable } from "@/lib/motion";
import { cn } from "@/lib/utils";

export interface CardProps extends HTMLAttributes<HTMLDivElement> {
  variant?: "default" | "elevated" | "subtle" | "interactive" | "secondary";
  hoverable?: boolean;
  noPadding?: boolean;
}

export function Card({
  variant = "default",
  hoverable = false,
  noPadding = false,
  className,
  children,
  ...props
}: CardProps) {
  const base = "rounded-2xl border";

  const variants = {
    default: "bg-card text-card-foreground border-border shadow-panel",
    elevated: "bg-surface-elevated text-surface-elevated-foreground border-border shadow-panel",
    subtle: "bg-secondary/35 text-foreground border-border/70",
    interactive: "bg-card text-card-foreground border-border hover:border-border-strong hover:bg-secondary/40 cursor-pointer",
    secondary: "bg-secondary/50 text-secondary-foreground border-border",
  };

  const isPressable = hoverable || variant === "interactive";

  return (
    <div
      className={cn(
        base,
        variants[variant],
        isPressable && pressable,
        hoverable && "hover:border-border-strong",
        !noPadding && "p-5 sm:p-6",
        className
      )}
      {...props}
    >
      {children}
    </div>
  );
}

export function CardHeader({ className, children, ...props }: HTMLAttributes<HTMLDivElement>) {
  return (
    <div className={cn("mb-4 flex items-start justify-between gap-3", className)} {...props}>
      {children}
    </div>
  );
}

export function CardTitle({ className, children, ...props }: HTMLAttributes<HTMLHeadingElement>) {
  return (
    <h3
      className={cn("text-base sm:text-lg font-semibold text-foreground leading-snug", className)}
      {...props}
    >
      {children}
    </h3>
  );
}

export function CardDescription({ className, children, ...props }: HTMLAttributes<HTMLParagraphElement>) {
  return (
    <p
      className={cn("text-xs sm:text-sm text-muted-foreground leading-relaxed mt-1", className)}
      {...props}
    >
      {children}
    </p>
  );
}

export function CardContent({ className, children, ...props }: HTMLAttributes<HTMLDivElement>) {
  return (
    <div className={cn("space-y-4", className)} {...props}>
      {children}
    </div>
  );
}

export function CardFooter({ className, children, ...props }: HTMLAttributes<HTMLDivElement>) {
  return (
    <div
      className={cn("mt-4 flex items-center gap-3 pt-4 border-t border-border", className)}
      {...props}
    >
      {children}
    </div>
  );
}
