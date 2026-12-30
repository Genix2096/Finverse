"use client";

import ReactMarkdown from "react-markdown";
import rehypeKatex from "rehype-katex";
import remarkGfm from "remark-gfm";
import remarkMath from "remark-math";
import { isValidElement } from "react";
import type { Components } from "react-markdown";
import "katex/dist/katex.min.css";
import { LessonVisual } from "./visuals/LessonVisual";

interface MarkdownRendererProps {
  content: string;
}

const components: Components = {
  h1: ({ children }) => (
    <h1 className="text-3xl font-semibold text-foreground mt-8 mb-4 leading-tight border-b border-border pb-2">
      {children}
    </h1>
  ),
  h2: ({ children }) => (
    <h2
      id={String(children).toLowerCase().replace(/\s+/g, "-").replace(/[^a-z0-9-]/g, "")}
      className="text-2xl font-semibold text-foreground mt-10 mb-3 leading-snug scroll-mt-20"
    >
      {children}
    </h2>
  ),
  h3: ({ children }) => (
    <h3
      id={String(children).toLowerCase().replace(/\s+/g, "-").replace(/[^a-z0-9-]/g, "")}
      className="text-lg font-semibold text-foreground mt-8 mb-2.5 leading-snug scroll-mt-20"
    >
      {children}
    </h3>
  ),
  h4: ({ children }) => (
    <h4 className="text-base font-semibold text-foreground mt-6 mb-2">
      {children}
    </h4>
  ),
  p: ({ children }) => (
    <p className="text-base text-foreground/90 leading-relaxed mb-5">
      {children}
    </p>
  ),
  ul: ({ children }) => (
    <ul className="pl-6 mb-5 flex flex-col gap-1.5 list-disc marker:text-primary">
      {children}
    </ul>
  ),
  ol: ({ children }) => (
    <ol className="pl-6 mb-5 flex flex-col gap-1.5 list-decimal marker:text-primary font-medium">
      {children}
    </ol>
  ),
  li: ({ children }) => (
    <li className="text-base text-foreground/85 leading-relaxed font-normal">
      {children}
    </li>
  ),
  blockquote: ({ children }) => (
    <blockquote className="border-l-4 border-primary pl-5 my-6 bg-primary/5 rounded-r-xl p-4 text-foreground italic">
      {children}
    </blockquote>
  ),
  code: ({ className, children }) => {
    const isBlock = className?.startsWith("language-");
    if (isBlock) {
      return (
        <code className={`${className} font-mono text-sm block text-foreground`}>
          {children}
        </code>
      );
    }
    return (
      <code className="bg-secondary border border-border rounded-md px-1.5 py-0.5 text-sm font-mono text-primary">
        {children}
      </code>
    );
  },
  pre: ({ children }) => {
    if (
      isValidElement<{ className?: string; children?: unknown }>(children) &&
      children.props.className === "language-visual"
    ) {
      return <LessonVisual source={String(children.props.children)} />;
    }
    return (
      <pre className="bg-secondary/60 border border-border rounded-xl p-5 overflow-x-auto mb-6 text-foreground font-mono text-sm leading-relaxed">
        {children}
      </pre>
    );
  },
  strong: ({ children }) => (
    <strong className="font-semibold text-foreground">{children}</strong>
  ),
  em: ({ children }) => (
    <em className="italic text-foreground/90">{children}</em>
  ),
  hr: () => (
    <hr className="border-none border-t border-border my-8" />
  ),
  a: ({ href, children }) => (
    <a
      href={href ?? "#"}
      target={href?.startsWith("http") ? "_blank" : undefined}
      rel={href?.startsWith("http") ? "noopener noreferrer" : undefined}
      className="text-primary underline decoration-primary/40 underline-offset-4 hover:text-primary/80 transition-colors"
    >
      {children}
    </a>
  ),
  table: ({ children }) => (
    <div className="overflow-x-auto mb-6 rounded-xl border border-border">
      <table className="w-full border-collapse text-sm text-foreground">
        {children}
      </table>
    </div>
  ),
  th: ({ children }) => (
    <th className="border-b border-border p-3 text-left font-semibold text-foreground bg-secondary/60 text-xs">
      {children}
    </th>
  ),
  td: ({ children }) => (
    <td className="border-b border-border/50 p-3 text-foreground/85 text-sm">
      {children}
    </td>
  ),
};

/**
 * Gets lesson text ready for the formula plugin.
 *
 * Formulas sit between dollar signs, and a few lessons also mention US dollars. An
 * amount such as "$0, wiping out" or "$40 billion" is money, so it is escaped.
 * A formula alone on its line, "$$...$$", is moved to a block of its own.
 */
export function prepareFormulas(content: string) {
  return content
    // "&" has a special meaning in formulas, even in words such as "Groceries & Utilities"
    .replace(/\\text\{[^}]*\}/g, (words) => words.replace(/(?<!\\)&/g, "\\&"))
    .replace(/^\$\$(.+)\$\$[ \t]*$/gm, (_, formula) => `$$$$\n${formula}\n$$$$`)
    .replace(/(?<![\\$])\$(?=\d[\d,.]*(?:\)|\s+[A-Za-z]))/g, "\\$");
}

// Lessons use the ₹ sign and other Unicode inside formulas, which KaTeX warns about
const katexOptions = { strict: false };

export function MarkdownRenderer({ content }: MarkdownRendererProps) {
  return (
    <div className="max-w-full break-words [&_.katex-display]:overflow-x-auto [&_.katex-display]:overflow-y-hidden [&_.katex-display]:py-1 max-sm:[&_.katex-display]:text-sm">
      <ReactMarkdown
        remarkPlugins={[remarkGfm, remarkMath]}
        rehypePlugins={[[rehypeKatex, katexOptions]]}
        components={components}
      >
        {prepareFormulas(content)}
      </ReactMarkdown>
    </div>
  );
}
