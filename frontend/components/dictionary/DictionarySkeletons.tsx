import { Skeleton, SkeletonCard } from "@/components/ui/Skeleton";

export function DictionaryTermSkeleton() {
  return (
    <div className="flex items-start gap-4 p-4 rounded-xl border border-border bg-card">
      <Skeleton className="w-10 h-10 rounded-lg shrink-0" />
      <div className="flex-1 space-y-2">
        <Skeleton className="h-4 w-1/3" />
        <Skeleton className="h-3 w-4/5" />
        <Skeleton className="h-3 w-3/5" />
        <div className="flex gap-2">
          <Skeleton className="h-4 w-16 rounded-full" />
          <Skeleton className="h-4 w-12 rounded-full" />
        </div>
      </div>
    </div>
  );
}

export function DictionaryCategorySkeleton() {
  return (
    <div className="w-44 shrink-0 p-4 rounded-2xl border border-border bg-card lg:w-full">
      <div className="flex items-center gap-3">
        <Skeleton className="w-8 h-8 rounded-lg" />
        <div className="space-y-1.5 flex-1">
          <Skeleton className="h-4 w-24" />
          <Skeleton className="h-3 w-16" />
        </div>
      </div>
    </div>
  );
}

export function DictionaryDetailSkeleton() {
  return (
    <div className="max-w-3xl mx-auto space-y-6">
      {/* Breadcrumb */}
      <div className="flex gap-2">
        <Skeleton className="h-4 w-20" />
        <Skeleton className="h-4 w-4" />
        <Skeleton className="h-4 w-24" />
      </div>

      {/* Term header */}
      <div className="space-y-3">
        <Skeleton className="h-9 w-48 rounded-lg" />
        <div className="flex gap-2">
          <Skeleton className="h-5 w-20 rounded-full" />
          <Skeleton className="h-5 w-24 rounded-full" />
        </div>
      </div>

      {/* Short definition */}
      <div className="p-5 rounded-xl border border-border bg-card space-y-2">
        <Skeleton className="h-4 w-full" />
        <Skeleton className="h-4 w-4/5" />
      </div>

      {/* Full definition */}
      <div className="space-y-2">
        {[1, 2, 3, 4].map((i) => (
          <Skeleton key={i} className="h-4  rounded" style={{ width: `${90 - i * 5}%` }} />
        ))}
      </div>

      {/* Example */}
      <div className="p-5 rounded-xl border border-border bg-card space-y-2">
        <Skeleton className="h-4 w-20" />
        <Skeleton className="h-4 w-full" />
        <Skeleton className="h-4 w-3/4" />
      </div>
    </div>
  );
}

/** Matches the "Featured Key Terms" row, which holds up to eight cards */
export function FeaturedTermsSkeleton() {
  return (
    <div className="mb-12">
      <Skeleton className="mb-5 h-7 w-56" />
      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 xl:grid-cols-4">
        {Array.from({ length: 8 }, (_, i) => (
          <SkeletonCard key={i} className="p-5 sm:p-5">
            <Skeleton className="h-8 w-8" />
            <Skeleton className="mt-3 h-5 w-32 max-w-full" />
            <Skeleton className="mt-1 h-[58px] w-full" />
            <Skeleton className="mt-7 h-4 w-20" />
          </SkeletonCard>
        ))}
      </div>
    </div>
  );
}
