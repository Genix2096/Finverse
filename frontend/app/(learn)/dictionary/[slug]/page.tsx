import type { Metadata } from "next";
import { loadPageData } from "@/lib/server-fetch";
import type { DictionaryTermDetail } from "@/types/dictionary";
import { DictionaryTermDetailClient } from "./DictionaryTermDetailClient";

interface Props {
  params: Promise<{ slug: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { slug } = await params;
  const term = await loadPageData<DictionaryTermDetail>(`/dictionary/${slug}`);
  if (!term) return { title: "Finance Dictionary" };

  return {
    title: `What is ${term.term}?`,
    description: term.shortDefinition,
    openGraph: {
      title: `${term.term} — FinVerse Finance Dictionary`,
      description: term.shortDefinition,
      type: "article",
    },
  };
}

export default async function DictionaryTermPage({ params }: Props) {
  const { slug } = await params;
  return <DictionaryTermDetailClient slug={slug} />;
}
