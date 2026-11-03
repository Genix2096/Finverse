"use client";

export function DictionaryTermSkeleton() {
  return (
    <div className="flex items-start gap-4 p-4 rounded-xl border border-border bg-card animate-pulse">
      <div className="w-10 h-10 rounded-lg bg-secondary shrink-0" />
      <div className="flex-1 space-y-2">
        <div className="h-4 w-1/3 bg-secondary rounded" />
        <div className="h-3 w-4/5 bg-secondary/70 rounded" />
        <div className="h-3 w-3/5 bg-secondary/70 rounded" />
        <div className="flex gap-2">
          <div className="h-4 w-16 bg-secondary rounded-full" />
          <div className="h-4 w-12 bg-secondary rounded-full" />
        </div>
      </div>
    </div>
  );
}

export function DictionaryCategorySkeleton() {
  return (
    <div className="p-4 rounded-xl border border-border bg-card animate-pulse">
      <div className="flex items-center gap-3">
        <div className="w-8 h-8 rounded-lg bg-secondary" />
        <div className="space-y-1.5 flex-1">
          <div className="h-4 w-24 bg-secondary rounded" />
          <div className="h-3 w-16 bg-secondary/70 rounded" />
        </div>
      </div>
    </div>
  );
}

export function DictionaryDetailSkeleton() {
  return (
    <div className="max-w-3xl mx-auto space-y-6 animate-pulse">
      {/* Breadcrumb */}
      <div className="flex gap-2">
        <div className="h-4 w-20 bg-secondary rounded" />
        <div className="h-4 w-4 bg-secondary/70 rounded" />
        <div className="h-4 w-24 bg-secondary rounded" />
      </div>

      {/* Term header */}
      <div className="space-y-3">
        <div className="h-9 w-48 bg-secondary rounded-lg" />
        <div className="flex gap-2">
          <div className="h-5 w-20 bg-secondary rounded-full" />
          <div className="h-5 w-24 bg-secondary rounded-full" />
        </div>
      </div>

      {/* Short definition */}
      <div className="p-5 rounded-xl border border-border bg-card space-y-2">
        <div className="h-4 w-full bg-secondary rounded" />
        <div className="h-4 w-4/5 bg-secondary rounded" />
      </div>

      {/* Full definition */}
      <div className="space-y-2">
        {[1, 2, 3, 4].map((i) => (
          <div key={i} className="h-4 bg-secondary/70 rounded" style={{ width: `${90 - i * 5}%` }} />
        ))}
      </div>

      {/* Example */}
      <div className="p-5 rounded-xl border border-border bg-card space-y-2">
        <div className="h-4 w-20 bg-secondary rounded" />
        <div className="h-4 w-full bg-secondary rounded" />
        <div className="h-4 w-3/4 bg-secondary rounded" />
      </div>
    </div>
  );
}
