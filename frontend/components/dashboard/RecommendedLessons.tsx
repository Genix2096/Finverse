import { ButtonLink } from "@/components/ui/Button";
import { Progress } from "@/components/ui/Progress";
import type { Recommendation } from "@/types/dashboard";
import { DashboardCard } from "./DashboardCard";

export default function RecommendedLessons({ recommendation }: { recommendation: Recommendation | null }) {
  const lesson = recommendation?.nextLesson;

  if (!recommendation || !lesson) {
    return (
      <DashboardCard title="Recommended lesson">
        <p className="text-muted-foreground">Choose a roadmap and your next lesson will show up here.</p>
        <div className="mt-auto pt-6">
          <ButtonLink href="/roadmap" variant="outline">Choose a roadmap</ButtonLink>
        </div>
      </DashboardCard>
    );
  }

  return (
    <DashboardCard title="Recommended lesson">
      <h3 className="font-semibold text-foreground">{lesson.title}</h3>
      <p className="mt-1 line-clamp-2 text-sm text-muted-foreground">{lesson.description}</p>
      <div className="mt-5 flex items-baseline justify-between gap-3 text-sm text-muted-foreground">
        <span className="truncate">{recommendation.pathTitle}</span>
        <span className="shrink-0 font-mono">
          {recommendation.completedNodes} / {recommendation.totalNodes}
        </span>
      </div>
      <Progress
        value={recommendation.progressPercentage}
        aria-label={`${recommendation.pathTitle} progress`}
        className="mt-2 h-1.5 bg-primary-tint"
        indicatorClassName="rounded-full"
      />
      <div className="mt-auto pt-6">
        <ButtonLink href={`/learn/${lesson.categorySlug}/${lesson.slug}`} variant="outline">
          Start lesson
        </ButtonLink>
      </div>
    </DashboardCard>
  );
}
