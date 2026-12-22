import { cn } from "@/lib/utils";

/** The "F" tile. The name beside it is up to the caller */
export function LogoMark({ className }: { className?: string }) {
  return (
    <span
      aria-hidden="true"
      className={cn(
        "flex h-8 w-8 shrink-0 items-center justify-center rounded-md bg-primary font-heading text-base font-semibold text-primary-foreground",
        className
      )}
    >
      F
    </span>
  );
}
