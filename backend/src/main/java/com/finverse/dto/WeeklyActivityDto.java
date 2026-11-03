package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Daily XP / activity data point for the 7-day activity chart.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class WeeklyActivityDto {

    /** ISO date string: yyyy-MM-dd */
    private String date;

    /** Total XP earned on this day (from quiz attempts + lessons read). */
    private int xpEarned;

    /** Number of lessons read / continued on this day. */
    private int lessonsRead;

    /** Number of quizzes completed on this day. */
    private int quizzesCompleted;
}
