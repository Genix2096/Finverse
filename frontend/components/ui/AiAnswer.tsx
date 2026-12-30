import ReactMarkdown from "react-markdown";
import rehypeKatex from "rehype-katex";
import remarkGfm from "remark-gfm";
import remarkMath from "remark-math";
import "katex/dist/katex.min.css";
import { prepareAiFormulas } from "@/lib/ai-formulas";

// The AI uses the ₹ sign inside formulas, which KaTeX warns about
const katexOptions = { strict: false };

/** Shows text written by the AI, with its headings, lists, tables and formulas. */
export function AiAnswer({ children }: { children: string }) {
  return (
    <div
      className="max-w-none break-words text-sm leading-relaxed text-foreground
        [&_p]:mb-2 [&_p:last-child]:mb-0
        [&_ul]:mb-2 [&_ul]:list-disc [&_ul]:space-y-1 [&_ul]:pl-5
        [&_ol]:mb-2 [&_ol]:list-decimal [&_ol]:space-y-1 [&_ol]:pl-5
        [&_strong]:font-semibold
        [&_code]:rounded [&_code]:bg-secondary [&_code]:px-1.5 [&_code]:py-0.5 [&_code]:text-xs [&_code]:text-primary
        [&_pre]:mb-2 [&_pre]:overflow-x-auto
        [&_:is(h1,h2,h3,h4)]:mb-1.5 [&_:is(h1,h2,h3,h4)]:mt-4 [&_:is(h1,h2,h3,h4)]:font-semibold [&_:is(h1,h2,h3,h4):first-child]:mt-0
        [&_h1]:text-base
        [&_blockquote]:border-l-2 [&_blockquote]:border-positive [&_blockquote]:pl-3 [&_blockquote]:text-muted-foreground
        [&_table]:mb-2 [&_table]:block [&_table]:overflow-x-auto
        [&_:is(th,td)]:border [&_:is(th,td)]:border-border [&_:is(th,td)]:px-2 [&_:is(th,td)]:py-1 [&_th]:text-left
        [&_.katex-display]:my-2 [&_.katex-display]:overflow-x-auto [&_.katex-display]:overflow-y-hidden [&_.katex-display]:py-1"
    >
      <ReactMarkdown
        remarkPlugins={[remarkGfm, remarkMath]}
        rehypePlugins={[[rehypeKatex, katexOptions]]}
      >
        {prepareAiFormulas(children)}
      </ReactMarkdown>
    </div>
  );
}
