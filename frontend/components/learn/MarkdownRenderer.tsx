"use client";

import ReactMarkdown from "react-markdown";
import remarkGfm from "remark-gfm";
import type { Components } from "react-markdown";

interface MarkdownRendererProps {
  content: string;
}

const components: Components = {
  h1: ({ children }) => (
    <h1 className="text-3xl font-extrabold text-foreground mt-8 mb-4 tracking-tight leading-tight border-b border-border pb-2">
      {children}
    </h1>
  ),
  h2: ({ children }) => (
    <h2
      id={String(children).toLowerCase().replace(/\s+/g, "-").replace(/[^a-z0-9-]/g, "")}
      className="text-2xl font-bold text-foreground mt-10 mb-3 tracking-tight leading-snug scroll-mt-20"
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
  pre: ({ children }) => (
    <pre className="bg-secondary/60 border border-border rounded-xl p-5 overflow-x-auto mb-6 text-foreground font-mono text-sm leading-relaxed">
      {children}
    </pre>
  ),
  strong: ({ children }) => (
    <strong className="font-bold text-foreground">{children}</strong>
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
    <th className="border-b border-border p-3 text-left font-semibold text-foreground bg-secondary/60 text-xs tracking-wider uppercase">
      {children}
    </th>
  ),
  td: ({ children }) => (
    <td className="border-b border-border/50 p-3 text-foreground/85 text-sm">
      {children}
    </td>
  ),
};

export function MarkdownRenderer({ content }: MarkdownRendererProps) {
  return (
    <div className="max-w-full break-words">
      <ReactMarkdown remarkPlugins={[remarkGfm]} components={components}>
        {content}
      </ReactMarkdown>
    </div>
  );
}
