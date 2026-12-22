import Link from "next/link";
import { cn } from "@/lib/utils";

interface DashboardCardProps {
  title: string;
  /** Shown at the right of the title, e.g. a link or a total */
  aside?: React.ReactNode;
  className?: string;
  children: React.ReactNode;
}

export function DashboardCard({ title, aside, className, children }: DashboardCardProps) {
  return (
    <section
      aria-label={title}
      className={cn("flex h-full flex-col rounded-2xl border border-border bg-card p-5 sm:p-6", className)}
    >
      <div className="mb-4 flex min-h-6 flex-wrap items-baseline justify-between gap-x-3 gap-y-1">
        <h2 className="text-lg font-semibold text-foreground">{title}</h2>
        {aside}
      </div>
      {children}
    </section>
  );
}

export function CardLink({ href, children }: { href: string; children: React.ReactNode }) {
  return (
    <Link href={href} className="shrink-0 rounded-sm text-sm font-medium text-primary hover:underline">
      {children}
    </Link>
  );
}
