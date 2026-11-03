import type { HTMLAttributes } from "react";
import { cn } from "@/lib/utils";
import { Container } from "./Container";

interface SectionWrapperProps extends HTMLAttributes<HTMLElement> {
  id?: string;
  containerSize?: "sm" | "md" | "lg" | "xl" | "full";
  noPaddingTop?: boolean;
  noPaddingBottom?: boolean;
  withGrid?: boolean;
}

export function SectionWrapper({
  id,
  containerSize = "xl",
  noPaddingTop = false,
  noPaddingBottom = false,
  withGrid = false,
  className,
  children,
  ...props
}: SectionWrapperProps) {
  return (
    <section
      id={id}
      className={cn(
        "relative w-full overflow-hidden",
        !noPaddingTop && "pt-16 md:pt-24 lg:pt-28",
        !noPaddingBottom && "pb-16 md:pb-24 lg:pb-28",
        className
      )}
      {...props}
    >
      {withGrid && (
        <div
          className="pointer-events-none absolute inset-0 bg-[linear-gradient(to_right,rgba(128,128,128,0.06)_1px,transparent_1px),linear-gradient(to_bottom,rgba(128,128,128,0.06)_1px,transparent_1px)] bg-[size:32px_32px] [mask-image:radial-gradient(ellipse_70%_60%_at_50%_50%,#000_60%,transparent_100%)]"
          aria-hidden="true"
        />
      )}
      <Container size={containerSize}>{children}</Container>
    </section>
  );
}

interface SectionHeaderProps {
  badge?: string;
  title: string;
  titleHighlight?: string;
  description?: string;
  centered?: boolean;
  className?: string;
}

export function SectionHeader({
  badge,
  title,
  titleHighlight,
  description,
  centered = true,
  className,
}: SectionHeaderProps) {
  return (
    <div
      className={cn(
        "mb-12 md:mb-16",
        centered && "text-center",
        className
      )}
    >
      {badge && (
        <div className="mb-4 inline-flex items-center gap-2 rounded-full border border-border bg-secondary px-3.5 py-1">
          <span className="text-xs font-semibold uppercase tracking-wider text-muted-foreground">
            {badge}
          </span>
        </div>
      )}
      <h2 className="mt-2 text-3xl font-bold tracking-tight text-foreground sm:text-4xl">
        {title}{" "}
        {titleHighlight && (
          <span className="text-primary">{titleHighlight}</span>
        )}
      </h2>
      {description && (
        <p className="mx-auto mt-3 max-w-2xl text-base leading-relaxed text-muted-foreground">
          {description}
        </p>
      )}
    </div>
  );
}
