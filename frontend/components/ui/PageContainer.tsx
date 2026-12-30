import type { HTMLAttributes } from "react";
import { cn } from "@/lib/utils";

export interface PageContainerProps extends HTMLAttributes<HTMLDivElement> {
  size?: "default" | "sm" | "md" | "lg" | "xl" | "full";
}

const sizeClasses = {
  sm: "max-w-3xl",
  md: "max-w-5xl",
  default: "max-w-6xl",
  lg: "max-w-7xl",
  xl: "max-w-[1536px]",
  full: "max-w-full",
};

export function PageContainer({
  size = "default",
  className,
  children,
  ...props
}: PageContainerProps) {
  return (
    <div
      className={cn(
        "w-full mx-auto px-4 py-6 sm:px-6 sm:py-8 md:px-8 transition-all",
        sizeClasses[size],
        className
      )}
      {...props}
    >
      {children}
    </div>
  );
}
