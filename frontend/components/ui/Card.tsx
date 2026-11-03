import type { HTMLAttributes } from "react";
import { cn } from "@/lib/utils";

export interface CardProps extends HTMLAttributes<HTMLDivElement> {
  variant?: "default" | "elevated" | "subtle" | "interactive" | "glass" | "secondary";
  hoverable?: boolean;
  glowOnHover?: boolean;
  noPadding?: boolean;
}

export function Card({
  variant = "default",
  hoverable = false,
  glowOnHover = false,
  noPadding = false,
  className,
  children,
  ...props
}: CardProps) {
  const base = "rounded-xl border transition-all duration-200";

  const variants = {
    default: "bg-card text-card-foreground border-border shadow-panel",
    elevated: "bg-surface-elevated text-surface-elevated-foreground border-border shadow-panel",
    subtle: "bg-secondary/35 text-foreground border-border/70",
    interactive: "bg-card text-card-foreground border-border hover:border-border-strong hover:shadow-panel cursor-pointer",
    secondary: "bg-secondary/50 text-secondary-foreground border-border",
    glass: "bg-card/90 backdrop-blur-sm text-card-foreground border-border shadow-panel",
  };

  const hoverStyles = hoverable
    ? "hover:-translate-y-0.5 hover:shadow-panel transition-transform duration-200 cursor-pointer"
    : "";

  const glowStyles = glowOnHover
    ? "hover:border-primary/40 transition-colors duration-200"
    : "";

  return (
    <div
      className={cn(
        base,
        variants[variant],
        hoverStyles,
        glowStyles,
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
      className={cn("text-base sm:text-lg font-semibold text-foreground tracking-tight leading-snug", className)}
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
