import { isValidElement, type ReactNode } from "react";

/** The id of a lesson heading, which the contents list links to. */
export function headingId(text: string): string {
  return text
    .toLowerCase()
    .replace(/\s+/g, "-")
    .replace(/[^a-z0-9-]/g, "");
}

/** The words of a heading as it is drawn, where some can be bold or italic. */
export function textOf(node: ReactNode): string {
  if (Array.isArray(node)) return node.map(textOf).join("");
  if (isValidElement<{ children?: ReactNode }>(node)) return textOf(node.props.children);
  return typeof node === "string" || typeof node === "number" ? String(node) : "";
}

/** The words of a heading in Markdown, without the signs for bold, italic and code. */
export function withoutMarks(markdown: string): string {
  return markdown.replace(/(\*\*|__|\*|_|`)(.+?)\1/g, "$2");
}
