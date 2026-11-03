package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.UUID;

/** Lightweight summary used in list views, search results, and cards. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DictionaryTermSummaryDto {

    private UUID   id;
    private String term;
    private String slug;
    private String shortDefinition;
    private String category;
    private String difficulty;
    private String abbreviation;
    private boolean featured;
    private boolean bookmarked;
}
