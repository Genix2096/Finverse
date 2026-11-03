"use client";

export function NewsCardSkeleton() {
  return (
    <div className="rounded-2xl bg-card border border-border p-5 animate-pulse">
      <div className="flex items-center gap-2 mb-3">
        <div className="h-3 w-20 rounded-full bg-secondary" />
        <div className="h-3 w-14 rounded-full bg-secondary/80" />
      </div>
      <div className="h-5 w-full rounded bg-secondary mb-2" />
      <div className="h-5 w-3/4 rounded bg-secondary mb-4" />
      <div className="h-3 w-full rounded bg-secondary/80 mb-1.5" />
      <div className="h-3 w-5/6 rounded bg-secondary/80 mb-4" />
      <div className="flex gap-2">
        <div className="h-6 w-20 rounded-full bg-secondary/80" />
        <div className="h-6 w-16 rounded-full bg-secondary/60" />
      </div>
    </div>
  );
}

export function NewsGridSkeleton({ count = 6 }: { count?: number }) {
  return (
    <div className="grid md:grid-cols-2 xl:grid-cols-3 gap-5">
      {Array.from({ length: count }).map((_, i) => (
        <NewsCardSkeleton key={i} />
      ))}
    </div>
  );
}

export function NewsDetailSkeleton() {
  return (
    <div className="max-w-3xl mx-auto animate-pulse space-y-6">
      <div className="h-4 w-32 rounded bg-secondary" />
      <div className="space-y-3">
        <div className="h-8 w-full rounded bg-secondary" />
        <div className="h-8 w-5/6 rounded bg-secondary" />
      </div>
      <div className="flex gap-3">
        <div className="h-5 w-24 rounded-full bg-secondary" />
        <div className="h-5 w-20 rounded-full bg-secondary/80" />
      </div>
      <div className="h-[300px] rounded-2xl bg-secondary" />
      <div className="space-y-2">
        {Array.from({ length: 6 }).map((_, i) => (
          <div key={i} className="h-4 rounded bg-secondary/80" style={{ width: `${80 + (i % 3) * 7}%` }} />
        ))}
      </div>
    </div>
  );
}
