package com.finverse.service;

import com.finverse.dto.BadgeDto;
import com.finverse.dto.ProfileDto;
import com.finverse.dto.ProfileProgressDto;
import com.finverse.dto.ProgressRequest;
import com.finverse.dto.SelectPathRequest;
import com.finverse.entity.AvatarFrame;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.UserRepository;
import com.finverse.support.DatabaseTestConfig;
import com.finverse.util.IndiaTime;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.junit.jupiter.SpringJUnitConfig;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

@SpringJUnitConfig(DatabaseTestConfig.class)
class ProfileProgressServiceTest {

    private static final String PATH = "insurance-essentials";

    @Autowired ProfileProgressService progress;
    @Autowired ProfileService         profiles;
    @Autowired StreakService          streaks;
    @Autowired BadgeService           badges;
    @Autowired LearningPathService    paths;
    @Autowired LessonProgressService  lessons;
    @Autowired UserRepository         users;
    @Autowired JdbcTemplate           db;

    private UUID asha;

    @BeforeEach
    void oneUser() {
        db.update("DELETE FROM users WHERE id <> ?", User.DELETED_USER_ID);
        asha = DatabaseTestConfig.addUser(db, "asha1111");
    }

    // ─── Calendar and streak ──────────────────────────────────────

    @Test
    void activity_isRecordedOncePerDay() {
        assertThat(progress.getProgress(asha).getActivity().activeDays()).isEmpty();

        streaks.recordActivity(asha);
        streaks.recordActivity(asha);

        ProfileProgressDto.Activity activity = progress.getProgress(asha).getActivity();
        assertThat(activity.activeDays()).containsExactly(IndiaTime.today());
        assertThat(activity.to()).isEqualTo(IndiaTime.today());
        assertThat(activity.from()).isEqualTo(IndiaTime.today().minusYears(1).plusDays(1));
    }

    @Test
    void theCalendar_leavesOutOlderDaysAndOtherUsers() {
        UUID ravi = DatabaseTestConfig.addUser(db, "ravi2222");
        LocalDate today = IndiaTime.today();
        for (LocalDate day : List.of(today.minusYears(1), today.minusMonths(3))) {
            db.update("INSERT INTO user_activity_days VALUES (?, ?)", asha, day);
        }
        db.update("INSERT INTO user_activity_days VALUES (?, ?)", ravi, today.minusDays(2));

        assertThat(progress.getProgress(asha).getActivity().activeDays()).containsExactly(today.minusMonths(3));
    }

    @Test
    void aStreak_isStillShownTheDayAfter_butNotAfterAMissedDay() {
        db.update("INSERT INTO daily_streaks (user_id, current_streak, longest_streak, last_activity_date) VALUES (?, 5, 8, ?)",
            asha, IndiaTime.today().minusDays(1));
        assertThat(streaks.getStreak(asha).getCurrentStreak()).isEqualTo(5);

        db.update("UPDATE daily_streaks SET last_activity_date = ? WHERE user_id = ?", IndiaTime.today().minusDays(2), asha);
        assertThat(streaks.getStreak(asha).getCurrentStreak()).isZero();
        assertThat(streaks.getStreak(asha).getLongestStreak()).isEqualTo(8);
    }

    // ─── Certificates ─────────────────────────────────────────────

    private List<UUID> lessonsOf(String pathSlug) {
        return db.queryForList("""
            SELECT n.lesson_id FROM roadmap_nodes n JOIN learning_paths p ON p.id = n.learning_path_id
            WHERE p.slug = ? ORDER BY n.display_order
            """, UUID.class, pathSlug);
    }

    private void choose(String pathSlug) {
        SelectPathRequest request = new SelectPathRequest();
        request.setPathSlug(pathSlug);
        paths.selectPath(users.findById(asha).orElseThrow(), request);
    }

    private void finish(List<UUID> lessonIds) {
        for (UUID lesson : lessonIds) {
            ProgressRequest request = new ProgressRequest();
            request.setLessonId(lesson);
            request.setProgressPercentage(100);
            request.setCompleted(true);
            lessons.upsertProgress(users.findById(asha).orElseThrow(), request);
        }
    }

    private boolean hasPathfinder() {
        return profiles.getProfile(asha).getFrames().stream()
            .filter(f -> f.key() == AvatarFrame.PATHFINDER).allMatch(ProfileDto.Frame::unlocked);
    }

    private long achievement(String code) {
        return db.queryForObject("""
            SELECT COUNT(*) FROM user_achievements ua JOIN achievements a ON a.id = ua.achievement_id
            WHERE ua.user_id = ? AND a.code = ?
            """, Long.class, asha, code);
    }

    @Test
    void theLastLessonOfAPath_givesTheCertificateAchievementAndFrame() {
        List<UUID> all = lessonsOf(PATH);
        choose(PATH);

        finish(all.subList(0, all.size() - 1));
        assertThat(progress.getProgress(asha).getCertificates()).isEmpty();
        assertThat(hasPathfinder()).isFalse();

        finish(all.subList(all.size() - 1, all.size()));
        assertThat(progress.getProgress(asha).getCertificates()).singleElement().satisfies(c -> {
            assertThat(c.pathTitle()).isEqualTo("Insurance Essentials");
            assertThat(IndiaTime.dayOf(c.completedAt())).isEqualTo(IndiaTime.today());
        });
        assertThat(hasPathfinder()).isTrue();
        assertThat(achievement("COMPLETE_ANY_PATH")).isOne();
        assertThat(achievement("COMPLETE_INVESTING_PATH")).isZero();
    }

    @Test
    void aPathNotChosen_countsOnceItIsChosen() {
        finish(lessonsOf(PATH));
        assertThat(progress.getProgress(asha).getCertificates()).isEmpty();

        choose(PATH);
        assertThat(progress.getProgress(asha).getCertificates()).hasSize(1);
        assertThat(achievement("COMPLETE_ANY_PATH")).isOne();
    }

    @Test
    void namedPaths_unlockTheirOwnAchievement() {
        choose("personal-finance-fundamentals");
        finish(lessonsOf("personal-finance-fundamentals"));
        assertThat(achievement("COMPLETE_PERSONAL_FINANCE_PATH")).isOne();
    }

    @Test
    void aPathFinishedBeforeV33_unlocksTheFrameWithoutTheAchievement() {
        choose(PATH);
        db.update("UPDATE user_learning_paths SET completed_at = NOW() WHERE user_id = ?", asha);
        assertThat(achievement("COMPLETE_ANY_PATH")).isZero();
        assertThat(hasPathfinder()).isTrue();
    }

    // ─── Subject badges ───────────────────────────────────────────

    @ParameterizedTest
    @CsvSource({
        "budgeting, BUDGETING_EXPERT", "stocks, INVESTOR", "etfs, INVESTOR", "mutual-funds, MUTUAL_FUND_EXPLORER",
        "taxation, TAX_WIZARD", "insurance, INSURANCE_GUARDIAN", "retirement-planning, RETIREMENT_PLANNER",
    })
    void aSubjectBadge_comesWithTheLastLessonOfItsCategory(String category, String badge) {
        List<UUID> all = db.queryForList("""
            SELECT l.id FROM lessons l JOIN categories c ON c.id = l.category_id
            WHERE c.slug = ? AND l.published
            """, UUID.class, category);
        assertThat(all).hasSizeGreaterThan(1);

        finish(all.subList(1, all.size()));
        assertThat(subjectBadges()).isEmpty();

        finish(all.subList(0, 1));
        assertThat(subjectBadges()).containsExactly(badge);
    }

    private List<String> subjectBadges() {
        return badges.getEarnedBadges(asha).stream().map(BadgeDto::getCode)
            .filter(List.of("BUDGETING_EXPERT", "INVESTOR", "MUTUAL_FUND_EXPLORER", "TAX_WIZARD",
                "INSURANCE_GUARDIAN", "RETIREMENT_PLANNER")::contains)
            .toList();
    }

    // ─── Pinned badges ────────────────────────────────────────────

    private UUID earn(String badgeCode) {
        return badges.tryUnlock(asha, badgeCode).getId();
    }

    @Test
    void pins_areShownFirst_inTheChosenOrder_andCanBeReplaced() {
        UUID first = earn("FIRST_LESSON"), quiz = earn("FIRST_QUIZ"), streak = earn("STREAK_3");

        badges.pinBadges(asha, List.of(streak, first));
        assertThat(progress.getProgress(asha).getBadges()).extracting(BadgeDto::getId, BadgeDto::getPinnedPosition)
            .containsExactly(org.assertj.core.groups.Tuple.tuple(streak, 1),
                org.assertj.core.groups.Tuple.tuple(first, 2), org.assertj.core.groups.Tuple.tuple(quiz, null));

        badges.pinBadges(asha, List.of(first, streak, quiz));
        assertThat(badges.getEarnedBadges(asha)).extracting(BadgeDto::getId).containsExactly(first, streak, quiz);

        badges.pinBadges(asha, List.of());
        assertThat(badges.getEarnedBadges(asha)).extracting(BadgeDto::getPinnedPosition).containsOnlyNulls();
    }

    @Test
    void badgesThatWereNotEarned_cannotBePinned_andOldPinsStay() {
        UUID first = earn("FIRST_LESSON");
        UUID notEarned = db.queryForObject("SELECT id FROM badges WHERE code = 'LEVEL_20'", UUID.class);
        badges.pinBadges(asha, List.of(first));

        for (List<UUID> bad : List.of(List.of(notEarned), List.of(first, first))) {
            assertThatThrownBy(() -> badges.pinBadges(asha, bad)).isInstanceOf(FinVerseException.class)
                .hasFieldOrPropertyWithValue("status", HttpStatus.BAD_REQUEST);
        }
        assertThat(badges.getEarnedBadges(asha)).extracting(BadgeDto::getPinnedPosition).containsExactly(1);
    }

    // ─── Quiz stats ───────────────────────────────────────────────

    private void quiz(String category, int score, int max) {
        db.update("""
            INSERT INTO quiz_attempts (user_id, lesson_id, score, max_score)
            VALUES (?, (SELECT l.id FROM lessons l JOIN categories c ON c.id = l.category_id WHERE c.slug = ? LIMIT 1), ?, ?)
            """, asha, category, score, max);
    }

    @Test
    void quizStats_averageEveryAttempt_andCompareTopics() {
        List<String> slugs = db.queryForList(
            "SELECT DISTINCT c.slug FROM categories c JOIN lessons l ON l.category_id = c.id ORDER BY 1 LIMIT 2", String.class);

        ProfileProgressDto.QuizStats none = progress.getProgress(asha).getQuizStats();
        assertThat(none.attempts()).isZero();
        assertThat(none.averageScore()).isZero();

        quiz(slugs.get(0), 100, 100);
        quiz(slugs.get(0), 80, 100);
        assertThat(progress.getProgress(asha).getQuizStats().strongest()).as("one topic is not a comparison").isNull();

        quiz(slugs.get(1), 1, 3);
        ProfileProgressDto.QuizStats stats = progress.getProgress(asha).getQuizStats();
        assertThat(stats.attempts()).isEqualTo(3);
        assertThat(stats.averageScore()).isEqualTo(71.1);
        assertThat(stats.strongest().averageScore()).isEqualTo(90.0);
        assertThat(stats.strongest().attempts()).isEqualTo(2);
        assertThat(stats.weakest().averageScore()).isEqualTo(33.3);
    }
}
