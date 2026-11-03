"use client";

import { useState } from "react";
import { motion, AnimatePresence } from "framer-motion";
import { Star, Quote, ChevronLeft, ChevronRight, Trophy } from "lucide-react";
import { SectionWrapper, SectionHeader } from "@/components/ui/SectionWrapper";
import { testimonials } from "@/lib/constants";

export function TestimonialsSection() {
  const [activeIndex, setActiveIndex] = useState(0);

  const prev = () =>
    setActiveIndex((i) => (i - 1 + testimonials.length) % testimonials.length);
  const next = () =>
    setActiveIndex((i) => (i + 1) % testimonials.length);

  return (
    <SectionWrapper id="testimonials" className="bg-[#0A0A0A]">
      <SectionHeader
        badge="Success Stories"
        title="Loved by"
        titleHighlight="50,000+ learners"
        description="Real stories from real people who transformed their financial lives with FinVerse."
      />

      {/* Desktop Grid */}
      <div className="hidden md:grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-3">
        {testimonials.map((t, idx) => (
          <motion.div
            key={t.id}
            initial={{ opacity: 0, y: 24 }}
            whileInView={{ opacity: 1, y: 0 }}
            viewport={{ once: true, margin: "-50px" }}
            transition={{ duration: 0.5, delay: idx * 0.07, ease: "easeOut" }}
          >
            <div className="group relative flex h-full flex-col rounded-2xl border border-[rgba(255,255,255,0.06)] bg-[rgba(255,255,255,0.02)] p-6 transition-all duration-300 hover:-translate-y-1 hover:border-[rgba(255,255,255,0.1)] hover:bg-[rgba(255,255,255,0.04)] hover:shadow-[0_8px_40px_rgba(0,0,0,0.4)]">
              {/* Quote Icon */}
              <Quote
                size={24}
                className="mb-4 text-[rgba(255,107,53,0.3)] shrink-0"
              />

              {/* Stars */}
              <div className="mb-3 flex items-center gap-1">
                {[...Array(t.rating)].map((_, i) => (
                  <Star
                    key={i}
                    size={13}
                    className="fill-amber-400 text-amber-400"
                  />
                ))}
              </div>

              {/* Quote */}
              <p className="flex-1 text-sm leading-relaxed text-[#A1A1AA] mb-5">
                &ldquo;{t.quote}&rdquo;
              </p>

              {/* Achievement */}
              {t.achievement && (
                <div className="mb-4 flex items-center gap-2 rounded-lg border border-[rgba(255,107,53,0.15)] bg-[rgba(255,107,53,0.06)] px-3 py-2">
                  <Trophy size={13} className="text-[#FF6B35] shrink-0" />
                  <span className="text-xs font-semibold text-[#FF6B35]">
                    {t.achievement}
                  </span>
                </div>
              )}

              {/* Author */}
              <div className="flex items-center gap-3">
                <div
                  className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full text-xs font-bold text-white"
                  style={{
                    background: `linear-gradient(135deg, #FF6B35, #E55A24)`,
                  }}
                >
                  {t.avatar}
                </div>
                <div>
                  <p className="text-sm font-semibold text-white">{t.name}</p>
                  <p className="text-xs text-[#52525B]">
                    {t.role} · {t.company}
                  </p>
                </div>
              </div>
            </div>
          </motion.div>
        ))}
      </div>

      {/* Mobile Carousel */}
      <div className="md:hidden">
        <AnimatePresence mode="wait">
          <motion.div
            key={activeIndex}
            initial={{ opacity: 0, x: 40 }}
            animate={{ opacity: 1, x: 0 }}
            exit={{ opacity: 0, x: -40 }}
            transition={{ duration: 0.3, ease: "easeOut" }}
          >
            <div className="rounded-2xl border border-[rgba(255,255,255,0.06)] bg-[rgba(255,255,255,0.02)] p-6">
              <Quote size={24} className="mb-4 text-[rgba(255,107,53,0.3)]" />
              <div className="mb-3 flex items-center gap-1">
                {[...Array(testimonials[activeIndex].rating)].map((_, i) => (
                  <Star key={i} size={13} className="fill-amber-400 text-amber-400" />
                ))}
              </div>
              <p className="mb-5 text-sm leading-relaxed text-[#A1A1AA]">
                &ldquo;{testimonials[activeIndex].quote}&rdquo;
              </p>
              {testimonials[activeIndex].achievement && (
                <div className="mb-4 flex items-center gap-2 rounded-lg border border-[rgba(255,107,53,0.15)] bg-[rgba(255,107,53,0.06)] px-3 py-2">
                  <Trophy size={13} className="text-[#FF6B35]" />
                  <span className="text-xs font-semibold text-[#FF6B35]">
                    {testimonials[activeIndex].achievement}
                  </span>
                </div>
              )}
              <div className="flex items-center gap-3">
                <div className="flex h-9 w-9 items-center justify-center rounded-full text-xs font-bold text-white bg-gradient-to-br from-[#FF6B35] to-[#E55A24]">
                  {testimonials[activeIndex].avatar}
                </div>
                <div>
                  <p className="text-sm font-semibold text-white">
                    {testimonials[activeIndex].name}
                  </p>
                  <p className="text-xs text-[#52525B]">
                    {testimonials[activeIndex].role} · {testimonials[activeIndex].company}
                  </p>
                </div>
              </div>
            </div>
          </motion.div>
        </AnimatePresence>

        {/* Carousel Controls */}
        <div className="mt-6 flex items-center justify-center gap-4">
          <button
            onClick={prev}
            className="flex h-9 w-9 items-center justify-center rounded-full border border-[rgba(255,255,255,0.1)] bg-[rgba(255,255,255,0.04)] text-[#71717A] hover:text-white hover:border-[rgba(255,255,255,0.2)] transition-all"
            aria-label="Previous testimonial"
          >
            <ChevronLeft size={18} />
          </button>
          <div className="flex items-center gap-2">
            {testimonials.map((_, idx) => (
              <button
                key={idx}
                onClick={() => setActiveIndex(idx)}
                className="h-1.5 rounded-full transition-all duration-300"
                style={{
                  width: idx === activeIndex ? 24 : 6,
                  background: idx === activeIndex ? "#FF6B35" : "rgba(255,255,255,0.2)",
                }}
                aria-label={`Go to testimonial ${idx + 1}`}
              />
            ))}
          </div>
          <button
            onClick={next}
            className="flex h-9 w-9 items-center justify-center rounded-full border border-[rgba(255,255,255,0.1)] bg-[rgba(255,255,255,0.04)] text-[#71717A] hover:text-white hover:border-[rgba(255,255,255,0.2)] transition-all"
            aria-label="Next testimonial"
          >
            <ChevronRight size={18} />
          </button>
        </div>
      </div>

      {/* Bottom CTA Banner */}
      <motion.div
        initial={{ opacity: 0, y: 20 }}
        whileInView={{ opacity: 1, y: 0 }}
        viewport={{ once: true }}
        transition={{ duration: 0.5 }}
        className="mt-16 rounded-2xl border border-[rgba(255,107,53,0.15)] bg-gradient-to-br from-[rgba(255,107,53,0.08)] to-[rgba(255,107,53,0.02)] p-8 text-center"
      >
        <p className="text-2xl font-bold text-white mb-2">
          Join 50,000+ learners on their path to financial freedom
        </p>
        <p className="text-sm text-[#71717A] mb-6">
          Start your journey today — completely free.
        </p>
        <div className="flex flex-col sm:flex-row items-center justify-center gap-4">
          <button className="inline-flex items-center gap-2 rounded-xl bg-[#FF6B35] px-7 py-3.5 text-sm font-semibold text-white shadow-lg shadow-[rgba(255,107,53,0.3)] hover:bg-[#E55A24] hover:shadow-[rgba(255,107,53,0.5)] hover:scale-[1.02] active:scale-[0.98] transition-all duration-200">
            Start Learning Free
            <ChevronRight size={16} />
          </button>
          <span className="text-xs text-[#52525B]">
            No credit card required · Free forever
          </span>
        </div>
      </motion.div>
    </SectionWrapper>
  );
}
