package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.Instant;
import java.util.UUID;

/** Summary DTO used in list/grid views — omits full content. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class NewsArticleSummaryDto {
    private UUID    id;
    private String  title;
    private String  slug;
    private String  description;
    private String  sourceName;
    private String  sourceUrl;
    private String  imageUrl;
    private String  author;
    private String  category;
    private String  impact;
    private boolean featured;
    private Instant publishedAt;
    private boolean bookmarked;  // populated when user is authenticated
}
