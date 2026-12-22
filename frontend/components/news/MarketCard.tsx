"use client";

import type { MarketIndex } from "@/types/news";

interface MarketCardProps {
  index: MarketIndex;
}

const REGION_TEXT: Record<string, string> = {
  india:  "text-primary",
  global: "text-info",
  other:  "text-warning",
};

export function MarketCard({ index }: MarketCardProps) {
  const textColor = REGION_TEXT[index.region] ?? REGION_TEXT.other;

  return (
    <div
      className={`rounded-2xl bg-card border border-border p-4
                  flex flex-col gap-2 shadow-sm`}
    >
      <div className="flex items-start justify-between">
        <div>
          <p className={`text-xs font-bold uppercase tracking-wider ${textColor}`}>
            {index.region === "india" ? "🇮🇳" : index.region === "global" ? "🌍" : "📊"}{" "}
            {index.region.toUpperCase()}
          </p>
          <h3 className="text-foreground font-bold text-base mt-0.5">{index.name}</h3>
          <p className="text-muted-foreground text-xs font-mono">{index.symbol}</p>
        </div>
      </div>

      <p className="text-muted-foreground text-xs leading-relaxed">{index.description}</p>

      {/* Live data intentionally not available — free tier limitation */}
      <div className="mt-auto pt-2 border-t border-border">
        <p className="text-muted-foreground text-xs italic">
          Live price data unavailable
        </p>
        <p className="text-muted-foreground text-xs">
          Connect a market data provider to display live quotes.
        </p>
      </div>
    </div>
  );
}
