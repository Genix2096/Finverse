import { cleanup, render, screen } from "@testing-library/react";
import { afterEach, expect, it } from "vitest";
import { Dialog, DialogContent } from "./Dialog";

afterEach(cleanup);

it("opens outside the page's layout, so that the backdrop covers the whole screen", () => {
  const { container } = render(
    <div className="space-y-8">
      <Dialog open onOpenChange={() => {}}><DialogContent aria-label="Example" /></Dialog>
      <p>Page</p>
    </div>
  );
  expect(container.contains(screen.getByRole("dialog", { name: "Example" }))).toBe(false);
});
