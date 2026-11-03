package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/** Response for search endpoint — includes query echo and result count. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DictionarySearchResponseDto {

    private String query;
    private int    resultCount;
    private List<DictionaryTermSummaryDto> results;
}
