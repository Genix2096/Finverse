/** First stop for the Tab key: jumps over the menus to the page itself */
export function SkipLink() {
  return (
    <a
      href="#main"
      className="fixed left-4 top-3 z-[60] -translate-y-20 rounded-xl bg-primary px-4 py-2.5 text-sm font-semibold text-primary-foreground focus:translate-y-0"
    >
      Skip to main content
    </a>
  );
}
