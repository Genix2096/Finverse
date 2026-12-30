import type { Metadata } from "next";
import { loadPageData } from "@/lib/server-fetch";
import type { Category } from "@/types/learn";

interface Props {
  params: Promise<{ category: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { category: slug } = await params;
  const category = await loadPageData<Category>(`/categories/${slug}`);
  return category ? { title: category.name, description: category.description } : { title: "Lessons" };
}

export { default } from "./_page";
