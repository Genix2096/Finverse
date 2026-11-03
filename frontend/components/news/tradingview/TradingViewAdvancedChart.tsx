"use client";

import React from "react";
import { TradingViewWidget } from "./TradingViewWidget";

interface TradingViewAdvancedChartProps {
  className?: string;
  defaultSymbol?: string;
  height?: number | string;
}

export function TradingViewAdvancedChart({
  className = "",
  defaultSymbol = "BSE:SENSEX",
  height = 560,
}: TradingViewAdvancedChartProps) {
  const config = {
    autosize: true,
    symbol: defaultSymbol,
    interval: "D",
    timezone: "Asia/Kolkata",
    style: "1",
    locale: "en",
    enable_publishing: false,
    allow_symbol_change: true,
    calendar: false,
    support_host: "https://www.tradingview.com",
    hide_top_toolbar: false,
    hide_legend: false,
    save_image: false,
    hide_volume: false,
    studies: ["STD;Volume@tv-basicstudies"],
  };

  return (
    <div className={className}>
      <TradingViewWidget
        scriptSrc="https://s3.tradingview.com/external-embedding/embed-widget-advanced-chart.js"
        config={config}
        height={height}
        title="Interactive Advanced Chart"
      />
    </div>
  );
}
