import { Skeleton, SkeletonCard } from "@/components/ui/Skeleton";

export function CategoryCardSkeleton() {
  return (
    <div className="p-6 rounded-xl border border-border bg-card flex flex-col gap-3">
      <Skeleton className="w-11 h-11 rounded-lg" />
      <Skeleton className="w-2/3 h-5" />
      <Skeleton className="w-full h-3.5" />
      <Skeleton className="w-4/5 h-3.5" />
      <Skeleton className="w-20 h-6 rounded-full" />
    </div>
  );
}

export function LessonCardSkeleton() {
  return (
    <SkeletonCard className="p-5 sm:p-5">
      <div className="mb-3 flex justify-between">
        <Skeleton className="h-[22px] w-24" />
        <Skeleton className="h-[22px] w-20" />
      </div>
      <Skeleton className="mb-2 h-[22px] w-2/3" />
      <Skeleton className="mb-4 h-[39px] w-full" />
      <div className="flex justify-between border-t border-border pt-3.5">
        <Skeleton className="h-4 w-20" />
        <Skeleton className="h-4 w-12" />
      </div>
    </SkeletonCard>
  );
}
