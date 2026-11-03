import type { Metadata } from "next";
import Link from "next/link";
import { ArrowLeft, BarChart2 } from "lucide-react";
import { newsServerApi } from "@/lib/news-api";
import { MarketOverview } from "@/components/news/MarketOverview";

export const metadata: Metadata = {
  title: "Market Overview | FinVerse",
  description:
    "Educational market overview for Indian and global indices — NIFTY, SENSEX, S&P 500, Gold, Crude Oil, and more. Understand market movements with FinVerse.",
  openGraph: {
    title: "Market Overview | FinVerse",
    description: "Educational finance market overview with explanations for Indian investors.",
    type: "website",
  },
};

export default async function MarketsPage() {
  const marketNews = await newsServerApi.getMarketNews();

  return (
    <div className="space-y-6 sm:space-y-8">
      {/* Back */}
      <Link
        href="/news"
        className="inline-flex items-center gap-2 text-muted-foreground hover:text-foreground text-sm transition-colors group"
      >
        <ArrowLeft className="w-4 h-4 group-hover:-translate-x-0.5 transition-transform" />
        <span>Back to News</span>
      </Link>

      {/* Header */}
      <div className="flex items-center gap-4">
        <div className="flex items-center justify-center w-11 h-11 rounded-xl bg-secondary border border-border text-positive">
          <BarChart2 className="w-5 h-5" />
        </div>
        <div>
          <h1 className="text-2xl sm:text-3xl font-extrabold text-foreground tracking-tight">
            Market Overview
          </h1>
          <p className="text-xs sm:text-sm text-muted-foreground mt-0.5">
            Educational context for Indian and global financial markets
          </p>
        </div>
      </div>

      {/* Market Overview Component */}
      <MarketOverview marketNews={marketNews ?? []} />
    </div>
  );
}
