import type { Metadata } from "next";
import Link from "next/link";
import { ExternalLink, ArrowLeft } from "lucide-react";
import { loadPageData } from "@/lib/server-fetch";
import { AiNewsAnalysis } from "@/components/news/AiNewsAnalysis";
import { RelatedNews } from "@/components/news/RelatedNews";
import { RelatedLessonCard } from "@/components/news/RelatedLessonCard";
import { NEWS_TOPIC_LESSON_MAP } from "@/lib/news-lessons";
import { NewsImpactBadge } from "@/components/news/NewsImpactBadge";
import { NewsCategoryBadge } from "@/components/news/NewsSourceBadge";
import { NewsBookmarkButton } from "@/components/news/NewsBookmarkButton";
import { ButtonLink } from "@/components/ui/Button";
import { Notice } from "@/components/ui/Notice";
import type { NewsArticle, NewsCategory, NewsImpact } from "@/types/news";

interface PageProps {
  params: Promise<{ slug: string }>;
}

export async function generateMetadata({ params }: PageProps): Promise<Metadata> {
  const { slug } = await params;
  const article  = await loadPageData<NewsArticle>(`/news/${slug}`);
  if (!article) return { title: "Finance News" };

  return {
    title: article.title,
    description: article.description ?? "Read this finance news article on FinVerse.",
    openGraph: {
      title: article.title,
      description: article.description ?? undefined,
      images: article.imageUrl ? [{ url: article.imageUrl }] : [],
      type: "article",
      publishedTime: article.publishedAt ?? undefined,
    },
  };
}

function formatDate(iso: string | null): string {
  if (!iso) return "Date unknown";
  return new Date(iso).toLocaleDateString("en-IN", {
    year: "numeric", month: "long", day: "numeric",
    hour: "2-digit", minute: "2-digit",
  });
}

export default async function NewsDetailPage({ params }: PageProps) {
  const { slug } = await params;
  const article  = await loadPageData<NewsArticle>(`/news/${slug}`);

  if (!article) {
    return (
      <Notice title="This article didn't load" action={<ButtonLink href="/news">Back to the news</ButtonLink>}>
        Please try again in a moment.
      </Notice>
    );
  }

  const relatedLessons = NEWS_TOPIC_LESSON_MAP[article.category as string] ?? [];

  return (
    <div className="space-y-6 sm:space-y-8">
      {/* Back */}
      <Link
        href="/news"
        className="inline-flex items-center gap-2 text-muted-foreground hover:text-foreground text-sm transition-colors group"
      >
        <ArrowLeft className="w-4 h-4 group-hover:-translate-x-0.5 transition-transform" />
        <span>Back to News</span>
      </Link>

      <div className="grid grid-cols-1 lg:grid-cols-[minmax(0,1fr)_320px] gap-8">
        {/* ── Main Article ──────────────────────────────────────────────── */}
        <article className="space-y-6">
          {/* Header Card */}
          <div className="rounded-2xl bg-card border border-border p-6 sm:p-8">
            {/* Category + impact */}
            <div className="flex flex-wrap items-center gap-2 mb-4">
              <NewsCategoryBadge category={article.category as NewsCategory} />
              <NewsImpactBadge impact={article.impact as NewsImpact} />
            </div>

            {/* Headline */}
            <h1 className="text-2xl sm:text-3xl lg:text-4xl font-semibold text-foreground leading-tight mb-4">
              {article.title}
            </h1>

            {/* Meta row */}
            <div className="flex flex-wrap items-center justify-between gap-3 pt-4 border-t border-border">
              <div className="flex flex-wrap items-center gap-3 text-xs text-muted-foreground">
                <span className="font-semibold text-foreground">{article.sourceName}</span>
                {article.author && <span>by {article.author}</span>}
                <time dateTime={article.publishedAt ?? undefined}>
                  {formatDate(article.publishedAt)}
                </time>
              </div>
              <div className="flex items-center gap-2">
                <NewsBookmarkButton
                  articleId={article.id}
                  initialBookmarked={article.bookmarked}
                />
                <a
                  href={article.sourceUrl}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl
                             bg-secondary border border-border text-xs font-semibold text-foreground
                             hover:bg-accent transition-all"
                >
                  <ExternalLink className="w-3.5 h-3.5" />
                  <span>Original Article</span>
                </a>
              </div>
            </div>
          </div>

          {/* Thumbnail */}
          {article.imageUrl && (
            <div className="rounded-2xl overflow-hidden bg-card border border-border">
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img
                src={article.imageUrl}
                alt={article.title}
                className="w-full max-h-96 object-cover"
              />
            </div>
          )}

          {/* Description / Excerpt */}
          {article.description && (
            <div className="p-5 sm:p-6 rounded-2xl bg-card border border-border">
              <p className="text-base sm:text-lg text-foreground leading-relaxed font-medium">
                {article.description}
              </p>
            </div>
          )}

          {/* Content (RSS excerpt) */}
          {article.content && (
            <div className="rounded-2xl bg-card border border-border p-6 sm:p-8">
              <p className="text-muted-foreground text-sm leading-relaxed whitespace-pre-line">
                {article.content}
              </p>
            </div>
          )}

          {/* Attribution */}
          <div className="flex items-start gap-3 p-4 rounded-xl bg-card border border-border">
            <ExternalLink className="w-4 h-4 text-positive shrink-0 mt-0.5" />
            <div>
              <p className="text-sm font-semibold text-foreground mb-0.5">
                Original Article Attribution
              </p>
              <p className="text-xs text-muted-foreground">
                This article is sourced from{" "}
                <strong className="text-foreground">{article.sourceName}</strong>.
                FinVerse displays only RSS-provided metadata and excerpts.
              </p>
              <a
                href={article.sourceUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-1 text-xs text-primary hover:underline mt-2 font-semibold transition-colors"
              >
                <span>Read Full Article on {article.sourceName}</span>
                <ExternalLink className="w-3 h-3" />
              </a>
            </div>
          </div>

          {/* AI Analysis */}
          <AiNewsAnalysis slug={article.slug} />
        </article>

        {/* ── Sidebar ───────────────────────────────────────────────────── */}
        <aside className="space-y-6 lg:sticky lg:top-20 lg:self-start">
          {/* Related Lessons */}
          {relatedLessons.length > 0 && (
            <div className="rounded-2xl bg-card border border-border p-5">
              <h2 className="text-sm font-semibold text-foreground mb-3 flex items-center gap-2">
                <span>📚</span>
                <span>Learn More on FinVerse</span>
              </h2>
              <div className="space-y-2">
                {relatedLessons.map((lesson) => (
                  <RelatedLessonCard
                    key={lesson.slug}
                    title={lesson.title}
                    slug={lesson.slug}
                    categoryName={lesson.category}
                  />
                ))}
              </div>
            </div>
          )}

          {/* Related Articles */}
          {article.related.length > 0 && (
            <div className="rounded-2xl bg-card border border-border p-5">
              <RelatedNews articles={article.related} />
            </div>
          )}
        </aside>
      </div>
    </div>
  );
}
