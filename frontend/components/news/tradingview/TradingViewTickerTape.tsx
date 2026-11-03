"use client";

import React from "react";
import { TradingViewWidget } from "./TradingViewWidget";

interface TradingViewTickerTapeProps {
  className?: string;
}

export function TradingViewTickerTape({ className = "" }: TradingViewTickerTapeProps) {
  const config = {
    symbols: [
      // Indian Benchmark Markets (BSE Index + High-liquidity Benchmark ETFs)
      { proName: "BSE:SENSEX", title: "S&P BSE SENSEX" },
      { proName: "BSE:NIFTYBEES", title: "NIFTY 50 (NiftyBeES)" },
      { proName: "BSE:BANKBEES", title: "BANK NIFTY (BankBeES)" },
      { proName: "BSE:BSE100", title: "BSE 100" },
      { proName: "BSE:BSE500", title: "BSE 500" },
      // International Markets
      { proName: "FOREXCOM:SPXUSD", title: "S&P 500" },
      { proName: "FOREXCOM:NSXUSD", title: "NASDAQ" },
      { proName: "FOREXCOM:DJI", title: "Dow Jones" },
      // Other Financial Instruments
      { proName: "TVC:GOLD", title: "Gold" },
      { proName: "TVC:USOIL", title: "Crude Oil" },
      { proName: "FX_IDC:USDINR", title: "USD/INR" },
      { proName: "BITSTAMP:BTCUSD", title: "Bitcoin" },
    ],
    showSymbolLogo: true,
    isTransparent: false,
    displayMode: "adaptive",
    locale: "en",
  };

  return (
    <div className={`w-full overflow-hidden ${className}`}>
      <TradingViewWidget
        scriptSrc="https://s3.tradingview.com/external-embedding/embed-widget-ticker-tape.js"
        config={config}
        height={50}
        className="!border-none !shadow-none !rounded-none"
        title="Live Financial Market Ticker"
      />
    </div>
  );
}
