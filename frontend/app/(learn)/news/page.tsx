import type { Metadata } from "next";
import { Suspense } from "react";
import { newsServerApi } from "@/lib/news-api";
import NewsPageClient from "./_page";
import { NewsSkeleton } from "@/components/ui/PageSkeletons";

export const metadata: Metadata = {
  title: "Finance News & Market Intelligence | FinVerse",
  description:
    "Latest Indian finance news explained simply — markets, stocks, mutual funds, economy, tax, and banking. Educational context for Indian investors.",
  openGraph: {
    title: "Finance News | FinVerse",
    description: "Curated finance news with educational insights for Indian investors.",
    type: "website",
  },
};

export default async function NewsPage() {
  const [initialPage, featuredArticles] = await Promise.all([
    newsServerApi.getLatest(0, 20),
    newsServerApi.getFeatured(),
  ]);

  return (
    <Suspense
      fallback={<NewsSkeleton />}>
      <NewsPageClient
        initialPage={initialPage}
        featuredArticles={featuredArticles ?? []}
      />
    </Suspense>
  );
}
