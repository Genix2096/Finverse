"use client";

import { useEffect, useState } from "react";
import { useTheme } from "next-themes";
import { Switch } from "@/components/ui/Switch";

export function AppearanceSettings() {
  const { resolvedTheme, setTheme } = useTheme();
  const [mounted, setMounted] = useState(false);

  // The server doesn't know the theme, so the switch waits for the browser
  useEffect(() => {
    setMounted(true);
  }, []);

  return (
    <section aria-labelledby="appearance-heading" className="rounded-2xl border border-border bg-card p-5 space-y-4">
      <h2 id="appearance-heading" className="text-base font-semibold text-foreground">Appearance</h2>
      <div className="flex items-center justify-between gap-4">
        <div>
          <p id="dark-mode-label" className="text-sm font-medium text-foreground">Dark mode</p>
          <p id="dark-mode-help" className="text-sm text-muted-foreground">Saved on this device only.</p>
        </div>
        <Switch
          checked={mounted && resolvedTheme === "dark"}
          onCheckedChange={(on) => setTheme(on ? "dark" : "light")}
          disabled={!mounted}
          aria-labelledby="dark-mode-label"
          aria-describedby="dark-mode-help"
        />
      </div>
    </section>
  );
}
