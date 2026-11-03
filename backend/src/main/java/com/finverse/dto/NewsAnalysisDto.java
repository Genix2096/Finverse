package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/** AI-generated educational analysis for a news article. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class NewsAnalysisDto {
    private String       articleSlug;
    private String       articleTitle;
    /** Plain-English explanation of the news event. */
    private String       simpleExplanation;
    /** Why this matters in the broader economic context. */
    private String       whyItMatters;
    /** How Indian investors might be affected (educational, not advice). */
    private String       impactOnIndianInvestors;
    /** Finance concepts relevant to this news. */
    private List<String> conceptsToUnderstand;
    /** One-sentence beginner takeaway. */
    private String       beginnerTakeaway;
    /** Slugs of related FinVerse lessons. */
    private List<String> relatedLessonSlugs;
    /** Raw AI markdown output (full response). */
    private String       rawAnalysis;
}
