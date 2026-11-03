import type { Metadata } from "next";
import { getTermDetail } from "@/lib/dictionary-api";
import { DictionaryTermDetailClient } from "./DictionaryTermDetailClient";

interface Props {
  params: Promise<{ slug: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  try {
    const { slug } = await params;
    const term = await getTermDetail(slug);
    return {
      title: `What is ${term.term}? | FinVerse Finance Dictionary`,
      description: term.shortDefinition,
      openGraph: {
        title: `${term.term} — FinVerse Finance Dictionary`,
        description: term.shortDefinition,
        type: "article",
      },
    };
  } catch {
    return {
      title: "Finance Dictionary | FinVerse",
      description: "Learn financial terminology with FinVerse",
    };
  }
}

export default async function DictionaryTermPage({ params }: Props) {
  const { slug } = await params;
  return <DictionaryTermDetailClient slug={slug} />;
}
