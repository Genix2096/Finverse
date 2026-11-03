import type { Metadata } from "next";

interface Props {
  params: Promise<{ slug: string }>;
}

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  const { slug } = await params;
  // Decode readable title from slug for SEO fallback
  const readableTitle = slug
    .split("-")
    .map((w) => w.charAt(0).toUpperCase() + w.slice(1))
    .join(" ");

  return {
    title: `${readableTitle} | FinVerse Community`,
    description: `Join the discussion: ${readableTitle}. Learn finance, ask questions, and get answers from the FinVerse community.`,
    openGraph: {
      title: `${readableTitle} | FinVerse Community`,
      type: "article",
    },
  };
}

export { default } from "./_page";
