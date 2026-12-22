import { Skeleton, SkeletonCard } from "@/components/ui/Skeleton";

/** The four figures and the summary line inside the header card */
export function AgentMetricsSkeleton() {
  return (
    <div className="space-y-6">
      <div className="grid grid-cols-1 gap-4 border-t border-border pt-4 sm:grid-cols-2 lg:grid-cols-4">
        {[0, 1, 2, 3].map((i) => (
          <SkeletonCard key={i} className="rounded-xl p-4 sm:p-5">
            <Skeleton className="mb-2 h-4 w-24" />
            <Skeleton className="h-[22px] w-32" />
            <Skeleton className="mt-1 h-4 w-40 max-w-full" />
          </SkeletonCard>
        ))}
      </div>
      <Skeleton className="h-12 rounded-xl" />
    </div>
  );
}

/** Recommendations on the left, today's plan and the history on the right */
export default function AgentLoadingSkeleton() {
  return (
    <div className="grid grid-cols-1 gap-6 lg:grid-cols-12">
      <div className="space-y-5 lg:col-span-7">
        <div>
          <Skeleton className="mb-2.5 h-4 w-48" />
          <SkeletonCard className="p-5 sm:p-5">
            <div className="flex gap-3.5">
              <Skeleton className="h-10 w-10 shrink-0 rounded-xl" />
              <div className="flex-1">
                <Skeleton className="h-[22px] w-44" />
                <Skeleton className="mt-1.5 h-6 w-4/5" />
                <Skeleton className="mt-1 h-10 w-full" />
              </div>
            </div>
            <Skeleton className="mt-3.5 h-28 rounded-xl" />
            <Skeleton className="mt-4 h-9 w-36 rounded-xl" />
          </SkeletonCard>
        </div>
        {[0, 1].map((i) => <SkeletonCard key={i} className="h-36" />)}
      </div>
      <div className="space-y-6 lg:col-span-5">
        <SkeletonCard className="h-72" />
        <SkeletonCard className="h-56" />
      </div>
    </div>
  );
}
