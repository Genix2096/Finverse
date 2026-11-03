"use client";

import React from "react";
import type { NewsArticleSummary } from "@/types/news";
import { NewsCard } from "./NewsCard";
import {
  TradingViewMarketOverview,
  TradingViewAdvancedChart,
  TradingViewStockHeatmap,
  TradingViewForexCrossRates,
  TradingViewEconomicCalendar,
  TradingViewCryptoHeatmap,
} from "./tradingview";
import { Info, BarChart3, TrendingUp, Calendar, Activity, Coins, ShieldAlert } from "lucide-react";

const MARKET_EXPLANATIONS = [
  {
    emoji: "📉",
    topic: "Why markets fall",
    reasons: [
      "Rising interest rates (borrowing becomes expensive for corporations)",
      "High inflation eroding consumer purchasing power and margins",
      "RBI or global central bank policy tightening (liquidity reduction)",
      "Global market sell-offs (spillover and contagion effects)",
      "FII outflows (foreign institutional investors withdrawing capital)",
      "Geopolitical uncertainty, trade disputes, or supply disruptions",
    ],
  },
  {
    emoji: "📈",
    topic: "Why markets rise",
    reasons: [
      "Robust GDP expansion and corporate earnings growth",
      "Rate cuts or accommodative policy by RBI or US Federal Reserve",
      "FII / DII net inflows (domestic and foreign capital influx)",
      "Strong quarterly results and order books from index heavyweights",
      "Positive global cues (US and European equity indices gaining)",
      "Pro-growth fiscal policy, infrastructure capex, and structural reforms",
    ],
  },
];

interface MarketOverviewProps {
  marketNews?: NewsArticleSummary[];
}

export function MarketOverview({ marketNews = [] }: MarketOverviewProps) {
  return (
    <div className="space-y-10">
      {/* ── TradingView Data Transparency Notice ─────────────────────────── */}
      <div className="flex items-start gap-3 p-4 rounded-2xl bg-primary/5 border border-primary/20 backdrop-blur-xs">
        <Info className="w-5 h-5 text-primary shrink-0 mt-0.5" />
        <div className="text-xs sm:text-sm">
          <p className="font-semibold text-foreground">Market Data &amp; Transparency Disclosure</p>
          <p className="text-muted-foreground mt-0.5 leading-relaxed">
            Market data is powered by TradingView. Due to National Stock Exchange of India (NSE) license restrictions on public web embeds, direct NSE index symbols require enterprise exchange data agreements. FinVerse integrates official BSE benchmark indices (S&amp;P BSE SENSEX, BSE 100, BSE 500) alongside high-liquidity benchmark tracking instruments (NiftyBeES, BankBeES, ITBeES) to provide continuous, real-time market data across all dashboard widgets.
          </p>
        </div>
      </div>

      {/* ── Section 1: Advanced Interactive Chart ────────────────────────── */}
      <section className="space-y-3">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-2">
            <div className="w-8 h-8 rounded-lg bg-orange-500/10 border border-orange-500/20 flex items-center justify-center text-orange-500">
              <BarChart3 className="w-4 h-4" />
            </div>
            <div>
              <h2 className="text-lg font-bold text-foreground">Interactive Market Chart</h2>
              <p className="text-xs text-muted-foreground">
                Technical indicators, candlestick intervals, and symbol search (defaults to S&amp;P BSE SENSEX)
              </p>
            </div>
          </div>
          <span className="hidden sm:inline-flex text-[11px] font-mono px-2.5 py-1 rounded-md bg-secondary text-muted-foreground border border-border">
            BSE:SENSEX • Daily
          </span>
        </div>

        <TradingViewAdvancedChart
          defaultSymbol="BSE:SENSEX"
          height={560}
          className="w-full"
        />
      </section>

      {/* ── Section 2: Market Overview & Forex Cross Rates ─────────────────── */}
      <section className="space-y-4">
        <div className="flex items-center gap-2">
          <div className="w-8 h-8 rounded-lg bg-blue-500/10 border border-blue-500/20 flex items-center justify-center text-blue-500">
            <Activity className="w-4 h-4" />
          </div>
          <div>
            <h2 className="text-lg font-bold text-foreground">Market Performance Overview</h2>
            <p className="text-xs text-muted-foreground">
              Switch between Indian Indices, US Indices, Forex, Commodities, and Crypto
            </p>
          </div>
        </div>

        <div className="grid lg:grid-cols-12 gap-6 items-start">
          {/* Market Overview Tabs Widget */}
          <div className="lg:col-span-7 space-y-2.5">
            <div className="flex items-center justify-between px-1">
              <span className="text-xs font-semibold text-foreground flex items-center gap-1.5">
                📊 Multi-Asset Market Overview
              </span>
              <span className="text-[11px] text-muted-foreground">Indices • Forex • Commodities • Crypto</span>
            </div>
            <TradingViewMarketOverview height={560} />
          </div>

          {/* Forex Table Widget & Key Pairs */}
          <div className="lg:col-span-5 space-y-2.5">
            <div className="flex items-center justify-between px-1">
              <span className="text-xs font-semibold text-foreground flex items-center gap-1.5">
                💱 Currency Cross Rates
              </span>
              <span className="text-[11px] text-muted-foreground">USD • INR • EUR • GBP • JPY</span>
            </div>
            <TradingViewForexCrossRates height={560} />
          </div>
        </div>
      </section>

      {/* ── Section 3: Stock Heatmap & Economic Calendar ──────────────────── */}
      <section className="space-y-4">
        <div className="flex items-center gap-2">
          <div className="w-8 h-8 rounded-lg bg-emerald-500/10 border border-emerald-500/20 flex items-center justify-center text-emerald-500">
            <TrendingUp className="w-4 h-4" />
          </div>
          <div>
            <h2 className="text-lg font-bold text-foreground">Equities Heatmap &amp; Macro Calendar</h2>
            <p className="text-xs text-muted-foreground">
              Sector-wise stock movements and upcoming high-impact economic releases
            </p>
          </div>
        </div>

        <div className="grid lg:grid-cols-12 gap-6 items-start">
          {/* Stock Heatmap Widget */}
          <div className="lg:col-span-7">
            <TradingViewStockHeatmap height={560} />
          </div>

          {/* Economic Calendar Widget */}
          <div className="lg:col-span-5 space-y-2.5">
            <div className="flex items-center justify-between px-1">
              <span className="text-xs font-semibold text-foreground flex items-center gap-1.5">
                <Calendar className="w-3.5 h-3.5 text-primary" />
                Economic Calendar
              </span>
              <span className="text-[11px] text-muted-foreground">Global Announcements</span>
            </div>
            <TradingViewEconomicCalendar height={560} />
          </div>
        </div>
      </section>

      {/* ── Section 4: Cryptocurrency Market (Secondary) ─────────────────── */}
      <section className="space-y-3 pt-2">
        <div className="flex items-center justify-between">
          <div className="flex items-center gap-2">
            <div className="w-8 h-8 rounded-lg bg-yellow-500/10 border border-yellow-500/20 flex items-center justify-center text-yellow-500">
              <Coins className="w-4 h-4" />
            </div>
            <div>
              <h2 className="text-base font-bold text-foreground flex items-center gap-2">
                Digital Assets &amp; Cryptocurrencies
                <span className="text-[10px] font-normal uppercase tracking-wider px-2 py-0.5 rounded-full bg-secondary border border-border text-muted-foreground">
                  Secondary Market
                </span>
              </h2>
              <p className="text-xs text-muted-foreground">
                Performance breakdown of major digital tokens including Bitcoin, Ethereum, and Solana
              </p>
            </div>
          </div>
        </div>

        <TradingViewCryptoHeatmap height={400} />
      </section>

      {/* ── Section 5: Educational Explanations ───────────────────────────── */}
      <section className="space-y-4 pt-4">
        <div className="flex items-center gap-2">
          <div className="w-8 h-8 rounded-lg bg-amber-500/10 border border-amber-500/20 flex items-center justify-center text-amber-500">
            <ShieldAlert className="w-4 h-4" />
          </div>
          <div>
            <h2 className="text-lg font-bold text-foreground">Understanding Market Dynamics</h2>
            <p className="text-xs text-muted-foreground">
              Educational context behind common market upward and downward trends
            </p>
          </div>
        </div>

        <div className="grid md:grid-cols-2 gap-5">
          {MARKET_EXPLANATIONS.map((exp) => (
            <div
              key={exp.topic}
              className="rounded-2xl bg-card border border-border p-5 shadow-sm hover:border-border-strong transition-colors"
            >
              <h3 className="text-base font-bold text-foreground mb-2 flex items-center gap-2">
                <span>{exp.emoji}</span>
                <span>{exp.topic}</span>
              </h3>
              <p className="text-xs text-amber-500/90 dark:text-amber-400/80 mb-3 font-medium">
                ⚠️ POSSIBLE REASONS — not guaranteed direct causes
              </p>
              <ul className="space-y-2.5">
                {exp.reasons.map((r) => (
                  <li key={r} className="flex items-start gap-2.5 text-xs sm:text-sm text-muted-foreground">
                    <span className="text-primary mt-1 shrink-0">•</span>
                    <span>{r}</span>
                  </li>
                ))}
              </ul>
            </div>
          ))}
        </div>
      </section>

      {/* ── Section 6: Latest Market Intelligence News ─────────────────────── */}
      {marketNews.length > 0 && (
        <section className="space-y-4 pt-4">
          <div className="flex items-center justify-between">
            <div>
              <h2 className="text-lg font-bold text-foreground flex items-center gap-2">
                📰 Latest Market News &amp; Analysis
              </h2>
              <p className="text-xs text-muted-foreground">
                Real-time updates covering Indian markets, foreign bourses, and macro policy
              </p>
            </div>
          </div>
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
