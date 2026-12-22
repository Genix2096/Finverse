import { Skeleton, SkeletonCard } from "@/components/ui/Skeleton";
import { LessonCardSkeleton } from "@/components/learn/SkeletonCard";
import { NewsCardSkeleton } from "@/components/news/NewsSkeleton";
import { DictionaryCategorySkeleton, DictionaryTermSkeleton, FeaturedTermsSkeleton } from "@/components/dictionary/DictionarySkeletons";
import { CommunityFeedSkeleton } from "@/components/community/CommunitySkeleton";
import { cn } from "@/lib/utils";

/**
 * One skeleton per page layout, used by loading.tsx and by pages that load
 * their data in the browser. Sizes follow the real pages, so change them together.
 */

const times = (n: number) => Array.from({ length: n }, (_, i) => i);

const PAGE = "space-y-6 sm:space-y-8";
const CARD_GRID = "grid grid-cols-1 gap-4 sm:grid-cols-2 sm:gap-5 xl:grid-cols-3";

/** The banner card at the top of most pages: chip, title, one line of text */
function BannerSkeleton({ className, children }: { className?: string; children?: React.ReactNode }) {
  return (
    <SkeletonCard className={cn("p-6 sm:p-8", className)}>
      <Skeleton className="h-[26px] w-40 rounded-full" />
      <Skeleton className="mt-2 h-8 w-80 max-w-full sm:h-9 lg:h-10" />
      <Skeleton className="mt-3 h-5 w-[28rem] max-w-full" />
      {children}
    </SkeletonCard>
  );
}

/** Any page without a layout of its own */
export function GenericPageSkeleton() {
  return (
    <div className={PAGE}>
      <BannerSkeleton />
      <SkeletonCard className="h-80" />
    </div>
  );
}

export function LearnSkeleton() {
  return (
    <div className={PAGE}>
      <BannerSkeleton>
        <Skeleton className="mt-1 h-5 w-96 max-w-full" />
        <Skeleton className="mt-7 h-6 w-[30rem] max-w-full" />
      </BannerSkeleton>
      <div className="grid grid-cols-2 gap-4 sm:gap-5 xl:grid-cols-4">
        {times(4).map((i) => (
          <SkeletonCard key={i} className="h-[136px] p-5 sm:p-5">
            <Skeleton className="h-4 w-24" />
            <Skeleton className="mt-8 h-8 w-14" />
          </SkeletonCard>
        ))}
      </div>
      <Skeleton className="h-12 w-72 max-w-full" />
      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 sm:gap-5 xl:grid-cols-4">
        {times(8).map((i) => (
          <SkeletonCard key={i} className="h-60 sm:p-6">
            <Skeleton className="h-11 w-11 rounded-xl" />
            <Skeleton className="mt-4 h-5 w-2/3" />
            <Skeleton className="mt-2 h-11 w-full" />
            <Skeleton className="mt-9 h-4 w-20" />
          </SkeletonCard>
        ))}
      </div>
    </div>
  );
}

/** A topic and its lesson list */
export function LessonListSkeleton() {
  return (
    <div className={PAGE}>
      <SkeletonCard className="p-6 sm:p-8">
        <Skeleton className="h-4 w-48" />
        <div className="mt-4 flex items-center gap-3.5">
          <Skeleton className="h-12 w-12 rounded-xl" />
          <Skeleton className="h-[52px] w-60 max-w-full" />
        </div>
        <Skeleton className="mt-3.5 h-5 w-[28rem] max-w-full" />
      </SkeletonCard>
      <div className="flex flex-wrap gap-3">
        <Skeleton className="h-10 min-w-[220px] flex-1 rounded-xl" />
        <Skeleton className="h-10 w-32 rounded-xl" />
        <Skeleton className="h-10 w-32 rounded-xl" />
      </div>
      <div className={CARD_GRID}>
        {times(6).map((i) => <LessonCardSkeleton key={i} />)}
      </div>
    </div>
  );
}

export function LessonSkeleton() {
  return (
    <div className={PAGE}>
      <SkeletonCard className="p-6 sm:p-8">
        <Skeleton className="h-4 w-72 max-w-full" />
        <Skeleton className="mt-4 h-[22px] w-56" />
        <Skeleton className="mt-3 h-9 w-3/5 lg:h-11" />
        <Skeleton className="mt-3 h-[26px] w-4/5" />
      </SkeletonCard>
      <div className="grid grid-cols-1 items-start gap-6 lg:grid-cols-12 lg:gap-8">
        <SkeletonCard className="space-y-4 p-6 sm:p-9 lg:col-span-8">
          <Skeleton className="mb-6 h-7 w-52" />
          {["100%", "92%", "97%", "60%"].map((width) => <Skeleton key={width} className="h-5" style={{ width }} />)}
          <Skeleton className="!mt-10 h-40 w-full rounded-xl" />
          {["95%", "100%", "88%", "45%"].map((width) => <Skeleton key={width} className="h-5" style={{ width }} />)}
        </SkeletonCard>
        <div className="space-y-5 lg:col-span-4">
          <SkeletonCard className="h-40" />
          <SkeletonCard className="h-40" />
        </div>
      </div>
    </div>
  );
}

export function QuizListSkeleton() {
  return (
    <div className={PAGE}>
      <BannerSkeleton />
      <div className="flex flex-col gap-3 sm:flex-row">
        <Skeleton className="h-[42px] flex-1 rounded-xl" />
        <Skeleton className="h-[42px] w-full rounded-xl sm:w-96" />
      </div>
      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 xl:grid-cols-3">
        {times(6).map((i) => (
          <SkeletonCard key={i} className="p-5 sm:p-5">
            <div className="mb-2.5 flex justify-between">
              <Skeleton className="h-[22px] w-24" />
              <Skeleton className="h-[22px] w-20" />
            </div>
            <Skeleton className="mb-3 h-[22px] w-2/3" />
            <div className="flex items-center justify-between border-t border-border pt-3.5">
              <Skeleton className="h-4 w-20" />
              <Skeleton className="h-7 w-20 rounded-xl" />
            </div>
          </SkeletonCard>
        ))}
      </div>
    </div>
  );
}

export function QuizSkeleton() {
  return (
    <div className="mx-auto max-w-3xl space-y-6 py-6 sm:py-8">
      <SkeletonCard className="p-6 sm:p-8">
        <Skeleton className="h-[22px] w-40 rounded-full" />
        <Skeleton className="mt-3 h-9 w-72 max-w-full" />
        <Skeleton className="mt-2 h-5 w-64" />
      </SkeletonCard>
      <SkeletonCard className="h-[98px]" />
      <SkeletonCard className="p-6 sm:p-8">
        <Skeleton className="h-[30px] w-44 rounded-full" />
        <Skeleton className="mt-6 h-8 w-4/5" />
        <div className="mt-6 grid gap-3">
          {times(4).map((i) => <Skeleton key={i} className="h-[68px] rounded-xl" />)}
        </div>
      </SkeletonCard>
    </div>
  );
}

export function NewsSkeleton() {
  return (
    <div>
      <div className="flex items-center gap-3">
        <Skeleton className="h-12 w-12 rounded-2xl" />
        <Skeleton className="h-14 w-72 max-w-full" />
      </div>
      <Skeleton className="mb-8 mt-4 h-12 w-[42rem] max-w-full" />
      <Skeleton className="h-11 max-w-xl rounded-xl" />
      <Skeleton className="mb-8 mt-4 h-10 rounded-xl" />
      <div className="grid grid-cols-1 gap-5 md:grid-cols-2 xl:grid-cols-3">
        {times(6).map((i) => <NewsCardSkeleton key={i} />)}
      </div>
    </div>
  );
}

export function ArticleSkeleton() {
  return (
    <div className={PAGE}>
      <Skeleton className="h-5 w-32" />
      <div className="grid grid-cols-1 gap-8 lg:grid-cols-[minmax(0,1fr)_320px]">
        <div className="space-y-6">
          <SkeletonCard className="p-6 sm:p-8">
            <Skeleton className="h-6 w-48" />
            <Skeleton className="mt-4 h-10 w-full" />
            <Skeleton className="mt-2 h-10 w-3/5" />
            <Skeleton className="mt-9 h-8 w-64 max-w-full" />
          </SkeletonCard>
          <SkeletonCard className="h-28" />
          <SkeletonCard className="h-40" />
        </div>
        <SkeletonCard className="h-64" />
      </div>
    </div>
  );
}

export function CalculatorsSkeleton() {
  return (
    <div className={PAGE}>
      <BannerSkeleton />
      <div className="grid grid-cols-2 gap-3 sm:gap-4 xl:grid-cols-4">
        {times(4).map((i) => (
          <SkeletonCard key={i} className="p-4 sm:p-5">
            <Skeleton className="h-9 w-9 rounded-xl" />
            <Skeleton className="mt-2.5 h-5 w-24" />
            <Skeleton className="mt-1 hidden h-10 w-full sm:block" />
          </SkeletonCard>
        ))}
      </div>
      <SkeletonCard className="p-6 sm:p-8">
        <Skeleton className="h-11 w-72 max-w-full" />
        <div className="mt-10 grid grid-cols-1 gap-6 lg:grid-cols-[minmax(0,1fr)_340px]">
          <div className="space-y-6">
            {times(3).map((i) => <Skeleton key={i} className="h-[70px]" />)}
          </div>
          <div className="space-y-4">
            <Skeleton className="h-40 rounded-xl" />
            <Skeleton className="h-72 rounded-xl" />
          </div>
        </div>
      </SkeletonCard>
    </div>
  );
}

export function DictionarySkeleton() {
  return (
    <div>
      <div className="flex flex-col items-center">
        <Skeleton className="h-12 w-12 rounded-xl" />
        <Skeleton className="mt-4 h-12 w-96 max-w-full" />
        <Skeleton className="mt-3 h-14 w-[36rem] max-w-full" />
        <Skeleton className="mb-10 mt-6 h-12 w-[42rem] max-w-full rounded-xl" />
      </div>
      <FeaturedTermsSkeleton />
      <div className="grid grid-cols-1 gap-8 lg:grid-cols-[260px_minmax(0,1fr)]">
        <div className="hidden space-y-2 lg:block">
          {times(6).map((i) => <DictionaryCategorySkeleton key={i} />)}
        </div>
        <div className="space-y-3">
          {times(8).map((i) => <DictionaryTermSkeleton key={i} />)}
        </div>
      </div>
    </div>
  );
}

/** The row of learning paths above the roadmap */
export function LearningPathsSkeleton() {
  return (
    <div className="mb-8">
      <Skeleton className="mb-3.5 h-6 w-32" />
      <div className="flex gap-3 overflow-hidden pb-2">
        {times(5).map((i) => (
          <SkeletonCard key={i} className="h-[131px] w-[200px] shrink-0 rounded-xl p-4 sm:p-4">
            <Skeleton className="h-8 w-8" />
            <Skeleton className="mt-2 h-[18px] w-36" />
            <Skeleton className="mt-2 h-4 w-20" />
          </SkeletonCard>
        ))}
      </div>
    </div>
  );
}

/** The part of the roadmap page that waits for data */
export function RoadmapSkeleton() {
  return (
    <div className="grid grid-cols-1 items-start gap-8 lg:grid-cols-[minmax(0,1fr)_340px]">
      <div>
        <Skeleton className="h-11 rounded-xl" />
        <Skeleton className="mt-6 h-12 w-72 max-w-full" />
        <Skeleton className="mt-3 h-14" />
        {times(5).map((i) => <SkeletonCard key={i} className="mt-6 h-[118px]" />)}
      </div>
      <div className="space-y-6">
        <SkeletonCard className="h-[365px]" />
        <SkeletonCard className="h-52" />
        <SkeletonCard className="h-40" />
      </div>
    </div>
  );
}

/** Levels, tabs and badges, below the achievements banner */
export function AchievementsSkeleton() {
  return (
    <div className={PAGE}>
      <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 sm:gap-5">
        {times(2).map((i) => (
          <SkeletonCard key={i} className="h-[175px]">
            <Skeleton className="h-12 w-36" />
            <Skeleton className="mt-8 h-1.5 w-full rounded-full" />
            <Skeleton className="mt-3 h-4 w-32" />
          </SkeletonCard>
        ))}
      </div>
      <div className="flex gap-2">
        <Skeleton className="h-[38px] w-36 rounded-xl" />
        <Skeleton className="h-[38px] w-44 rounded-xl" />
      </div>
      <div>
        <Skeleton className="mb-3.5 h-5 w-24" />
        <div className="grid grid-cols-2 gap-4 sm:grid-cols-3 lg:grid-cols-4">
          {times(4).map((i) => <SkeletonCard key={i} className="h-[118px]" />)}
        </div>
      </div>
    </div>
  );
}

export function CommunityPageSkeleton() {
  return (
    <div>
      <SkeletonCard className="mb-8 h-[270px] p-6 sm:p-8">
        <Skeleton className="h-8 w-44" />
        <Skeleton className="mt-4 h-10 w-80 max-w-full" />
        <Skeleton className="mt-3 h-12 w-[34rem] max-w-full" />
      </SkeletonCard>
      <Skeleton className="mb-6 h-11 rounded-xl" />
      <div className="flex flex-col gap-8 lg:flex-row">
        <div className="min-w-0 flex-1">
          <Skeleton className="h-10 w-96 max-w-full rounded-xl" />
          <Skeleton className="mb-5 mt-4 h-9 w-80 max-w-full rounded-xl" />
          <CommunityFeedSkeleton />
        </div>
        <SkeletonCard className="h-72 w-full shrink-0 lg:w-72" />
      </div>
    </div>
  );
}

export function ProfileSkeleton() {
  return (
    <div className="space-y-6">
      <SkeletonCard>
        <div className="flex flex-col items-center gap-5 sm:flex-row">
          <Skeleton className="h-[120px] w-[120px] shrink-0 rounded-full" />
          <div className="flex w-full flex-col items-center sm:items-start">
            <Skeleton className="h-9 w-56 max-w-full" />
            <Skeleton className="mt-2 h-5 w-72 max-w-full" />
            <Skeleton className="mt-4 h-8 w-60 max-w-full" />
          </div>
        </div>
        <div className="mt-6 grid grid-cols-1 gap-3 sm:grid-cols-3">
          {times(3).map((i) => <Skeleton key={i} className="h-[110px] rounded-xl" />)}
        </div>
        <Skeleton className="mt-4 h-5 w-[34rem] max-w-full" />
      </SkeletonCard>
      <SkeletonCard>
        <Skeleton className="h-7 w-40" />
        <Skeleton className="mt-1 h-5 w-80 max-w-full" />
        <Skeleton className="mt-4 h-[121px] rounded-xl sm:h-[155px]" />
        <Skeleton className="mt-4 h-4 w-52" />
      </SkeletonCard>
      <div className="grid grid-cols-1 items-start gap-6 xl:grid-cols-[minmax(0,1fr)_340px]">
        <div className="min-w-0 space-y-6">
          <SkeletonCard>
            <Skeleton className="h-7 w-24" />
            <Skeleton className="mt-1 h-5 w-72 max-w-full" />
            <div className="mt-4 grid grid-cols-1 gap-3 min-[420px]:grid-cols-2 md:grid-cols-3 2xl:grid-cols-4">
              {times(3).map((i) => <Skeleton key={i} className="h-[118px] rounded-xl" />)}
            </div>
          </SkeletonCard>
          <SkeletonCard>
            <Skeleton className="h-7 w-32" />
            <Skeleton className="mt-4 h-[68px] rounded-xl" />
          </SkeletonCard>
          <SkeletonCard>
            <Skeleton className="h-7 w-32" />
            <div className="mt-4 grid grid-cols-1 gap-3 sm:grid-cols-3">
              {times(3).map((i) => <Skeleton key={i} className="h-[110px] rounded-xl" />)}
            </div>
          </SkeletonCard>
        </div>
        <div className="min-w-0 space-y-6">
          <SkeletonCard className="h-[402px]">
            <Skeleton className="h-7 w-40" />
            <Skeleton className="mt-1 h-5 w-48" />
            {times(3).map((i) => <Skeleton key={i} className="mt-5 h-[58px] rounded-lg" />)}
          </SkeletonCard>
          <SkeletonCard className="h-[328px]">
            <Skeleton className="h-7 w-32" />
            <Skeleton className="mt-1 h-10 w-full" />
            <Skeleton className="mt-5 h-[58px] rounded-lg" />
          </SkeletonCard>
        </div>
      </div>
    </div>
  );
}
