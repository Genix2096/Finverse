import { useEffect, useRef, type RefObject } from "react";

const FOCUSABLE =
  'a[href], button:not([disabled]), input:not([disabled]), select:not([disabled]), textarea:not([disabled]), [tabindex]:not([tabindex="-1"])';

function focusableIn(container: HTMLElement) {
  return [...container.querySelectorAll<HTMLElement>(FOCUSABLE)].filter(
    (el) => el.tabIndex >= 0 && isDisplayed(el) && !isSkippedRadio(el, container)
  );
}

/** Tab only stops at the chosen radio button of a group */
function isSkippedRadio(el: HTMLElement, container: HTMLElement) {
  if (!(el instanceof HTMLInputElement) || el.type !== "radio" || el.checked) return false;
  return container.querySelector(`input[type="radio"][name="${el.name}"]:checked`) !== null;
}

/** Skips links that a breakpoint class hides, such as the desktop menu on a phone */
function isDisplayed(el: HTMLElement) {
  for (let node: HTMLElement | null = el; node; node = node.parentElement) {
    if (getComputedStyle(node).display === "none") return false;
  }
  return true;
}

interface FocusTrapOptions {
  /** Menus: the up, down, Home and End keys move between items */
  arrowKeys?: boolean;
}

/**
 * While open: focus moves to the first control in the container, Tab goes round inside it and
 * Escape closes it. On close, focus returns to whatever opened it.
 */
export function useFocusTrap(
  container: RefObject<HTMLElement | null>,
  open: boolean,
  onClose: () => void,
  { arrowKeys = false }: FocusTrapOptions = {}
) {
  const latestOnClose = useRef(onClose);
  useEffect(() => {
    latestOnClose.current = onClose;
  });

  useEffect(() => {
    const box = container.current;
    if (!open || !box) return;

    const opener = document.activeElement as HTMLElement | null;
    // A toggle inside the container keeps the focus
    if (!box.contains(opener)) {
      (focusableIn(box)[0] ?? box).focus();
    }

    function onKeyDown(event: KeyboardEvent) {
      if (event.key === "Escape") {
        event.preventDefault();
        latestOnClose.current();
        return;
      }

      const items = focusableIn(box!);
      if (items.length === 0) return;
      const index = items.indexOf(document.activeElement as HTMLElement);
      const step = { ArrowDown: 1, ArrowUp: -1 }[event.key];

      let next: HTMLElement | undefined;
      if (event.key === "Tab") {
        if (index === -1) next = event.shiftKey ? items.at(-1) : items[0];
        else if (event.shiftKey && index === 0) next = items.at(-1);
        else if (!event.shiftKey && index === items.length - 1) next = items[0];
      } else if (arrowKeys && step) {
        next = items[(index + step + items.length) % items.length];
      } else if (arrowKeys && event.key === "Home") {
        next = items[0];
      } else if (arrowKeys && event.key === "End") {
        next = items.at(-1);
      }
      if (next) {
        event.preventDefault();
        next.focus();
      }
    }

    document.addEventListener("keydown", onKeyDown);
    return () => {
      document.removeEventListener("keydown", onKeyDown);
      // Leave it alone when the user has already clicked on something else
      const current = document.activeElement;
      if (!current || current === document.body || box.contains(current)) opener?.focus();
    };
  }, [open, container, arrowKeys]);
}
