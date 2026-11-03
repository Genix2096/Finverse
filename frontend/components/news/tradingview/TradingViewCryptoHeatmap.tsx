"use client";

import React from "react";
import { TradingViewWidget } from "./TradingViewWidget";

interface TradingViewCryptoHeatmapProps {
  className?: string;
  height?: number | string;
}

export function TradingViewCryptoHeatmap({
  className = "",
  height = 420,
}: TradingViewCryptoHeatmapProps) {
  const config = {
    dataSource: "Crypto",
    blockSize: "market_cap_calc",
    blockColor: "24h_close_change|5",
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
    <div className={className}>
      <TradingViewWidget
        scriptSrc="https://s3.tradingview.com/external-embedding/embed-widget-crypto-coins-heatmap.js"
        config={config}
        height={height}
        title="Cryptocurrency Performance Heatmap"
      />
    </div>
  );
}
