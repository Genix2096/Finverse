import type { ReactNode } from "react";
import type { AvatarFrame } from "@/types/profile";

const CENTER = 60;

/** Copies of one shape, spaced evenly around the picture */
function around(count: number, shape: (index: number) => ReactNode, from = 0, step = 360 / count) {
  return Array.from({ length: count }, (_, i) => (
    <g key={i} transform={`rotate(${from + i * step} ${CENTER} ${CENTER})`}>{shape(i)}</g>
  ));
}

const ring = (r: number, width: number) => (
  <circle cx={CENTER} cy={CENTER} r={r} fill="none" strokeWidth={width} />
);

const leaves = (side: 1 | -1) =>
  around(7, () => <ellipse cx={CENTER} cy="7.5" rx="3.8" ry="8" transform={`rotate(${side * 52} ${CENTER} 7.5)`} stroke="none" />, side * 38, side * 20.5);

/** Drawn for a picture that fills the middle 88 of 120 units. All orange: they differ by shape */
const ART: Record<AvatarFrame, ReactNode> = {
  // One flame for each day of the week
  WEEK_FLAME: (
    <>
      {ring(48.5, 4)}
      {around(7, () => <path d="M58-6c1 6 10 8 10 16a8 8 0 0 1-16 0c0-3 1.500-5 3-6.500.5 1.500 1 2.500 2 3C57.500 5 56.500 1 58-3Z" stroke="none" />)}
    </>
  ),
  // A full ring of fire
  MONTH_FLAME: (
    <>
      {ring(48.5, 5)}
      {around(14, (i) => (
        <path d={i % 2 ? "M63 2c0 5 5 7 5 11H52c1-6 7-6 11-11Z" : "M65-5c0 7 6 11 4 18H51c0-8 10-11 14-18Z"} stroke="none" />
      ))}
    </>
  ),
  // A dotted trail with compass points
  PATHFINDER: (
    <>
      <circle cx={CENTER} cy={CENTER} r="50" fill="none" strokeWidth="4.500" pathLength="48" strokeDasharray="1.100 0.900" strokeDashoffset="0.550" />
      {around(4, (i) => <path d={i ? "M60 2l6.500 8.500L60 19l-6.500-8.500Z" : "M60-2l9 12-9 12-9-12Z"} stroke="none" />)}
    </>
  ),
  // The rings and cross hairs of a target
  BULLSEYE: (
    <>
      {ring(47, 3)}
      {ring(55, 3)}
      {around(4, () => <path d="M60 1v14" strokeWidth="6" strokeLinecap="round" />)}
    </>
  ),
  // A winner's wreath with a star
  QUIZ_CHAMPION: (
    <>
      <path d="M31 21.500a48 48 0 1 0 58 0" fill="none" strokeWidth="2.500" />
      {leaves(1)}
      {leaves(-1)}
      <path d="M60-1l3.400 7 7.700 1-5.600 5.400 1.400 7.600L60 16.400 53.100 20l1.400-7.600L48.900 7l7.700-1Z" stroke="none" />
    </>
  ),
  // The scalloped edge of a seal
  SCHOLAR: (
    <>
      {ring(51, 8)}
      {around(18, () => <circle cx={CENTER} cy="7" r="7" stroke="none" />)}
    </>
  ),
};

export function AvatarFrameArt({ frame }: { frame: AvatarFrame }) {
  return (
    <svg viewBox="0 0 120 120" aria-hidden="true" data-frame={frame} className="absolute inset-0 h-full w-full overflow-visible fill-reward stroke-reward">
      {ART[frame]}
    </svg>
  );
}
