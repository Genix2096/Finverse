"use client";

import type { ReactNode } from "react";
import { createPortal } from "react-dom";

/**
 * Puts a pop-up directly in the page body, so that its backdrop covers the whole
 * screen. Inside the page, the spacing between sections would cut it short.
 * Only for things that open after the page has loaded.
 */
export function Portal({ children }: { children: ReactNode }) {
  return createPortal(children, document.body);
}
