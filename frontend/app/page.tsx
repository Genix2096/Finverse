import { Navbar } from "@/components/layout/Navbar";
import { Footer } from "@/components/layout/Footer";
import { HeroSection } from "@/components/sections/HeroSection";
import { FeaturesSection } from "@/components/sections/FeaturesSection";
import { LearningCategoriesSection } from "@/components/sections/LearningCategoriesSection";
import { RoadmapPreviewSection } from "@/components/sections/RoadmapPreviewSection";
import { AiTutorPreviewSection } from "@/components/sections/AiTutorPreviewSection";
import { CalculatorPreviewSection } from "@/components/sections/CalculatorPreviewSection";
import { TestimonialsSection } from "@/components/sections/TestimonialsSection";

export default function HomePage() {
  return (
    <div className="relative flex min-h-screen flex-col bg-background text-foreground">
      <Navbar />
      <main id="main" tabIndex={-1} className="outline-none flex-1">
        <HeroSection />
        <FeaturesSection />
        <LearningCategoriesSection />
        <RoadmapPreviewSection />
        <AiTutorPreviewSection />
        <CalculatorPreviewSection />
        <TestimonialsSection />
      </main>
      <Footer />
    </div>
  );
}
