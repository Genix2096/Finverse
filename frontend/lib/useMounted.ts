import { useSyncExternalStore } from "react";

const subscribe = () => () => {};

/** False on the server and during hydration, true afterwards. For values only the browser knows */
export function useMounted(): boolean {
  return useSyncExternalStore(subscribe, () => true, () => false);
}
