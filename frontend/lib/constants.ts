import type {
  SiteConfig,
  NavItem,
  Feature,
  LearningCategory,
  RoadmapStep,
  Testimonial,
  Stat,
  CalculatorPreview,
  FooterSection,
} from "@/types";

// ─── Site Metadata ───────────────────────────────────────────────
export const siteConfig: SiteConfig = {
  name: "FinVerse",
  tagline: "Learn Finance. Build Wealth. Make Better Decisions.",
  description:
    "FinVerse is a modern finance education platform that helps users master personal finance through structured learning, interactive tools, and AI assistance.",
  url: "https://finverse.app",
  keywords: [
    "finance education",
    "personal finance",
    "financial literacy",
    "investing",
    "budgeting",
    "wealth building",
    "financial calculators",
    "AI finance tutor",
  ],
  social: {
    twitter: "https://twitter.com/finverse",
    github: "https://github.com/finverse",
    linkedin: "https://linkedin.com/company/finverse",
    discord: "https://discord.gg/finverse",
  },
};

// ─── Navigation Links ────────────────────────────────────────────
export const navLinks: NavItem[] = [
  { label: "Learn", href: "/learn" },
  { label: "News", href: "/news" },
  { label: "Roadmap", href: "/roadmap" },
  { label: "Calculators", href: "/calculators" },
  { label: "AI Tutor", href: "/ai-tutor" },
  { label: "Community", href: "/community" },
  { label: "Dictionary", href: "/dictionary" },
  { label: "Agent", href: "/agent" },
];

// ─── Hero Stats ───────────────────────────────────────────────────
export const heroStats: Stat[] = [
  { value: "50,000", label: "Active Learners", suffix: "+" },
  { value: "200", label: "Finance Modules", suffix: "+" },
  { value: "4.9", label: "Average Rating", suffix: "/5" },
  { value: "95", label: "Financial Literacy Boost", suffix: "%" },
];

// ─── Features ────────────────────────────────────────────────────
export const features: Feature[] = [
  {
    id: "learning-modules",
    icon: "BookOpen",
    title: "Structured Learning",
    description:
      "Master finance through curated modules from budgeting basics to advanced investing strategies, organized into clear learning paths.",
    tag: "Core",
    color: "#FF6B35",
  },
  {
    id: "roadmap",
    icon: "Map",
    title: "Interactive Roadmap",
    description:
      "Follow a personalized financial roadmap that guides you from zero to financial freedom, step by step.",
    tag: "Guided",
    color: "#3B82F6",
  },
  {
    id: "ai-tutor",
    icon: "Bot",
    title: "AI Finance Tutor",
    description:
      "Ask anything about finance. Get instant, accurate answers powered by advanced AI — available 24/7.",
    tag: "AI Powered",
    color: "#8B5CF6",
  },
  {
    id: "calculators",
    icon: "Calculator",
    title: "Smart Calculators",
    description:
      "Plan your financial future with interactive calculators for SIP, EMI, compound interest, retirement, and more.",
    tag: "Tools",
    color: "#10B981",
  },
  {
    id: "quiz",
    icon: "Trophy",
    title: "Quiz & XP System",
    description:
      "Test your knowledge, earn experience points, unlock achievements, and track your progress on the leaderboard.",
    tag: "Gamified",
    color: "#F59E0B",
  },
  {
    id: "community",
    icon: "Users",
    title: "Community Forum",
    description:
      "Connect with thousands of learners. Share insights, ask questions, and grow together in our vibrant community.",
    tag: "Community",
    color: "#EC4899",
  },
  {
    id: "news",
    icon: "Newspaper",
    title: "Finance News",
    description:
      "Stay ahead with curated financial news, market updates, and analysis — all in one place.",
    tag: "Real-time",
    color: "#14B8A6",
  },
  {
    id: "dictionary",
    icon: "BookMarked",
    title: "Finance Dictionary",
    description:
      "Instantly look up definitions for 500+ finance terms with clear, jargon-free explanations.",
    tag: "Reference",
    color: "#6366F1",
  },
];

// ─── Learning Categories ──────────────────────────────────────────
export const learningCategories: LearningCategory[] = [
  {
    id: "personal-finance",
    title: "Personal Finance",
    description: "Budgeting, saving, and managing your money.",
    icon: "Wallet",
    moduleCount: 24,
    difficulty: "Beginner",
    color: "#FF6B35",
    gradient: "from-orange-500/20 to-orange-600/5",
  },
  {
    id: "investing",
    title: "Investing",
    description: "Stocks, mutual funds, ETFs, and portfolio building.",
    icon: "TrendingUp",
    moduleCount: 36,
    difficulty: "Intermediate",
    color: "#3B82F6",
    gradient: "from-blue-500/20 to-blue-600/5",
  },
  {
    id: "tax-planning",
    title: "Tax Planning",
    description: "ITR filing, tax saving instruments, and deductions.",
    icon: "FileText",
    moduleCount: 18,
    difficulty: "Intermediate",
    color: "#8B5CF6",
    gradient: "from-violet-500/20 to-violet-600/5",
  },
  {
    id: "insurance",
    title: "Insurance",
    description: "Life, health, and term insurance fundamentals.",
    icon: "Shield",
    moduleCount: 12,
    difficulty: "Beginner",
    color: "#10B981",
    gradient: "from-emerald-500/20 to-emerald-600/5",
  },
  {
    id: "real-estate",
    title: "Real Estate",
    description: "Property investment, REITs, and mortgage planning.",
    icon: "Building2",
    moduleCount: 15,
    difficulty: "Advanced",
    color: "#F59E0B",
    gradient: "from-amber-500/20 to-amber-600/5",
  },
  {
    id: "crypto",
    title: "Crypto & Web3",
    description: "Blockchain, DeFi, and digital asset management.",
    icon: "Coins",
    moduleCount: 20,
    difficulty: "Advanced",
    color: "#EC4899",
    gradient: "from-pink-500/20 to-pink-600/5",
  },
];

// ─── Roadmap Steps ────────────────────────────────────────────────
export const roadmapSteps: RoadmapStep[] = [
  {
    id: "foundation",
    phase: 1,
    title: "Financial Foundation",
    description: "Build your base — budgeting, emergency funds, and good money habits.",
    topics: ["Budgeting 101", "Emergency Fund", "Debt Management", "Credit Score"],
    status: "available",
    estimatedTime: "2 weeks",
  },
  {
    id: "saving-goals",
    phase: 2,
    title: "Saving & Goals",
    description: "Set financial goals and build systematic saving habits.",
    topics: ["SMART Goals", "Saving Strategies", "Sinking Funds", "Automation"],
    status: "available",
    estimatedTime: "2 weeks",
  },
  {
    id: "investing-basics",
    phase: 3,
    title: "Investment Basics",
    description: "Start your investment journey with low-risk vehicles.",
    topics: ["Mutual Funds", "SIP", "Index Funds", "Risk Management"],
    status: "coming-soon",
    estimatedTime: "3 weeks",
  },
  {
    id: "tax-optimization",
    phase: 4,
    title: "Tax Optimization",
    description: "Legally minimize your tax liability and maximize returns.",
    topics: ["80C Deductions", "ELSS", "NPS", "Capital Gains"],
    status: "coming-soon",
    estimatedTime: "2 weeks",
  },
  {
    id: "wealth-building",
    phase: 5,
    title: "Wealth Building",
    description: "Advanced strategies for long-term wealth creation.",
    topics: ["Direct Stocks", "ETFs", "Real Estate", "Asset Allocation"],
    status: "locked",
    estimatedTime: "4 weeks",
  },
];

// ─── Calculator Previews ──────────────────────────────────────────
export const calculatorPreviews: CalculatorPreview[] = [
  {
    id: "sip",
    title: "SIP Calculator",
    description: "Calculate returns on your monthly SIP investments",
    icon: "TrendingUp",
    color: "#3B82F6",
  },
  {
    id: "compound-interest",
    title: "Compound Interest",
    description: "See how your money grows over time",
    icon: "BarChart3",
    color: "#10B981",
  },
  {
    id: "emi",
    title: "EMI Calculator",
    description: "Plan your loan repayments efficiently",
    icon: "CreditCard",
    color: "#8B5CF6",
  },
  {
    id: "retirement",
    title: "Retirement Planner",
    description: "Build your retirement corpus step by step",
    icon: "Sunset",
    color: "#F59E0B",
  },
];

// ─── Testimonials ─────────────────────────────────────────────────
export const testimonials: Testimonial[] = [
  {
    id: "1",
    name: "Priya Sharma",
    role: "Software Engineer",
    company: "Infosys",
    avatar: "PS",
    quote:
      "FinVerse completely changed how I think about money. Within 3 months of following the roadmap, I paid off my credit card debt and started my first SIP!",
    rating: 5,
    achievement: "Cleared ₹1.2L debt",
  },
  {
    id: "2",
    name: "Rahul Mehta",
    role: "Product Manager",
    company: "Flipkart",
    avatar: "RM",
    quote:
      "The AI Tutor is incredible. I asked 50+ questions about ELSS vs PPF and got instant, accurate answers. Better than any book I've read.",
    rating: 5,
    achievement: "Saved ₹60K in taxes",
  },
  {
    id: "3",
    name: "Ananya Krishnan",
    role: "Marketing Lead",
    company: "Swiggy",
    avatar: "AK",
    quote:
      "I went from knowing nothing about investing to confidently managing a ₹5L portfolio. The calculators and quizzes made it addictive to learn!",
    rating: 5,
    achievement: "Portfolio up 18%",
  },
  {
    id: "4",
    name: "Vikram Nair",
    role: "Freelance Designer",
    company: "Independent",
    avatar: "VN",
    quote:
      "As a freelancer, financial planning felt overwhelming. FinVerse's structured modules broke it down perfectly. Now I file my own ITR!",
    rating: 5,
    achievement: "50% tax savings",
  },
  {
    id: "5",
    name: "Sneha Patel",
    role: "Data Scientist",
    company: "PhonePe",
    avatar: "SP",
    quote:
      "The community forum is a gem. Real people sharing real experiences. And the XP system kept me motivated to complete every module.",
    rating: 5,
    achievement: "Reached Level 15",
  },
  {
    id: "6",
    name: "Arjun Gupta",
    role: "Startup Founder",
    company: "TechVenture",
    avatar: "AG",
    quote:
      "Every entrepreneur should use FinVerse. The modules on business finance, taxation, and cash flow management are gold.",
    rating: 5,
    achievement: "30% better margins",
  },
];

// ─── Footer Links ─────────────────────────────────────────────────
export const footerSections: FooterSection[] = [
  {
    title: "Platform",
    links: [
      { label: "Learning Modules", href: "/learn" },
      { label: "Roadmap", href: "/roadmap" },
      { label: "Calculators", href: "/calculators" },
      { label: "AI Tutor", href: "/ai-tutor" },
      { label: "Finance Dictionary", href: "/dictionary" },
    ],
  },
  {
    title: "Community",
    links: [
      { label: "Forum", href: "/community" },
      { label: "Leaderboard", href: "/leaderboard" },
      { label: "Events", href: "/events" },
      { label: "Newsletter", href: "/newsletter" },
    ],
  },
  {
    title: "Company",
    links: [
      { label: "About", href: "/about" },
      { label: "Blog", href: "/blog" },
      { label: "Careers", href: "/careers" },
      { label: "Press", href: "/press" },
    ],
  },
  {
    title: "Legal",
    links: [
      { label: "Privacy Policy", href: "/privacy" },
      { label: "Terms of Service", href: "/terms" },
      { label: "Disclaimer", href: "/disclaimer" },
      { label: "Cookie Policy", href: "/cookies" },
    ],
  },
];
