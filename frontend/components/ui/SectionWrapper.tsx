import type { HTMLAttributes } from "react";
import { cn } from "@/lib/utils";
import { Container } from "./Container";

interface SectionWrapperProps extends HTMLAttributes<HTMLElement> {
  id?: string;
  withGrid?: boolean;
}

export function SectionWrapper({
  id,
  withGrid = false,
  className,
  children,
  ...props
}: SectionWrapperProps) {
  return (
    <section
      id={id}
      className={cn(
        "relative isolate w-full overflow-hidden py-16 md:py-24 lg:py-28",
        className
      )}
      {...props}
    >
      {withGrid && (
        <div
          className="pointer-events-none absolute inset-0 -z-10 bg-[linear-gradient(to_right,var(--border-subtle)_1px,transparent_1px),linear-gradient(to_bottom,var(--border-subtle)_1px,transparent_1px)] bg-[size:32px_32px] [mask-image:radial-gradient(ellipse_70%_60%_at_50%_50%,#000_60%,transparent_100%)]"
          aria-hidden="true"
        />
      )}
      <Container>{children}</Container>
    </section>
  );
}

interface SectionHeaderProps {
  badge?: string;
  title: string;
  titleHighlight?: string;
  description?: string;
  className?: string;
}

export function SectionHeader({
  badge,
  title,
  titleHighlight,
  description,
  className,
}: SectionHeaderProps) {
  return (
    <div
      className={cn("mb-12 text-center md:mb-16", className)}
    >
      {badge && (
        <div className="mb-4 inline-flex items-center gap-2 rounded-full border border-border bg-secondary px-3.5 py-1">
          <span className="text-xs font-semibold text-muted-foreground">
            {badge}
          </span>
        </div>
      )}
      <h2 className="mt-2 text-3xl font-semibold text-foreground sm:text-4xl">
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
