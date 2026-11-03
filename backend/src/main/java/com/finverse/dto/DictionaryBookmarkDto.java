package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.util.UUID;

/** Bookmark record returned to the client. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DictionaryBookmarkDto {

    private UUID   id;
    private UUID   termId;
    private String termSlug;
    private String termName;
    private String termShortDefinition;
    private String category;
    private String difficulty;
    private LocalDateTime bookmarkedAt;
}
