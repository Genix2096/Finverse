import { Metadata } from "next";
import { getCategories, getLessons } from "@/lib/learn-api";
import CurriculumHubClient from "./CurriculumHubClient";
import type { Category, LessonSummary } from "@/types/learn";

export const metadata: Metadata = {
  title: "Curriculum Hub | FinVerse",
  description:
    "Explore structured finance lessons across 16 core tracks — from budgeting basics to advanced wealth building.",
};

export const dynamic = "force-dynamic";

async function fetchData(): Promise<{
  categories: Category[];
  recent: LessonSummary[];
}> {
  try {
    const [categories, recent] = await Promise.all([
      getCategories(),
      getLessons({ size: 6 }),
    ]);
    return { categories: categories || [], recent: recent || [] };
  } catch {
    return { categories: [], recent: [] };
  }
}

export default async function LearnPage() {
  const { categories, recent } = await fetchData();

  return (
    <CurriculumHubClient
      initialCategories={categories}
      initialRecent={recent}
    />
  );
}
