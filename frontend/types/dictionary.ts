// ─── Dictionary Types ─────────────────────────────────────────────

export type DifficultyLevel = "BEGINNER" | "INTERMEDIATE" | "ADVANCED";

export type DictionaryCategoryName =
  | "Personal Finance"
  | "Banking"
  | "Saving"
  | "Investing"
  | "Stocks"
  | "Mutual Funds"
  | "ETFs"
  | "Bonds"
  | "Loans"
  | "Insurance"
  | "Taxation"
  | "Retirement"
  | "Credit"
  | "Economics";

export interface DictionaryTermSummary {
  id: string;
  term: string;
  slug: string;
  shortDefinition: string;
  category: string;
  difficulty: DifficultyLevel;
  abbreviation?: string;
  featured: boolean;
  bookmarked: boolean;
}

export interface DictionaryTermDetail {
  id: string;
  term: string;
  slug: string;
  shortDefinition: string;
  fullDefinition: string;
  category: string;
  difficulty: DifficultyLevel;
  example?: string;
  whyItMatters?: string;
  pronunciation?: string;
  abbreviation?: string;
  featured: boolean;
  bookmarked: boolean;
  relatedTerms: DictionaryTermSummary[];
  relatedLesson?: RelatedLesson | null;
}

export interface RelatedLesson {
  id: string;
  title: string;
  slug: string;
  categorySlug: string;
  categoryName: string;
}

export interface DictionarySearchResponse {
  query: string;
  resultCount: number;
  results: DictionaryTermSummary[];
}

export interface DictionaryCategoryDto {
  name: string;
  termCount: number;
  icon: string;
}

export interface DictionaryBookmark {
  id: string;
  termId: string;
  termSlug: string;
  termName: string;
  termShortDefinition: string;
  category: string;
  difficulty: DifficultyLevel;
  bookmarkedAt: string;
}

export interface DictionaryPage<T> {
  content: T[];
  totalElements: number;
  totalPages: number;
  size: number;
  number: number;
  first: boolean;
  last: boolean;
}
