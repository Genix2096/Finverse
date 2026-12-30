"use client";

import dynamic from "next/dynamic";
import {
  formatValue,
  parseLessonVisual,
  type ChartVisual,
  type LessonVisualSpec,
} from "@/lib/lesson-visuals";
import { FlowDiagram, ShareBar, Timeline } from "./Diagrams";

// Only some lessons have charts, so the chart code loads when one is needed
const LessonChart = dynamic(() => import("./LessonChart"), {
  loading: () => <div className="h-64" />,
});
const LessonCalculator = dynamic(() => import("./LessonCalculator"), {
  loading: () => <div className="h-[36rem]" />,
});

/** The chart's numbers as text, for screen readers and anyone who prefers them */
function ChartTable({ x, xLabel, series, unit }: ChartVisual) {
  return (
    <details className="mt-3 text-sm text-muted-foreground">
      <summary className="w-fit cursor-pointer rounded-md hover:text-foreground">Show the numbers</summary>
      <div className="mt-2 overflow-x-auto">
        <table className="w-full text-left">
          <thead>
            <tr className="border-b border-border">
              <th scope="col" className="py-2 pr-4 font-semibold text-foreground">{xLabel ?? "Item"}</th>
              {series.map((s) => (
                <th key={s.name} scope="col" className="py-2 pr-4 font-semibold text-foreground">{s.name}</th>
              ))}
            </tr>
          </thead>
          <tbody>
            {x.map((label, i) => (
              <tr key={label} className="border-b border-border-subtle">
                <th scope="row" className="py-2 pr-4 font-normal text-foreground">{label}</th>
                {series.map((s) => (
                  <td key={s.name} className="py-2 pr-4 font-mono text-foreground">{formatValue(s.values[i], unit)}</td>
                ))}
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </details>
  );
}

function Drawing({ spec }: { spec: LessonVisualSpec }) {
  switch (spec.type) {
    case "line":
    case "bar":
      return (
        <>
          <LessonChart {...spec} />
          <ChartTable {...spec} />
        </>
      );
    case "share":
      return <ShareBar {...spec} />;
    case "flow":
      return <FlowDiagram {...spec} />;
    case "timeline":
      return <Timeline {...spec} />;
    case "calculator":
      return <LessonCalculator name={spec.name} />;
  }
}

/** Draws a `visual` block from a lesson. A block with a mistake in it is left out. */
export function LessonVisual({ source }: { source: string }) {
  const spec = parseLessonVisual(source);
  if (!spec) {
    console.warn("Skipped a lesson visual that could not be read:", source.slice(0, 80));
    return null;
  }
  return (
    <figure className="my-8 rounded-2xl border border-border p-5 sm:p-6">
      <p className="mb-4 font-heading text-base font-semibold text-foreground">{spec.title}</p>
      <Drawing spec={spec} />
      {spec.caption && (
        <figcaption className="mt-4 text-sm leading-relaxed text-muted-foreground">{spec.caption}</figcaption>
      )}
    </figure>
  );
}
