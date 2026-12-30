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
        warning:
          "bg-warning/10 text-warning border-warning/25",
        destructive:
          "bg-destructive/10 text-destructive border-destructive/25",
      },
      size: {
        sm: "px-2 py-0.5 text-xs",
        md: "px-2.5 py-0.5 text-xs",
      },
    },
    defaultVariants: {
      variant: "default",
      size: "md",
    },
  }
);

type BadgeProps = HTMLAttributes<HTMLSpanElement> & VariantProps<typeof badgeVariants>;

export function Badge({ variant, size, className, children, ...props }: BadgeProps) {
  return (
    <span
      className={cn(badgeVariants({ variant, size }), className)}
      {...props}
    >
      {children}
    </span>
  );
}
