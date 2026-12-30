import type { Metadata } from "next";
import { loadPageData } from "@/lib/server-fetch";
import type { LessonDetail } from "@/types/learn";

interface Props {
  params: Promise<{ lesson: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { lesson: slug } = await params;
  const lesson = await loadPageData<LessonDetail>(`/lessons/${slug}`);
  return lesson ? { title: lesson.title, description: lesson.description } : { title: "Lesson" };
}

export { default } from "./_page";
