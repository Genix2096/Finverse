import type { Metadata } from "next";
import { PageNotFound } from "@/components/ui/PageNotFound";

export const metadata: Metadata = { title: "Page Not Found" };

/** For lessons, articles and the like that don't exist. The menu stays visible. */
export default function NotFound() {
  return (
    <div className="py-10 sm:py-16">
      <PageNotFound />
    </div>
  );
}
