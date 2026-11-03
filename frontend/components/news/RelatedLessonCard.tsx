"use client";

import Link from "next/link";
import { BookOpen } from "lucide-react";

interface RelatedLessonCardProps {
  title: string;
  slug: string;
  categoryName?: string;
}

export function RelatedLessonCard({ title, slug, categoryName }: RelatedLessonCardProps) {
  return (
    <Link
      href={`/learn/${slug}`}
      className="group flex items-center gap-3 p-3 rounded-xl bg-orange-500/5 border
                 border-orange-500/15 hover:border-orange-500/30 hover:bg-orange-500/10
                 transition-all duration-200"
    >
      <div className="w-8 h-8 rounded-lg bg-orange-500/15 flex items-center justify-center shrink-0">
        <BookOpen className="w-4 h-4 text-orange-400" />
      </div>
      <div className="min-w-0">
        <p className="text-sm font-semibold text-foreground group-hover:text-primary
                      transition-colors line-clamp-1">
          {title}
        </p>
        {categoryName && (
          <p className="text-xs text-muted-foreground">{categoryName}</p>
        )}
      </div>
      <span className="ml-auto text-orange-400 text-sm group-hover:translate-x-0.5 transition-transform">
        →
      </span>
    </Link>
  );
}

// Static map from news topics → FinVerse lesson slugs
// This allows the frontend to show related lessons without extra API calls
export const NEWS_TOPIC_LESSON_MAP: Record<string, Array<{ slug: string; title: string; category: string }>> = {
  INDIA_MARKETS: [
    { slug: "stock-market/introduction-to-stock-market", title: "Intro to Stock Market", category: "Stocks" },
    { slug: "investing/understanding-market-volatility",  title: "Market Volatility",     category: "Investing" },
  ],
  GLOBAL_MARKETS: [
    { slug: "investing/global-investing-basics",     title: "Global Investing Basics",     category: "Investing" },
    { slug: "economics/currency-exchange-rates",     title: "Currency Exchange Rates",     category: "Economics" },
  ],
  STOCKS: [
    { slug: "stock-market/how-to-read-stock-charts",     title: "Reading Stock Charts",   category: "Stocks" },
    { slug: "stock-market/fundamental-analysis-basics",  title: "Fundamental Analysis",   category: "Stocks" },
  ],
  MUTUAL_FUNDS: [
    { slug: "mutual-funds/what-is-a-mutual-fund",   title: "What is a Mutual Fund?", category: "Mutual Funds" },
    { slug: "mutual-funds/sip-systematic-investment-plan", title: "SIP Guide",       category: "Mutual Funds" },
  ],
  BANKING: [
    { slug: "banking/how-banks-work",               title: "How Banks Work",         category: "Banking" },
    { slug: "banking/rbi-and-monetary-policy",      title: "RBI & Monetary Policy",  category: "Banking" },
  ],
  PERSONAL_FINANCE: [
    { slug: "budgeting/creating-a-budget",          title: "Creating a Budget",      category: "Budgeting" },
    { slug: "saving/emergency-fund",                title: "Emergency Fund",         category: "Saving" },
  ],
  TAX: [
    { slug: "taxation/income-tax-basics",           title: "Income Tax Basics",      category: "Taxation" },
    { slug: "taxation/tax-saving-investments",      title: "Tax Saving (80C)",       category: "Taxation" },
  ],
  ECONOMY: [
    { slug: "economics/inflation-explained",        title: "Inflation Explained",    category: "Economics" },
    { slug: "economics/gdp-and-economic-growth",    title: "GDP & Growth",           category: "Economics" },
  ],
  IPO: [
    { slug: "stock-market/understanding-ipos",      title: "Understanding IPOs",     category: "Stocks" },
    { slug: "investing/grey-market-premium",        title: "IPO GMP Guide",          category: "Investing" },
  ],
  FINTECH: [
    { slug: "investing/upi-and-digital-payments",   title: "UPI & Digital Payments", category: "FinTech" },
  ],
  COMMODITIES: [
    { slug: "investing/gold-as-investment",         title: "Gold as Investment",     category: "Investing" },
    { slug: "investing/commodities-basics",         title: "Commodities Basics",     category: "Investing" },
  ],
};
