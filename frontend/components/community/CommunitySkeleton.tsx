import { Skeleton } from "@/components/ui/Skeleton";

export function CommunityFeedSkeleton() {
  return (
    <div className="flex flex-col gap-3">
      {Array.from({ length: 5 }).map((_, i) => (
        <div
          key={i}
          className="rounded-2xl border border-border bg-card p-5"
        >
          {/* Badge row */}
          <div className="flex gap-2 mb-3">
            <Skeleton className="h-5 w-16 rounded-md" />
            <Skeleton className="h-5 w-24 rounded-md" />
          </div>
          {/* Title */}
          <Skeleton className="h-5 w-3/4 rounded-lg mb-2" />
          {/* Preview */}
          <div className="space-y-1.5 mb-4">
            <Skeleton className="h-3.5 w-full" />
            <Skeleton className="h-3.5 w-4/5" />
          </div>
          {/* Footer */}
          <div className="flex justify-between">
            <div className="flex items-center gap-2">
              <Skeleton className="h-7 w-7 rounded-full" />
              <Skeleton className="h-3 w-24" />
            </div>
            <div className="flex items-center gap-3">
              <Skeleton className="h-3 w-8" />
              <Skeleton className="h-3 w-8" />
              <Skeleton className="h-3 w-8" />
            </div>
          </div>
        </div>
      ))}
    </div>
  );
}

export function CommunityPostDetailSkeleton() {
  return (
    <div>
      <Skeleton className="h-4 w-48 mb-6" />
      <Skeleton className="h-8 w-3/4 rounded-lg mb-3" />
      <div className="flex gap-3 mb-6">
        <Skeleton className="h-5 w-20 rounded-md" />
        <Skeleton className="h-5 w-28 rounded-md" />
      </div>
      <div className="space-y-2 mb-8">
        {Array.from({ length: 6 }).map((_, i) => (
          <Skeleton key={i} className={`h-3.5 ${i === 5 ? "w-2/3" : "w-full"}`} />
        ))}
      </div>
      <div className="h-px bg-border mb-6" />
      <RepliesSkeleton />
    </div>
  );
}

export function RepliesSkeleton() {
  return (
    <div>
      {Array.from({ length: 3 }).map((_, i) => (
        <div key={i} className="mb-4 rounded-xl border border-border bg-card p-4">
          <div className="flex gap-3 mb-3">
            <Skeleton className="h-8 w-8 rounded-full" />
            <div>
              <Skeleton className="h-3.5 w-24 mb-1" />
              <Skeleton className="h-3 w-16" />
            </div>
          </div>
          <div className="space-y-1.5">
            <Skeleton className="h-3.5 w-full" />
            <Skeleton className="h-3.5 w-4/5" />
          </div>
        </div>
      ))}
    </div>
  );
}

export default function CommunitySkeleton() {
  return <CommunityFeedSkeleton />;
}
