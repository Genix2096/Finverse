import type { Transition } from "framer-motion";

/**
 * Shared motion values. Everything here has a reduced-motion path:
 * MotionConfig (ThemeProvider) turns framer-motion transforms off, and the
 * CSS classes check prefers-reduced-motion themselves.
 */

/**
 * Press feedback for links and cards. Every <button> already has it.
 * The scale and spring curve are --press-scale and --ease-spring in globals.css.
 */
export const pressable = "pressable";

/** Knobs, icons and anything that slides into place */
export const spring: Transition = { type: "spring", stiffness: 520, damping: 26 };

/** Shape of a switch knob while it is pressed */
export const squash = { scaleX: 1.15, scaleY: 0.85 };

/** Short fades: skeleton to content, popovers */
export const fade: Transition = { duration: 0.2, ease: "easeOut" };
