package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;
import java.util.UUID;

/** Full details for the term detail page. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DictionaryTermDetailDto {

    private UUID   id;
    private String term;
    private String slug;
    private String shortDefinition;
    private String fullDefinition;
    private String category;
    private String difficulty;
    private String example;
    private String whyItMatters;
    private String pronunciation;
    private String abbreviation;
    private boolean featured;
    private boolean bookmarked;

    /** Populated related terms (compact summaries). */
    private List<DictionaryTermSummaryDto> relatedTerms;

    /** The related lesson, if any. */
    private RelatedLessonDto relatedLesson;

    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class RelatedLessonDto {
        private UUID   id;
        private String title;
        private String slug;
        private String categorySlug;
        private String categoryName;
    }
}
