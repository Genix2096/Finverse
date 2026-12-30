import { ArrowDown, ArrowRight } from "lucide-react";
import {
  formatValue,
  type FlowVisual,
  type ShareVisual,
  type TimelineVisual,
} from "@/lib/lesson-visuals";
import { cn } from "@/lib/utils";

const FILLS = ["bg-chart-1", "bg-chart-2", "bg-chart-3"];

/** Steps in order: down the page on phones, across it when there is room */
export function FlowDiagram({ steps }: Pick<FlowVisual, "steps">) {
  // Four or more side by side leave too little width for the text
  const across = steps.length <= 3;
  return (
    <ol className={cn("flex flex-col gap-2", across && "sm:flex-row sm:items-stretch")}>
      {steps.map((step, i) => (
        <li
          key={step.title}
          className={cn("flex flex-col gap-2", across && "sm:min-w-0 sm:flex-1 sm:flex-row sm:items-center")}
        >
          <div className="h-full flex-1 rounded-xl border border-border bg-secondary p-4">
            <p className="flex items-baseline gap-2 text-sm font-semibold text-foreground">
              <span className="font-mono text-primary">{i + 1}</span>
              {step.title}
            </p>
            {step.text && <p className="mt-1 text-sm leading-relaxed text-muted-foreground">{step.text}</p>}
          </div>
          {i < steps.length - 1 && (
            <>
              <ArrowDown
                size={18}
                aria-hidden="true"
                className={cn("shrink-0 self-center text-muted-foreground", across && "sm:hidden")}
              />
              {across && (
                <ArrowRight
                  size={18}
                  aria-hidden="true"
                  className="hidden shrink-0 text-muted-foreground sm:block"
                />
              )}
            </>
          )}
        </li>
      ))}
    </ol>
  );
}

/** One bar cut into its parts, with every part named and measured underneath */
export function ShareBar({ parts, unit }: Pick<ShareVisual, "parts" | "unit">) {
  const total = parts.reduce((sum, p) => sum + p.value, 0);
  return (
    <>
      <div aria-hidden="true" className="flex h-8 gap-0.5 overflow-hidden rounded-lg">
        {parts.map((p, i) => (
          <div key={p.name} className={FILLS[i]} style={{ width: `${(p.value / total) * 100}%` }} />
        ))}
      </div>
      <ul className="mt-4 flex flex-col gap-2">
        {parts.map((p, i) => (
          <li key={p.name} className="flex items-center gap-2 text-sm text-foreground">
            <span aria-hidden="true" className={cn("h-2.5 w-2.5 shrink-0 rounded-full", FILLS[i])} />
            <span className="flex-1">{p.name}</span>
            <span className="font-mono">{formatValue(p.value, unit)}</span>
          </li>
        ))}
      </ul>
    </>
  );
}

export function Timeline({ rows, unitLabel }: Pick<TimelineVisual, "rows" | "unitLabel">) {
  const last = Math.max(...rows.map((r) => r.end));
  return (
    <ul className="flex flex-col gap-4">
      {rows.map((r) => (
        <li key={r.name}>
          <div className="mb-1.5 flex flex-wrap items-baseline justify-between gap-x-3 text-sm">
            <span className="font-medium text-foreground">{r.name}</span>
            <span className="text-muted-foreground">
              {unitLabel} {r.start} to {r.end}
              {r.note && ` · ${r.note}`}
            </span>
          </div>
          <div aria-hidden="true" className="h-4 rounded-full bg-secondary">
            <div
              className="h-full rounded-full bg-chart-1"
              style={{
                marginLeft: `${(r.start / last) * 100}%`,
                width: `${((r.end - r.start) / last) * 100}%`,
              }}
            />
          </div>
        </li>
      ))}
    </ul>
  );
}
