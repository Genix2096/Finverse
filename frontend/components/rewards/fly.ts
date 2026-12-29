export interface Point {
  x: number;
  y: number;
}

export function middle(element: Element): Point {
  const box = element.getBoundingClientRect();
  return { x: box.left + box.width / 2, y: box.top + box.height / 2 };
}

export function flyTarget(name: "streak" | "avatar"): HTMLElement | null {
  return document.querySelector<HTMLElement>(`[data-fly-to="${name}"]`);
}

/** Where a reward lands. Falls back to the top right corner. */
export function centreOf(name: "streak" | "avatar"): Point {
  const target = flyTarget(name);
  return target ? middle(target) : { x: window.innerWidth - 40, y: 32 };
}
