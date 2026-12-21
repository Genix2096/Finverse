"use client";

import { motion, AnimatePresence } from "framer-motion";
import { useEffect, useState } from "react";

interface XPAnimationProps {
  xp: number;
}

export default function XPAnimation({ xp }: XPAnimationProps) {
  const [particles, setParticles] = useState<
    { id: number; x: number; y: number; rotate: number }[]
  >([]);

  useEffect(() => {
    setParticles(
      Array.from({ length: 12 }, (_, i) => ({
        id: i,
        x: (Math.random() - 0.5) * 200,
        y: -(Math.random() * 150 + 50),
        rotate: Math.random() * 360,
      }))
    );
  }, []);

  return (
    <div className="fixed inset-0 z-50 pointer-events-none flex items-center justify-center">
      {/* Main XP burst */}
      <motion.div
        initial={{ scale: 0, opacity: 0 }}
        animate={{ scale: [0, 1.3, 1], opacity: [0, 1, 1] }}
        exit={{ scale: 0, opacity: 0 }}
        transition={{ duration: 0.5, ease: "backOut" }}
        className="relative"
      >
        {/* Glow ring */}
        <motion.div
          animate={{ scale: [1, 2], opacity: [0.6, 0] }}
          transition={{ duration: 1, repeat: 2 }}
          className="absolute inset-0 rounded-full bg-primary/40 blur-xl"
        />

        {/* XP badge */}
        <div className="relative z-10 px-8 py-6 rounded-2xl bg-gradient-to-br from-primary to-[#E85D2A] shadow-2xl shadow-primary/40 border border-primary/30">
          <motion.p
            animate={{ y: [0, -8, 0] }}
            transition={{ duration: 0.6, repeat: 2 }}
            className="text-4xl font-black text-primary-foreground text-center"
          >
            +{xp} XP
          </motion.p>
          <p className="text-primary-foreground text-center text-sm font-semibold mt-1">
            ⚡ Experience Earned!
          </p>
        </div>
      </motion.div>

      {/* Floating particles */}
      {particles.map((p) => (
        <motion.div
          key={p.id}
          initial={{ x: 0, y: 0, opacity: 1, scale: 1 }}
          animate={{ x: p.x, y: p.y, opacity: 0, scale: 0, rotate: p.rotate }}
          transition={{ duration: 1.2, ease: "easeOut" }}
          className="absolute w-3 h-3 rounded-full bg-violet-400"
          style={{ top: "50%", left: "50%" }}
        />
      ))}
    </div>
  );
}
