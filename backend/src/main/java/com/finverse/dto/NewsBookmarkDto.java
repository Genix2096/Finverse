package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class NewsBookmarkDto {
    private UUID          id;
    private UUID          articleId;
    private String        articleTitle;
    private String        articleSlug;
    private String        sourceName;
    private String        imageUrl;
    private String        category;
    private LocalDateTime createdAt;
}
