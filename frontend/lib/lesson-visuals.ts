/**
 * Visuals inside lessons.
 *
 * A lesson adds one with a fenced block whose language is `visual` and whose
 * body is JSON:
 *
 *     ```visual
 *     {"type":"bar","title":"...","unit":"inr","x":["FD","RD"],
 *      "series":[{"name":"Interest","values":[7992,4286]}]}
 *     ```
 *
 * The content comes from the database, so nothing is drawn until it is checked.
 */

export type Unit = "inr" | "percent" | "number";

export interface Series {
  name: string;
  values: number[];
}

interface Base {
  title: string;
  caption?: string;
}

/** `line` for change over time, `bar` for comparing amounts */
export interface ChartVisual extends Base {
  type: "line" | "bar";
  unit: Unit;
  x: string[];
  xLabel?: string;
  series: Series[];
}

/** Parts of one whole */
export interface ShareVisual extends Base {
  type: "share";
  unit: Unit;
  parts: { name: string; value: number }[];
}

/** Steps that happen in order */
export interface FlowVisual extends Base {
  type: "flow";
  steps: { title: string; text?: string }[];
}

/** Bars on a shared timeline, such as deposits that mature one after another */
export interface TimelineVisual extends Base {
  type: "timeline";
  unitLabel: string;
  rows: { name: string; start: number; end: number; note?: string }[];
}

export const CALCULATORS = ["compounding", "delay", "goal", "real-return"] as const;
export type CalculatorName = (typeof CALCULATORS)[number];

/** Sliders the reader can move */
export interface CalculatorVisual extends Base {
  type: "calculator";
  name: CalculatorName;
}

export type LessonVisualSpec =
  | ChartVisual
  | ShareVisual
  | FlowVisual
  | TimelineVisual
  | CalculatorVisual;

/** Colours are only told apart reliably up to this many */
const MAX_SERIES = 3;

type Json = Record<string, unknown>;

const isObject = (v: unknown): v is Json => typeof v === "object" && v !== null && !Array.isArray(v);
const isText = (v: unknown): v is string => typeof v === "string" && v.trim() !== "";
const isNumber = (v: unknown): v is number => typeof v === "number" && Number.isFinite(v);
const isOptionalText = (v: unknown) => v === undefined || isText(v);
const isUnit = (v: unknown): v is Unit => v === "inr" || v === "percent" || v === "number";

function isListOf(v: unknown, check: (item: Json) => boolean, max = Infinity) {
  return Array.isArray(v) && v.length > 0 && v.length <= max && v.every((i) => isObject(i) && check(i));
}

function isValid(v: Json): boolean {
  if (!isText(v.title) || !isOptionalText(v.caption)) return false;
  switch (v.type) {
    case "line":
    case "bar": {
      const x = v.x;
      return (
        isUnit(v.unit) &&
        isOptionalText(v.xLabel) &&
        Array.isArray(x) &&
        x.length > 0 &&
        x.every(isText) &&
        isListOf(
          v.series,
          (s) =>
            isText(s.name) &&
            Array.isArray(s.values) &&
            s.values.length === x.length &&
            s.values.every(isNumber),
          MAX_SERIES
        )
      );
    }
    case "share":
      return (
        isUnit(v.unit) &&
        isListOf(v.parts, (p) => isText(p.name) && isNumber(p.value) && p.value > 0, MAX_SERIES)
      );
    case "flow":
      return isListOf(v.steps, (s) => isText(s.title) && isOptionalText(s.text));
    case "timeline":
      return (
        isText(v.unitLabel) &&
        isListOf(
          v.rows,
          (r) =>
            isText(r.name) &&
            isOptionalText(r.note) &&
            isNumber(r.start) &&
            isNumber(r.end) &&
            r.start >= 0 &&
            r.end > r.start
        )
      );
    case "calculator":
      return CALCULATORS.includes(v.name as CalculatorName);
    default:
      return false;
  }
}

/** The visual described by a block, or null if the block has a mistake in it. */
export function parseLessonVisual(source: string): LessonVisualSpec | null {
  try {
    const value: unknown = JSON.parse(source);
    return isObject(value) && isValid(value) ? (value as unknown as LessonVisualSpec) : null;
  } catch {
    return null;
  }
}

const rupees = new Intl.NumberFormat("en-IN", { maximumFractionDigits: 0 });
const plain = new Intl.NumberFormat("en-IN", { maximumFractionDigits: 2 });

/** The exact value, for tooltips and tables */
export function formatValue(value: number, unit: Unit) {
  const minus = value < 0 ? "−" : "";
  const size = Math.abs(value);
  if (unit === "inr") return `${minus}₹${rupees.format(size)}`;
  return `${minus}${plain.format(size)}${unit === "percent" ? "%" : ""}`;
}

/** A shorter value for the axis, e.g. ₹5L */
export function formatAxis(value: number, unit: Unit) {
  if (unit !== "inr") return formatValue(value, unit);
  const minus = value < 0 ? "−" : "";
  const size = Math.abs(value);
  const short = (n: number) => String(Number(n.toFixed(2)));
  if (size >= 10_000_000) return `${minus}₹${short(size / 10_000_000)}Cr`;
  if (size >= 100_000) return `${minus}₹${short(size / 100_000)}L`;
  if (size >= 1_000) return `${minus}₹${short(size / 1_000)}K`;
  return `${minus}₹${short(size)}`;
}

/** Bars always start at zero. A line that moves only a little is shown closer up, or it would look flat. */
export function axisDomain(type: ChartVisual["type"], min: number, max: number): [number | "auto", number | "auto"] {
  if (max <= 0) return ["auto", 0];
  if (type === "line" && min > max * 0.6 && min < max) return ["auto", "auto"];
  return [0, "auto"];
}
