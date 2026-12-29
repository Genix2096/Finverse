package com.finverse.entity;

import lombok.Getter;
import lombok.RequiredArgsConstructor;

/** Decorations around an avatar, each unlocked by an achievement. Achievements are never taken back. */
@Getter
@RequiredArgsConstructor
public enum AvatarFrame {

    WEEK_FLAME("Week flame", "Learn 7 days in a row", "STREAK_7_DAYS"),
    MONTH_FLAME("Month flame", "Learn 30 days in a row", "STREAK_30_DAYS"),
    PATHFINDER("Pathfinder", "Finish every lesson of a learning path", "COMPLETE_ANY_PATH"),
    BULLSEYE("Bullseye", "Score 100% on a quiz", "PERFECT_SCORE_FIRST"),
    QUIZ_CHAMPION("Quiz champion", "Pass 10 quizzes", "PASS_10_QUIZZES"),
    SCHOLAR("Scholar", "Complete 25 lessons", "COMPLETE_25_LESSONS");

    private final String label;
    private final String requirement;
    private final String achievementCode;
}
