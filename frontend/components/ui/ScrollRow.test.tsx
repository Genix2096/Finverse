import { cleanup, fireEvent, render, screen } from "@testing-library/react";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { ScrollRow } from "./ScrollRow";

const size = (name: "clientWidth" | "scrollWidth", value: number) =>
  Object.defineProperty(HTMLElement.prototype, name, { configurable: true, value });

describe("ScrollRow", () => {
  const onSelect = vi.fn();
  let row: HTMLElement;

  const show = (contentWidth: number) => {
    size("clientWidth", 300);
    size("scrollWidth", contentWidth);
    const { container } = render(
      <ScrollRow>
        <button onClick={onSelect}>Investor path</button>
      </ScrollRow>
    );
    row = container.querySelector<HTMLElement>(".overflow-x-auto")!;
    row.setPointerCapture = vi.fn();
    fireEvent.scroll(row);
    return container;
  };
  const drag = (to: number) => {
    const card = screen.getByText("Investor path");
    fireEvent.pointerDown(card, { pointerType: "mouse", button: 0, clientX: 200 });
    fireEvent.pointerMove(card, { pointerType: "mouse", clientX: to });
    fireEvent.pointerUp(card, { pointerType: "mouse", clientX: to });
    fireEvent.click(card);
  };

  beforeEach(() => {
    vi.stubGlobal("ResizeObserver", class { observe() {} disconnect() {} });
    onSelect.mockClear();
  });
  afterEach(() => {
    cleanup();
    vi.unstubAllGlobals();
    Reflect.deleteProperty(HTMLElement.prototype, "clientWidth");
    Reflect.deleteProperty(HTMLElement.prototype, "scrollWidth");
  });

  it("moves with a mouse drag, without selecting the item under the mouse", () => {
    show(900);
    drag(80);
    expect(row.scrollLeft).toBe(120);
    expect(onSelect).not.toHaveBeenCalled();
  });

  it("still treats a press that barely moves as a click", () => {
    show(900);
    drag(198);
    expect(row.scrollLeft).toBe(0);
    expect(onSelect).toHaveBeenCalledOnce();
  });

  it("shows an arrow only on a side that has more to see", () => {
    const container = show(900);
    expect(container.querySelector("[data-scroll=left]")).toBeNull();
    expect(container.querySelector("[data-scroll=right]")).not.toBeNull();
    row.scrollLeft = 600;
    fireEvent.scroll(row);
    expect(container.querySelector("[data-scroll=left]")).not.toBeNull();
    expect(container.querySelector("[data-scroll=right]")).toBeNull();
  });

  it("shows no arrows when everything fits", () => {
    expect(show(300).querySelector("[data-scroll]")).toBeNull();
  });
});
