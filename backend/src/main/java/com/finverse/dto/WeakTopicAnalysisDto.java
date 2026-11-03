package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * Full weak topic analysis returned by GET /roadmap/weak-topics.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class WeakTopicAnalysisDto {

    /** All topics analysed (sorted by avgScore ASC — weakest first). */
    private List<WeakTopicDto> topics;

    /** Subset of topics where avgScore < 70%. */
    private List<WeakTopicDto> weakTopics;

    /** Total number of quiz attempts analysed. */
    private long totalAttempts;

    /** Overall average score across all categories. */
    private double overallAvgScore;

    /** True if the user has taken at least one quiz. */
    private boolean hasData;
}
