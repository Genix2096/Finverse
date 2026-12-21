import type { HTMLAttributes } from "react";
import { cva, type VariantProps } from "class-variance-authority";
import { cn } from "@/lib/utils";

const badgeVariants = cva(
  "inline-flex items-center gap-1.5 rounded-full font-medium transition-colors border",
  {
    variants: {
      variant: {
        default:
          "bg-secondary text-secondary-foreground border-border",
        primary:
          "bg-primary/10 text-primary border-primary/25",
        success:
          "bg-positive/10 text-positive border-positive/25",
        positive:
          "bg-positive/10 text-positive border-positive/25",
        warning:
          "bg-warning/10 text-warning border-warning/25",
        destructive:
          "bg-destructive/10 text-destructive border-destructive/25",
        outline:
          "border-border text-foreground bg-transparent",
        info:
          "bg-sky-500/10 text-sky-800 dark:text-sky-400 border-sky-500/25",
        purple:
          "bg-violet-500/10 text-violet-700 dark:text-violet-300 border-violet-500/25",
        pink:
          "bg-pink-500/10 text-pink-700 dark:text-pink-400 border-pink-500/25",
      },
      size: {
        sm: "px-2 py-0.5 text-[10px]",
        md: "px-2.5 py-0.5 text-xs",
        lg: "px-3 py-1 text-sm",
      },
    },
    defaultVariants: {
      variant: "default",
      size: "md",
    },
  }
);

export interface BadgeProps
  extends HTMLAttributes<HTMLSpanElement>,
    VariantProps<typeof badgeVariants> {
  dot?: boolean;
  dotColor?: string;
}

export function Badge({
  variant,
  size,
  dot = false,
  dotColor,
  className,
  children,
  ...props
}: BadgeProps) {
  return (
    <span
      className={cn(badgeVariants({ variant, size }), className)}
      {...props}
    >
      {dot && (
        <span
          className="h-1.5 w-1.5 rounded-full shrink-0"
          style={{ backgroundColor: dotColor ?? "currentColor" }}
        />
      )}
      {children}
    </span>
  );
}
