"use client";

import { useEffect, useState } from "react";
import Link from "next/link";
import { ChevronRight } from "lucide-react";
import { ButtonLink } from "@/components/ui/Button";
import { Progress } from "@/components/ui/Progress";
import { getLessonsByCategory } from "@/lib/learn-api";
import type { LessonProgress } from "@/types/learn";
import type { Recommendation } from "@/types/dashboard";
import { CardLink, DashboardCard } from "./DashboardCard";

interface ContinueLearningProps {
  progress: LessonProgress[];
  recommendation: Recommendation | null;
}

/** Where the lesson sits in its topic, or null until that is known */
function useLessonPosition(categorySlug?: string, lessonSlug?: string) {
  const [position, setPosition] = useState<{ slug: string; text: string } | null>(null);

  useEffect(() => {
    if (!categorySlug || !lessonSlug) return;
    let current = true;
    getLessonsByCategory(categorySlug)
      .then((lessons) => {
        const index = lessons.findIndex((l) => l.slug === lessonSlug);
        if (current && index >= 0) {
          setPosition({ slug: lessonSlug, text: `Lesson ${index + 1} of ${lessons.length}` });
        }
      })
      .catch(() => {
        // The card works without it
      });
    return () => {
      current = false;
    };
  }, [categorySlug, lessonSlug]);

  return position?.slug === lessonSlug ? position?.text : null;
}

export default function ContinueLearning({ progress, recommendation }: ContinueLearningProps) {
  const inProgress = progress.filter((p) => !p.completed && p.lesson);
  const [current, ...others] = inProgress;
  const lesson = current?.lesson ?? recommendation?.nextLesson;
  const percent = current?.progressPercentage ?? 0;
  const position = useLessonPosition(lesson?.categorySlug, lesson?.slug);

  if (!lesson) {
    return (
      <DashboardCard title="Continue learning">
        <p className="max-w-prose text-muted-foreground">
          You have no lessons in progress. Pick one from the curriculum, or follow a roadmap.
        </p>
        <div className="mt-auto flex flex-wrap gap-3 pt-6">
          <ButtonLink href="/learn">Browse the curriculum</ButtonLink>
          <ButtonLink href="/roadmap" variant="outline">View roadmap</ButtonLink>
        </div>
      </DashboardCard>
    );
  }

  const minutesLeft = Math.max(1, Math.round(lesson.estimatedReadingTime * (1 - percent / 100)));
  const timeLeft = `${minutesLeft} min${current ? " left" : ""}`;

  return (
    <DashboardCard
      title={current ? "Continue learning" : "Start your next lesson"}
      aside={<CardLink href="/learn">All lessons</CardLink>}
    >
      <span className="self-start rounded-md bg-primary-tint px-2.5 py-1 text-sm font-medium text-primary-tint-foreground">
        {lesson.categoryName}
      </span>
      <h3 className="mt-3 text-2xl font-semibold text-foreground">{lesson.title}</h3>
      <p className="mt-2 line-clamp-2 max-w-prose text-muted-foreground">{lesson.description}</p>

      <Progress
        value={percent}
        aria-label="Lesson progress"
        className="mt-6 h-2 bg-primary-tint"
        indicatorClassName="rounded-full"
      />
      <p className="mt-2 text-sm text-muted-foreground">
        {position ? `${position}, ${timeLeft}` : timeLeft}
      </p>

      <div className="mt-auto flex flex-wrap gap-3 pt-6">
        <ButtonLink href={`/learn/${lesson.categorySlug}/${lesson.slug}`}>
          {current ? "Resume lesson" : "Start lesson"}
        </ButtonLink>
        <ButtonLink href="/roadmap" variant="outline">View roadmap</ButtonLink>
      </div>

      {others.length > 0 && (
        <ul className="mt-6 border-t border-border pt-2" aria-label="Also in progress">
          {others.slice(0, 2).map((p) => (
            <li key={p.lessonId}>
              <Link
                href={`/learn/${p.lesson.categorySlug}/${p.lesson.slug}`}
                className="pressable -mx-2 flex items-center gap-3 rounded-lg px-2 py-2 text-sm hover:bg-secondary/60"
              >
                <span className="min-w-0 flex-1 truncate text-foreground">{p.lesson.title}</span>
                <span className="font-mono text-muted-foreground">{p.progressPercentage}%</span>
                <ChevronRight size={16} aria-hidden="true" className="text-muted-foreground" />
              </Link>
            </li>
          ))}
        </ul>
      )}
    </DashboardCard>
  );
}
