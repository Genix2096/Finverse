import { ButtonLink } from "@/components/ui/Button";

/** Says that an address leads nowhere, and offers a way on. */
export function PageNotFound() {
  return (
    <div className="mx-auto max-w-md rounded-2xl border border-border bg-card p-8 text-center">
      <h1 className="text-2xl font-semibold text-foreground">Page not found</h1>
      <p className="mt-2 text-muted-foreground">
        This page doesn&apos;t exist. It may have been removed, or there is a typing mistake in the address.
      </p>
      <div className="mt-6 flex flex-wrap justify-center gap-3">
        <ButtonLink href="/">Go to the homepage</ButtonLink>
        <ButtonLink href="/learn" variant="outline">Browse the lessons</ButtonLink>
      </div>
    </div>
  );
}
