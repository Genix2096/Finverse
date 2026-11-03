package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

/** Full article DTO for the detail page. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class NewsArticleDto {
    private UUID    id;
    private String  title;
    private String  slug;
    private String  description;
    private String  content;
    private String  sourceName;
    private String  sourceUrl;
    private String  imageUrl;
    private String  author;
    private String  category;
    private String  impact;
    private boolean featured;
    private boolean bookmarked;
    private Instant publishedAt;
    private Instant fetchedAt;

    /** Related articles in the same category. */
    private List<NewsArticleSummaryDto> related;
}
