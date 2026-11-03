"use client";

import React from "react";
import { TradingViewWidget } from "./TradingViewWidget";

interface TradingViewMarketOverviewProps {
  className?: string;
  height?: number | string;
}

export function TradingViewMarketOverview({
  className = "",
  height = 560,
}: TradingViewMarketOverviewProps) {
  const config = {
    colorTheme: "dark",
    dateRange: "12M",
    showChart: true,
    locale: "en",
    largeChartUrl: "",
    isTransparent: false,
    showSymbolLogo: true,
    showFloatingTooltip: true,
    width: "100%",
    height: "100%",
    tabs: [
      {
        title: "Indian Indices",
        symbols: [
          { s: "BSE:SENSEX", d: "S&P BSE SENSEX" },
          { s: "BSE:NIFTYBEES", d: "NIFTY 50 Benchmark (BeES)" },
          { s: "BSE:BANKBEES", d: "Banking Benchmark (BankBeES)" },
          { s: "BSE:ITBEES", d: "IT Benchmark (ITBeES)" },
          { s: "BSE:MID150BEES", d: "Midcap 150 Benchmark" },
          { s: "BSE:BSE100", d: "BSE 100 Index (Large-Cap)" },
          { s: "BSE:BSE500", d: "BSE 500 Index (Broad Market)" },
        ],
      },
      {
        title: "US Indices",
        symbols: [
          { s: "FOREXCOM:SPXUSD", d: "S&P 500" },
          { s: "FOREXCOM:NSXUSD", d: "NASDAQ 100" },
          { s: "FOREXCOM:DJI", d: "Dow Jones 30" },
          { s: "INDEX:RUT", d: "Russell 2000" },
        ],
      },
      {
        title: "Forex",
        symbols: [
          { s: "FX_IDC:USDINR", d: "USD / INR" },
          { s: "FX:EURUSD", d: "EUR / USD" },
          { s: "FX:GBPUSD", d: "GBP / USD" },
          { s: "FX:USDJPY", d: "USD / JPY" },
        ],
      },
      {
        title: "Commodities",
        symbols: [
          { s: "TVC:GOLD", d: "Gold (USD/oz)" },
          { s: "TVC:SILVER", d: "Silver (USD/oz)" },
          { s: "TVC:USOIL", d: "WTI Crude Oil" },
          { s: "TVC:UKOIL", d: "Brent Crude" },
        ],
      },
      {
        title: "Cryptocurrency",
        symbols: [
          { s: "BITSTAMP:BTCUSD", d: "Bitcoin (BTC)" },
          { s: "BITSTAMP:ETHUSD", d: "Ethereum (ETH)" },
          { s: "BINANCE:SOLUSDT", d: "Solana (SOL)" },
        ],
      },
    ],
  };

  return (
    <div className={className}>
      <TradingViewWidget
        scriptSrc="https://s3.tradingview.com/external-embedding/embed-widget-market-overview.js"
        config={config}
        height={height}
        title="Market Overview Dashboard"
      />
    </div>
  );
}
