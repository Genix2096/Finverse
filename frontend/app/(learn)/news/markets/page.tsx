import type { Metadata } from "next";
import Link from "next/link";
import { ArrowLeft, BarChart2, Newspaper, TrendingUp } from "lucide-react";
import { newsServerApi } from "@/lib/news-api";
import { MarketOverview } from "@/components/news/MarketOverview";
import { TradingViewTickerTape } from "@/components/news/tradingview";

export const metadata: Metadata = {
  title: "Markets Dashboard & Live Overview | FinVerse",
  description:
    "Real-time and delayed financial market overview for Indian and international equities, commodities, forex, and digital assets powered by TradingView widgets and FinVerse educational context.",
  openGraph: {
    title: "Markets Dashboard | FinVerse",
    description: "Interactive market charts, heatmaps, and financial indicators for Indian investors.",
    type: "website",
  },
};

export default async function MarketsPage() {
  const marketNews = await newsServerApi.getMarketNews();

  return (
    <div className="space-y-6 sm:space-y-8">
      {/* ── Top Ticker Tape (TradingView) ─────────────────────────────────── */}
      <div className="-mx-4 sm:-mx-6 lg:-mx-8 -mt-2 mb-2 bg-card/60 border-y border-border backdrop-blur-xs">
        <TradingViewTickerTape />
      </div>

      {/* ── Sub-navigation & Breadcrumb ───────────────────────────────────── */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 pt-2">
        <Link
          href="/news"
          className="inline-flex items-center gap-2 text-muted-foreground hover:text-foreground text-sm transition-colors group"
        >
          <ArrowLeft className="w-4 h-4 group-hover:-translate-x-0.5 transition-transform" />
          <span>Back to News Feed</span>
        </Link>

        {/* Navigation Switcher Pills */}
        <div className="inline-flex items-center p-1 rounded-xl bg-secondary border border-border text-xs font-medium self-start sm:self-auto">
          <Link
            href="/news"
            className="flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-muted-foreground hover:text-foreground transition-colors"
          >
            <Newspaper className="w-3.5 h-3.5" />
            <span>News Feed</span>
          </Link>
          <span className="flex items-center gap-1.5 px-3 py-1.5 rounded-lg bg-card text-foreground shadow-xs font-semibold">
            <TrendingUp className="w-3.5 h-3.5 text-primary" />
            <span>Market Dashboard</span>
          </span>
        </div>
      </div>

      {/* ── Header ───────────────────────────────────────────────────────── */}
      <div className="flex items-center gap-4">
        <div className="flex items-center justify-center w-12 h-12 rounded-2xl bg-primary/10 border border-primary/20 text-primary">
          <BarChart2 className="w-6 h-6" />
        </div>
        <div>
          <h1 className="text-2xl sm:text-3xl font-extrabold text-foreground tracking-tight">
            Financial Market Dashboard
          </h1>
          <p className="text-xs sm:text-sm text-muted-foreground mt-0.5">
            Real-time &amp; delayed exchange intelligence for Indian equities, global indices, commodities, and currency pairs
          </p>
        </div>
      </div>

      {/* ── Market Dashboard Widgets & News ───────────────────────────────── */}
      <MarketOverview marketNews={marketNews ?? []} />
    </div>
  );
}
