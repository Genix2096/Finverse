"use client";

import React from "react";
import { TradingViewWidget } from "./TradingViewWidget";

interface TradingViewForexCrossRatesProps {
  className?: string;
  height?: number | string;
}

export function TradingViewForexCrossRates({
  className = "",
  height = 560,
}: TradingViewForexCrossRatesProps) {
  const config = {
    width: "100%",
    height: "100%",
    currencies: ["INR", "USD", "EUR", "GBP", "JPY"],
    locale: "en",
  };

  return (
    <div className={className}>
      <TradingViewWidget
        scriptSrc="https://s3.tradingview.com/external-embedding/embed-widget-forex-cross-rates.js"
        config={config}
        height={height}
        title="Forex Cross Rates Table"
      />
    </div>
  );
}
