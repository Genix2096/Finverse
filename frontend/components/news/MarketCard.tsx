"use client";

import type { MarketIndex } from "@/types/news";

interface MarketCardProps {
  index: MarketIndex;
}

const REGION_STYLE: Record<string, string> = {
  india:  "from-orange-500/10 to-orange-500/5 border-orange-500/20",
  global: "from-blue-500/10 to-blue-500/5 border-blue-500/20",
  other:  "from-yellow-500/10 to-yellow-500/5 border-yellow-500/20",
};

const REGION_TEXT: Record<string, string> = {
  india:  "text-orange-800 dark:text-orange-400",
  global: "text-blue-700 dark:text-blue-400",
  other:  "text-yellow-800 dark:text-yellow-400",
};

export function MarketCard({ index }: MarketCardProps) {
  const gradient = REGION_STYLE[index.region] ?? REGION_STYLE.other;
  const textColor = REGION_TEXT[index.region] ?? REGION_TEXT.other;

  return (
    <div
      className={`rounded-2xl bg-card bg-gradient-to-br ${gradient} border p-4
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
        <p className="text-text-muted text-xs">
          Connect a market data provider to display live quotes.
        </p>
      </div>
    </div>
  );
}
