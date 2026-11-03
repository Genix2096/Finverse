package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/** Paginated response wrapper for news article lists. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class NewsPageDto {
    private List<NewsArticleSummaryDto> articles;
    private int  page;
    private int  size;
    private long totalElements;
    private int  totalPages;
    private boolean first;
    private boolean last;
}
