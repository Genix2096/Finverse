import { cleanup, fireEvent, render, screen, within } from "@testing-library/react";
import { afterEach, beforeAll, describe, expect, it, vi } from "vitest";
import { MarkdownRenderer } from "./MarkdownRenderer";

const visual = (spec: object) => "```visual\n" + JSON.stringify(spec) + "\n```";

beforeAll(async () => {
  // Loaded ahead of time, so a busy computer cannot make the calculator test time out
  await import("./visuals/LessonCalculator");
  // jsdom has no ResizeObserver, which the charts use to fit their box
  vi.stubGlobal("ResizeObserver", class { observe() {} unobserve() {} disconnect() {} });
});
afterEach(cleanup);

describe("MarkdownRenderer", () => {
  it("draws formulas instead of showing their code", () => {
    const { container } = render(<MarkdownRenderer content={"$$\\text{Net Worth & Cash} = \\frac{a}{b}$$\n\nHold for $> 12$ months."} />);
    expect(container.querySelectorAll(".katex-display")).toHaveLength(1);
    expect(container.querySelectorAll(".katex")).toHaveLength(2);
    expect(container.querySelector(".katex-error")).toBeNull();
  });

  it("leaves amounts in US dollars alone", () => {
    const text = "It fell to nearly $0, wiping out over $40 billion. The peg is 1:1 ($1.00).";
    const { container } = render(<MarkdownRenderer content={text} />);
    expect(container.querySelector(".katex")).toBeNull();
    expect(container.textContent).toContain(text);
  });

  it("gives a chart its title and a table of its numbers", () => {
    render(<MarkdownRenderer content={visual({ type: "bar", title: "FD or RD", unit: "inr", x: ["FD", "RD"], series: [{ name: "Interest", values: [7992, 4286] }] })} />);
    const figure = screen.getByRole("figure");
    expect(within(figure).getByText("FD or RD")).toBeTruthy();
    expect(within(figure).getByText("₹7,992")).toBeTruthy();
  });

  it("updates a calculator when a slider moves", async () => {
    render(<MarkdownRenderer content={visual({ type: "calculator", title: "Goal", name: "goal" })} />);
    fireEvent.change(await screen.findByLabelText("Interest you earn"), { target: { value: "0" } });
    expect(screen.getByText(/Set aside ₹5,000 a month for 12 months/)).toBeTruthy();
  });

  it("leaves out a visual with a mistake and keeps the rest of the lesson", () => {
    const warn = vi.spyOn(console, "warn").mockImplementation(() => {});
    render(<MarkdownRenderer content={`Before\n\n${visual({ type: "bar", title: "Broken" })}\n\nAfter`} />);
    expect(screen.queryByRole("figure")).toBeNull();
    expect(screen.getByText("After")).toBeTruthy();
    expect(warn).toHaveBeenCalled();
  });
});
