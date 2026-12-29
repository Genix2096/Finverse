import type { ReactNode } from "react";
import { cn } from "@/lib/utils";

interface ProfileSectionProps {
  id: string;
  title: string;
  description?: ReactNode;
  className?: string;
  children: ReactNode;
}

/** One card of the profile page */
export function ProfileSection({ id, title, description, className, children }: ProfileSectionProps) {
  return (
    <section aria-labelledby={id} className={cn("rounded-2xl border border-border bg-card p-5 sm:p-6", className)}>
      <h2 id={id} className="scroll-mt-24 text-lg font-semibold text-foreground">{title}</h2>
      {description && <p className="mt-1 text-sm text-muted-foreground">{description}</p>}
      <div className="mt-4">{children}</div>
    </section>
  );
}

/** Shown inside a section that has nothing in it yet */
export function NothingYet({ children }: { children: ReactNode }) {
  return <p className="rounded-xl bg-secondary px-4 py-5 text-sm text-foreground">{children}</p>;
}
