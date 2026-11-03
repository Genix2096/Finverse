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
public class LessonProgressDto {

    private UUID            lessonId;
    private LessonSummaryDto lesson;
    private int             progressPercentage;
    private boolean         completed;
    private int             lastReadPosition;
    private LocalDateTime   lastOpened;
}
