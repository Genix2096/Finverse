"use client";

import React from "react";
import { TradingViewWidget } from "./TradingViewWidget";
import { Info } from "lucide-react";

interface TradingViewStockHeatmapProps {
  className?: string;
  height?: number | string;
}

export function TradingViewStockHeatmap({
  className = "",
  height = 560,
}: TradingViewStockHeatmapProps) {
  const config = {
    exchanges: [],
    dataSource: "SPX500",
    grouping: "sector",
    blockSize: "market_cap_basic",
    blockColor: "change",
    locale: "en",
    symbolUrl: "",
    hasTopBar: true,
    isDataSetEnabled: true,
    isZoomEnabled: true,
    hasSymbolTooltip: true,
    width: "100%",
    height: "100%",
  };

  return (
    <div className={`space-y-2.5 ${className}`}>
      {/* Explicit Market Attribution Notice */}
      <div className="flex items-center justify-between text-xs text-muted-foreground px-1">
        <div className="flex items-center gap-1.5 font-medium text-foreground">
          <span>🇺🇸</span>
          <span>S&P 500 Equities Heatmap (US Market)</span>
        </div>
        <div className="flex items-center gap-1 text-[11px] text-muted-foreground">
          <Info className="w-3.5 h-3.5 text-primary shrink-0" />
          <span>Grouped by Sector &amp; Market Cap</span>
        </div>
      </div>

      <TradingViewWidget
        scriptSrc="https://s3.tradingview.com/external-embedding/embed-widget-stock-heatmap.js"
        config={config}
        height={height}
        title="S&P 500 Sector Heatmap"
      />
    </div>
  );
}
