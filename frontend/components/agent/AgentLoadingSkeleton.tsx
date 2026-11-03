"use client";

export default function AgentLoadingSkeleton() {
  return (
    <div className="space-y-6 animate-pulse">
      {/* Hero skeleton */}
      <div className="h-44 rounded-2xl bg-card border border-border" />

      {/* Cards row */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        {[...Array(3)].map((_, i) => (
          <div
            key={i}
            className="h-44 rounded-2xl bg-card border border-border"
          />
        ))}
      </div>

      {/* Daily plan skeleton */}
      <div className="h-60 rounded-2xl bg-card border border-border" />

      {/* History skeleton */}
      <div className="space-y-3">
        {[...Array(4)].map((_, i) => (
          <div
            key={i}
            className="h-16 rounded-xl bg-card border border-border"
          />
        ))}
      </div>
    </div>
  );
}
