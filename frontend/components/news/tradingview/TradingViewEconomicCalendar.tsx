"use client";

import React from "react";
import { TradingViewWidget } from "./TradingViewWidget";

interface TradingViewEconomicCalendarProps {
  className?: string;
  height?: number | string;
}

export function TradingViewEconomicCalendar({
  className = "",
  height = 560,
}: TradingViewEconomicCalendarProps) {
  const config = {
    width: "100%",
    height: "100%",
    isTransparent: false,
    hideImportanceIndicator: false,
    autosize: false,
    importanceFilter: "0,1",
    currencyFilter: "INR,USD,EUR,GBP,JPY",
    locale: "en",
  };

  return (
    <div className={className}>
      <TradingViewWidget
        scriptSrc="https://s3.tradingview.com/external-embedding/embed-widget-events.js"
        config={config}
        height={height}
        title="Economic Events Calendar"
      />
    </div>
  );
}
