"use client";

import React, { useEffect, useRef, useState, useId } from "react";
import { useTheme } from "next-themes";

interface TradingViewWidgetProps {
  scriptSrc: string;
  config: Record<string, unknown>;
  height?: number | string;
  className?: string;
  title?: string;
}

export function TradingViewWidget({
  scriptSrc,
  config,
  height = 400,
  className = "",
  title,
}: TradingViewWidgetProps) {
  const containerRef = useRef<HTMLDivElement>(null);
  const [mounted, setMounted] = useState(false);
  const [loaded, setLoaded] = useState(false);
  const { resolvedTheme } = useTheme();
  const id = useId();

  useEffect(() => {
    setMounted(true);
  }, []);

  const effectiveTheme = resolvedTheme === "light" ? "light" : "dark";

  useEffect(() => {
    // Prevent premature initialization before client mount and resolvedTheme detection
    if (!mounted || !resolvedTheme || !containerRef.current) return;

    const container = containerRef.current;
    container.innerHTML = "";
    setLoaded(false);

    // Create the outer tradingview widget container
    const widgetOuter = document.createElement("div");
    widgetOuter.className = "tradingview-widget-container";
    widgetOuter.style.width = "100%";
    widgetOuter.style.height = typeof height === "number" ? `${height}px` : height;

    const widgetInner = document.createElement("div");
    widgetInner.className = "tradingview-widget-container__widget";
    widgetInner.style.width = "100%";
    widgetInner.style.height = "100%";
    widgetOuter.appendChild(widgetInner);

    // Merge config with centralized theme parameters:
    // - Most widgets use `colorTheme`
    // - Advanced chart uses `theme`
    // - Forex cross rates uses `backgroundColor`
    const isForexCrossRates = scriptSrc.includes("embed-widget-forex-cross-rates.js");
    const mergedConfig: Record<string, unknown> = {
      ...config,
      colorTheme: effectiveTheme,
      theme: effectiveTheme,
      ...(isForexCrossRates
        ? {
            backgroundColor: effectiveTheme === "dark" ? "#111111" : "#ffffff",
          }
        : {}),
    };

    const script = document.createElement("script");
    script.type = "text/javascript";
    script.src = scriptSrc;
    script.async = true;
    script.innerHTML = JSON.stringify(mergedConfig);

    script.onload = () => {
      setLoaded(true);
    };

    widgetOuter.appendChild(script);
    container.appendChild(widgetOuter);

    // Timeout fallback to clear skeleton if script load event doesn't fire
    const timer = setTimeout(() => {
      setLoaded(true);
    }, 1200);

    return () => {
      clearTimeout(timer);
      container.innerHTML = "";
    };
  }, [mounted, resolvedTheme, scriptSrc, JSON.stringify(config), height, effectiveTheme]);

  const heightStyle = typeof height === "number" ? `${height}px` : height;

  return (
    <div
      className={`relative w-full rounded-2xl overflow-hidden bg-card border border-border shadow-sm ${className}`}
      style={{ minHeight: heightStyle }}
    >
      {title && <div className="sr-only">{title}</div>}

      {/* Loading Skeleton Placeholder */}
      {(!mounted || !resolvedTheme || !loaded) && (
        <div
          className="absolute inset-0 flex flex-col items-center justify-center bg-card/90 backdrop-blur-xs z-10 p-6 text-center transition-opacity duration-300"
          style={{ height: heightStyle }}
          aria-hidden="true"
        >
          <div className="w-8 h-8 rounded-full border-2 border-primary border-t-transparent animate-spin mb-3" />
          <p className="text-xs font-medium text-muted-foreground animate-pulse">
            Loading market data…
          </p>
        </div>
      )}

      {/* Widget Target Container */}
      <div
        id={`tv-widget-${id.replace(/:/g, "")}`}
        ref={containerRef}
        className="w-full h-full"
        style={{ height: heightStyle }}
      />
    </div>
  );
}
