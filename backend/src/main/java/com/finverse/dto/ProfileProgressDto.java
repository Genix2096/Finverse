package com.finverse.dto;

import lombok.Builder;
import lombok.Data;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

/** GET /users/me/profile/progress */
@Data
@Builder
public class ProfileProgressDto {

    private Activity          activity;
    /** Earned badges only: pinned ones first, then the newest. */
    private List<BadgeDto>    badges;
    /** Finished learning paths, newest first. */
    private List<Certificate> certificates;
    private QuizStats         quizStats;

    /** Active days from {@code from} to {@code to}, both included. {@code to} is the server's today. */
    public record Activity(LocalDate from, LocalDate to, List<LocalDate> activeDays) {}

    public record Certificate(String pathTitle, String pathSlug, LocalDateTime completedAt) {}

    /** {@code strongest} and {@code weakest} are null until quizzes in two topics have different scores. */
    public record QuizStats(long attempts, double averageScore, Topic strongest, Topic weakest) {}

    public record Topic(String name, double averageScore, long attempts) {}
}
