import { Skeleton, SkeletonCard } from "@/components/ui/Skeleton";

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
