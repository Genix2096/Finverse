import { motion } from "framer-motion";

interface SparksProps {
  count: number;
  /** How far they fly, in pixels */
  reach: number;
  delay?: number;
}

/** Small sparks that burst out of the middle of the parent, which must be positioned */
export function Sparks({ count, reach, delay = 0 }: SparksProps) {
  return (
    <span aria-hidden="true" className="pointer-events-none absolute left-1/2 top-1/2">
      {Array.from({ length: count }, (_, i) => {
        const angle = (i / count) * 2 * Math.PI;
        // Every other spark stays closer, so that it doesn't look like a perfect ring
        const distance = i % 2 ? reach : reach * 0.65;
        return (
          <motion.span
            key={i}
            className="absolute -ml-1 -mt-1 h-2 w-2 rounded-full bg-reward"
            initial={{ x: 0, y: 0, opacity: 0, scale: 1 }}
            animate={{
              x: Math.cos(angle) * distance,
              y: Math.sin(angle) * distance,
              opacity: [0, 1, 0],
              scale: 0.3,
            }}
            transition={{ duration: 0.7, ease: "easeOut", delay }}
          />
        );
      })}
    </span>
  );
}
