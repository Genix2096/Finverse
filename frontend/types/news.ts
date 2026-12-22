// ─── News Types ──────────────────────────────────────────────────────────────

export type NewsCategory =
  | "INDIA_MARKETS"
  | "GLOBAL_MARKETS"
  | "STOCKS"
  | "MUTUAL_FUNDS"
  | "BANKING"
  | "PERSONAL_FINANCE"
  | "TAX"
  | "ECONOMY"
  | "IPO"
  | "FINTECH"
  | "COMMODITIES";

export type NewsImpact =
  | "POSITIVE"
  | "NEGATIVE"
  | "MIXED"
  | "NEUTRAL"
  | "UNKNOWN";

export interface NewsArticleSummary {
  id: string;
  title: string;
  slug: string;
  description: string | null;
  sourceName: string;
  sourceUrl: string;
  imageUrl: string | null;
  author: string | null;
  category: NewsCategory;
  impact: NewsImpact;
  featured: boolean;
  publishedAt: string | null; // ISO-8601
  bookmarked: boolean;
}

export interface NewsArticle extends NewsArticleSummary {
  content: string | null;
  fetchedAt: string | null;
  related: NewsArticleSummary[];
}

export interface NewsPage {
  articles: NewsArticleSummary[];
  page: number;
  size: number;
  totalElements: number;
  totalPages: number;
  first: boolean;
  last: boolean;
}

export interface NewsBookmark {
  id: string;
  articleId: string;
  articleTitle: string;
  articleSlug: string;
  sourceName: string;
  imageUrl: string | null;
  category: NewsCategory;
  createdAt: string;
}

export interface NewsAnalysis {
  articleSlug: string;
  articleTitle: string;
  simpleExplanation: string | null;
  whyItMatters: string | null;
  impactOnIndianInvestors: string | null;
  conceptsToUnderstand: string[] | null;
  beginnerTakeaway: string | null;
  relatedLessonSlugs: string[] | null;
  rawAnalysis: string;
}

// ─── Category Metadata ────────────────────────────────────────────────────────

export interface NewsCategoryMeta {
  value: NewsCategory;
  label: string;
  emoji: string;
}

export const NEWS_CATEGORIES: NewsCategoryMeta[] = [
  { value: "INDIA_MARKETS",    label: "Indian Markets",   emoji: "🇮🇳" },
  { value: "GLOBAL_MARKETS",   label: "Global Markets",   emoji: "🌍" },
  { value: "STOCKS",           label: "Stocks",           emoji: "📈" },
  { value: "MUTUAL_FUNDS",     label: "Mutual Funds",     emoji: "💼" },
  { value: "BANKING",          label: "Banking",          emoji: "🏦" },
  { value: "PERSONAL_FINANCE", label: "Personal Finance", emoji: "💰" },
  { value: "TAX",              label: "Tax",              emoji: "📋" },
  { value: "ECONOMY",          label: "Economy",          emoji: "🏛️" },
  { value: "IPO",              label: "IPO",              emoji: "🚀" },
  { value: "FINTECH",          label: "FinTech",          emoji: "⚡" },
  { value: "COMMODITIES",      label: "Commodities",      emoji: "🥇" },
];

export function getCategoryMeta(cat: NewsCategory): NewsCategoryMeta {
  return NEWS_CATEGORIES.find((c) => c.value === cat) ?? NEWS_CATEGORIES[7];
}

// ─── Market context (educational) ────────────────────────────────────────────

export interface MarketIndex {
  name: string;
  symbol: string;
  region: "india" | "global" | "other";
  description: string;
}

export const MARKET_INDICES: MarketIndex[] = [
  { name: "NIFTY 50",     symbol: "NSEI",    region: "india",  description: "Top 50 companies on NSE" },
  { name: "SENSEX",       symbol: "BSESN",   region: "india",  description: "Top 30 companies on BSE" },
  { name: "NIFTY Bank",   symbol: "NSEBANK", region: "india",  description: "Top banking sector stocks" },
  { name: "S&P 500",      symbol: "GSPC",    region: "global", description: "500 large US companies" },
  { name: "NASDAQ",       symbol: "IXIC",    region: "global", description: "US technology index" },
  { name: "Dow Jones",    symbol: "DJI",     region: "global", description: "30 major US companies" },
  { name: "Gold",         symbol: "GC=F",    region: "other",  description: "Gold futures (USD/oz)" },
  { name: "Crude Oil",    symbol: "CL=F",    region: "other",  description: "WTI crude oil (USD/bbl)" },
  { name: "USD/INR",      symbol: "USDINR",  region: "other",  description: "US Dollar to Indian Rupee" },
];
