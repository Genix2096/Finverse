// Everything in an AI answer that has to do with a dollar sign or a formula. Longer
// matches come first, so a "$" inside code or a formula isn't looked at again.
const PARTS = new RegExp(
  [
    /(```[\s\S]*?(?:```|$)|`[^`\n]+`|\\\$)/, // code, and signs that are escaped already
    /\$\$([\s\S]+?)\$\$/,
    /\\\[([\s\S]+?)\\\]/,
    /\\\((.+?)\\\)/,
    // As in "$P$". Money such as "$100 to $200" has a space before the second sign
    /\$([^\s$](?:[^$\n]*[^\s$\\])?)\$(?!\d)/,
    /\$/,
  ]
    .map((part) => part.source)
    .join("|"),
  "g"
);

/**
 * Gets an AI answer ready for the formula plugin, which expects formulas between
 * dollar signs. The AI also writes \[...\] and \(...\), and dollar signs for money.
 */
export function prepareAiFormulas(answer: string): string {
  return answer.replace(
    PARTS,
    (match, ready, dollars, brackets, parentheses, dollar, start: number, text: string) => {
      if (ready) return match;

      const inline: string | undefined = parentheses ?? dollar;
      if (inline) return `$${escapeAmpersands(inline.trim())}$`;

      const block: string | undefined = dollars ?? brackets;
      if (!block) return "\\$";

      const formula = escapeAmpersands(block.trim());
      const lineBefore = text.slice(text.lastIndexOf("\n", start - 1) + 1, start);
      const lineAfter = text.slice(start + match.length).split("\n", 1)[0];
      const onItsOwn = lineBefore === "" && lineAfter.trim() === "";
      return onItsOwn ? `$$\n${formula}\n$$` : `$$${formula.replace(/\s*\n\s*/g, " ")}$$`;
    }
  );
}

/** "&" has a special meaning in formulas, even in words such as "Groceries & Utilities" */
export function escapeAmpersands(formula: string): string {
  return formula.replace(/\\text\{[^}]*\}/g, (words) => words.replace(/(?<!\\)&/g, "\\&"));
}
