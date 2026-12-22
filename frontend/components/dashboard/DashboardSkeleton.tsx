import { Skeleton, SkeletonCard } from "@/components/ui/Skeleton";

/** Same grid and card heights as DashboardClient */
export function DashboardSkeleton() {
  return (
    <div className="space-y-6">
      <div className="flex flex-col gap-4 md:flex-row md:items-center md:justify-between">
        <div>
          <Skeleton className="h-9 w-72 max-w-full" />
          <Skeleton className="mt-2 h-5 w-96 max-w-full" />
        </div>
        <div className="flex gap-3">
          <Skeleton className="h-10 w-32 rounded-lg" />
          <Skeleton className="h-10 w-40 rounded-lg" />
        </div>
      </div>

      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 xl:grid-cols-4">
        {Array.from({ length: 4 }, (_, i) => (
          <SkeletonCard key={i} className="p-5 sm:p-5">
            <Skeleton className="h-5 w-28" />
            <Skeleton className="mt-2 h-9 w-24" />
            <Skeleton className="mt-4 h-1.5 w-full rounded-full" />
            <Skeleton className="mt-3 h-5 w-44 max-w-full" />
          </SkeletonCard>
        ))}
      </div>

      <div className="grid grid-cols-1 gap-4 lg:grid-cols-3">
        <SkeletonCard className="min-h-80 lg:col-span-2">
          <Skeleton className="h-7 w-44" />
          <Skeleton className="mt-4 h-7 w-24" />
          <Skeleton className="mt-3 h-8 w-3/5" />
          <Skeleton className="mt-2 h-5 w-4/5" />
          <Skeleton className="mt-6 h-2 w-full rounded-full" />
          <Skeleton className="mt-2 h-5 w-40" />
          <div className="mt-6 flex gap-3">
            <Skeleton className="h-10 w-36 rounded-lg" />
            <Skeleton className="h-10 w-32 rounded-lg" />
          </div>
        </SkeletonCard>
        <SkeletonCard className="flex min-h-80 flex-col">
          <Skeleton className="h-7 w-28" />
          <div className="mt-4 flex flex-1 items-end gap-3">
            {[45, 70, 30, 85, 55, 65, 40].map((height, i) => (
              <Skeleton key={i} className="flex-1" style={{ height: `${height}%` }} />
            ))}
          </div>
          <Skeleton className="mt-4 h-5 w-40" />
        </SkeletonCard>
      </div>

      <div className="grid grid-cols-1 gap-4 lg:grid-cols-3">
        <SkeletonCard className="lg:col-span-2">
          <Skeleton className="h-7 w-36" />
          {Array.from({ length: 5 }, (_, i) => (
            <div key={i} className="mt-5 flex items-center justify-between gap-4">
              <Skeleton className="h-11 w-3/5" />
              <Skeleton className="h-6 w-16" />
            </div>
          ))}
        </SkeletonCard>
        <SkeletonCard>
          <Skeleton className="h-7 w-28" />
          {Array.from({ length: 5 }, (_, i) => (
            <div key={i} className="mt-4 flex items-center gap-3">
              <Skeleton className="h-8 w-8 rounded-full" />
              <Skeleton className="h-11 flex-1" />
            </div>
          ))}
        </SkeletonCard>
      </div>
    </div>
  );
}
