"use client";

import { MARKET_INDICES } from "@/types/news";
import type { NewsArticleSummary } from "@/types/news";
import { MarketCard } from "./MarketCard";
import { NewsCard } from "./NewsCard";
import { Info } from "lucide-react";

const MARKET_EXPLANATIONS = [
  {
    emoji: "📉",
    topic: "Why markets fall",
    reasons: [
      "Rising interest rates (borrowing becomes expensive)",
      "High inflation eroding purchasing power",
      "RBI policy tightening (reducing money supply)",
      "Global market sell-offs (contagion effect)",
      "FII outflows (foreign investors withdrawing capital)",
      "Geopolitical events (war, sanctions, trade disputes)",
    ],
  },
  {
    emoji: "📈",
    topic: "Why markets rise",
    reasons: [
      "Strong GDP or earnings data",
      "Rate cuts by RBI or US Fed",
      "FII inflows (foreign capital entering India)",
      "Strong quarterly results from index heavyweights",
      "Positive global cues (US/European markets rising)",
      "Government reforms or budget announcements",
    ],
  },
];

interface MarketOverviewProps {
  marketNews?: NewsArticleSummary[];
}

export function MarketOverview({ marketNews = [] }: MarketOverviewProps) {
  const indiaIndices  = MARKET_INDICES.filter((m) => m.region === "india");
  const globalIndices = MARKET_INDICES.filter((m) => m.region === "global");
  const otherIndices  = MARKET_INDICES.filter((m) => m.region === "other");

  return (
    <div className="space-y-10">
      {/* Data Notice */}
      <div className="flex items-start gap-3 p-4 rounded-2xl bg-blue-500/10
                      border border-blue-500/20">
        <Info className="w-5 h-5 text-blue-500 dark:text-blue-400 shrink-0 mt-0.5" />
        <div>
          <p className="text-sm font-semibold text-foreground">About Live Market Data</p>
          <p className="text-sm text-muted-foreground mt-1">
            Real-time market quotes require a licensed data provider. FinVerse uses the
            educational market overview below along with the latest financial news to help
            you understand market movements. No live prices are fabricated.
          </p>
        </div>
      </div>

      {/* Indian Markets */}
      <section>
        <h2 className="text-lg font-bold text-foreground mb-4 flex items-center gap-2">
          🇮🇳 <span>Indian Markets</span>
        </h2>
        <div className="grid sm:grid-cols-3 gap-4">
          {indiaIndices.map((idx) => (
            <MarketCard key={idx.symbol} index={idx} />
          ))}
        </div>
      </section>

      {/* Global Markets */}
      <section>
        <h2 className="text-lg font-bold text-foreground mb-4 flex items-center gap-2">
          🌍 <span>Global Markets</span>
        </h2>
        <div className="grid sm:grid-cols-3 gap-4">
          {globalIndices.map((idx) => (
            <MarketCard key={idx.symbol} index={idx} />
          ))}
        </div>
      </section>

      {/* Other */}
      <section>
        <h2 className="text-lg font-bold text-foreground mb-4 flex items-center gap-2">
          📊 <span>Other Indicators</span>
        </h2>
        <div className="grid sm:grid-cols-3 gap-4">
          {otherIndices.map((idx) => (
            <MarketCard key={idx.symbol} index={idx} />
          ))}
        </div>
      </section>

      {/* Educational explanations */}
      <section>
        <h2 className="text-lg font-bold text-foreground mb-4">
          💡 Understanding Market Movements
        </h2>
        <div className="grid md:grid-cols-2 gap-5">
          {MARKET_EXPLANATIONS.map((exp) => (
            <div
              key={exp.topic}
              className="rounded-2xl bg-card border border-border p-5 shadow-sm"
            >
              <h3 className="text-base font-bold text-foreground mb-3">
                {exp.emoji} {exp.topic}
              </h3>
              <p className="text-xs text-amber-500/90 dark:text-amber-400/80 mb-3 font-medium">
                ⚠️ POSSIBLE REASONS — not guaranteed causes
              </p>
              <ul className="space-y-2">
                {exp.reasons.map((r) => (
                  <li key={r} className="flex items-start gap-2 text-sm text-muted-foreground">
                    <span className="text-text-muted mt-1 shrink-0">•</span>
                    {r}
                  </li>
                ))}
              </ul>
            </div>
          ))}
        </div>
      </section>

      {/* Market news */}
      {marketNews.length > 0 && (
        <section>
          <h2 className="text-lg font-bold text-foreground mb-4">
            📰 Latest Market News
          </h2>
          <div className="grid md:grid-cols-2 xl:grid-cols-3 gap-5">
            {marketNews.slice(0, 6).map((article, i) => (
              <NewsCard key={article.id} article={article} index={i} />
            ))}
          </div>
        </section>
      )}
    </div>
  );
}
