import type { Metadata } from "next";
import { PageNotFound } from "@/components/ui/PageNotFound";

export const metadata: Metadata = { title: "Page Not Found" };

/** For addresses that don't belong to any page */
export default function NotFound() {
  return (
    <main id="main" tabIndex={-1} className="flex min-h-screen items-center justify-center p-4 outline-none">
      <PageNotFound />
    </main>
  );
}
