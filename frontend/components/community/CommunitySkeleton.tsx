export function CommunityFeedSkeleton() {
  return (
    <div className="flex flex-col gap-3">
      {Array.from({ length: 5 }).map((_, i) => (
        <div
          key={i}
          className="animate-pulse rounded-2xl border border-border bg-card p-5"
        >
          {/* Badge row */}
          <div className="flex gap-2 mb-3">
            <div className="h-5 w-16 rounded-md bg-secondary" />
            <div className="h-5 w-24 rounded-md bg-secondary" />
          </div>
          {/* Title */}
          <div className="h-5 w-3/4 rounded-lg bg-secondary mb-2" />
          {/* Preview */}
          <div className="space-y-1.5 mb-4">
            <div className="h-3.5 w-full rounded bg-secondary/80" />
            <div className="h-3.5 w-4/5 rounded bg-secondary/80" />
          </div>
          {/* Footer */}
          <div className="flex justify-between">
            <div className="flex items-center gap-2">
              <div className="h-7 w-7 rounded-full bg-secondary" />
              <div className="h-3 w-24 rounded bg-secondary/80" />
            </div>
            <div className="flex items-center gap-3">
              <div className="h-3 w-8 rounded bg-secondary/80" />
              <div className="h-3 w-8 rounded bg-secondary/80" />
              <div className="h-3 w-8 rounded bg-secondary/80" />
            </div>
          </div>
        </div>
      ))}
    </div>
  );
}

export function CommunityPostDetailSkeleton() {
  return (
    <div className="animate-pulse">
      <div className="h-4 w-48 rounded bg-secondary mb-6" />
      <div className="h-8 w-3/4 rounded-lg bg-secondary mb-3" />
      <div className="flex gap-3 mb-6">
        <div className="h-5 w-20 rounded-md bg-secondary" />
        <div className="h-5 w-28 rounded-md bg-secondary" />
      </div>
      <div className="space-y-2 mb-8">
        {Array.from({ length: 6 }).map((_, i) => (
          <div key={i} className={`h-3.5 rounded bg-secondary/80 ${i === 5 ? "w-2/3" : "w-full"}`} />
        ))}
      </div>
      <div className="h-px bg-border mb-6" />
      {Array.from({ length: 3 }).map((_, i) => (
        <div key={i} className="mb-4 rounded-xl border border-border bg-card p-4">
          <div className="flex gap-3 mb-3">
            <div className="h-8 w-8 rounded-full bg-secondary" />
            <div>
              <div className="h-3.5 w-24 rounded bg-secondary mb-1" />
              <div className="h-3 w-16 rounded bg-secondary/80" />
            </div>
          </div>
          <div className="space-y-1.5">
            <div className="h-3.5 w-full rounded bg-secondary/80" />
            <div className="h-3.5 w-4/5 rounded bg-secondary/80" />
          </div>
        </div>
      ))}
    </div>
  );
}

export default function CommunitySkeleton() {
  return <CommunityFeedSkeleton />;
}
