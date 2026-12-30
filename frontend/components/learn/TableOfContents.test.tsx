import { cleanup, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it } from "vitest";
import { MarkdownRenderer } from "./MarkdownRenderer";
import { TableOfContents } from "./TableOfContents";

describe("TableOfContents", () => {
  afterEach(cleanup);

  it("links to headings with italic, bold or code words", () => {
    const lesson = "## What *iNAV* means\n\nText\n\n### The **top-up** and `rider`\n\n## Plain, simple & clear";
    render(
      <>
        <TableOfContents content={lesson} />
        <MarkdownRenderer content={lesson} />
      </>
    );

    const links = screen.getAllByRole("link");
    expect(links.map((l) => l.textContent)).toEqual([
      "What iNAV means",
      "The top-up and rider",
      "Plain, simple & clear",
    ]);
    for (const link of links) {
      const heading = document.getElementById(link.getAttribute("href")!.slice(1));
      expect(heading?.textContent).toBe(link.textContent);
    }
  });
});
