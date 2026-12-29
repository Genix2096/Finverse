package com.finverse.service;

import com.finverse.dto.ProfileDto;
import com.finverse.dto.UpdateAvatarRequest;
import com.finverse.dto.UpdateProfileRequest;
import com.finverse.entity.AvatarBackground;
import com.finverse.entity.AvatarFrame;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.support.DatabaseTestConfig;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;
import org.junit.jupiter.params.provider.EnumSource;
import org.junit.jupiter.params.provider.ValueSource;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.junit.jupiter.SpringJUnitConfig;

import java.time.LocalDate;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatCode;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

@SpringJUnitConfig(DatabaseTestConfig.class)
class ProfileServiceTest {

    private static final LocalDate TODAY = LocalDate.of(2026, 12, 22);

    @Autowired ProfileService profiles;
    @Autowired XpService      xpService;
    @Autowired JdbcTemplate   db;

    private UUID asha;

    @BeforeEach
    void oneUser() {
        db.update("DELETE FROM users WHERE id <> ?", User.DELETED_USER_ID);
        asha = DatabaseTestConfig.addUser(db, "asha1111");
    }

    private void unlock(String achievementCode) {
        db.update("INSERT INTO user_achievements (user_id, achievement_id) SELECT ?, id FROM achievements WHERE code = ?", asha, achievementCode);
    }

    private void equip(AvatarFrame frame) {
        UpdateAvatarRequest request = new UpdateAvatarRequest();
        request.setAvatarId(7);
        request.setAvatarBg(AvatarBackground.PEACH);
        request.setSelectedFrame(frame);
        profiles.updateAvatar(asha, request);
    }

    // ─── Age check ────────────────────────────────────────────────

    @ParameterizedTest
    @CsvSource({"2012-12-22, exactly 14 today", "2000-02-29, leap day", "1900-01-01, oldest allowed"})
    void acceptedDatesOfBirth(LocalDate date, String why) {
        assertThatCode(() -> ProfileService.checkDateOfBirth(date, TODAY)).as(why).doesNotThrowAnyException();
    }

    @ParameterizedTest
    @CsvSource({
        "2012-12-23, at least 14", "2026-12-22, at least 14", "2026-12-23, in the future", "1899-12-31, check the year",
    })
    void refusedDatesOfBirth(LocalDate date, String message) {
        assertThatThrownBy(() -> ProfileService.checkDateOfBirth(date, TODAY))
            .isInstanceOf(FinVerseException.class).hasMessageContaining(message)
            .hasFieldOrPropertyWithValue("status", HttpStatus.BAD_REQUEST);
    }

    @Test
    void details_areTrimmedAndSaved_andTheDateOfBirthCanBeRemoved() {
        save("  Asha Devi ", " Rao ", LocalDate.of(1999, 5, 4));
        ProfileDto profile = profiles.getProfile(asha);
        assertThat(profile.getFirstName()).isEqualTo("Asha Devi");
        assertThat(profile.getLastName()).isEqualTo("Rao");
        assertThat(profile.getDateOfBirth()).isEqualTo("1999-05-04");
        assertThat(profile.getUsername()).as("not tied to the name").isEqualTo("asha1111");

        save("Asha", "Rao", null);
        assertThat(profiles.getProfile(asha).getDateOfBirth()).isNull();
    }

    @Test
    void anUnderageDate_changesNothing() {
        assertThatThrownBy(() -> save("Changed", "Name", LocalDate.now().minusYears(13))).isInstanceOf(FinVerseException.class);
        assertThat(profiles.getProfile(asha).getFirstName()).isEqualTo("Asha");
    }

    @Test
    void savingDetails_keepsXp() {
        xpService.awardXp(asha, 120);
        save("Asha", "Rao", null);
        assertThat(profiles.getProfile(asha).getXp().getTotalXp()).isEqualTo(120);
        assertThat(profiles.getProfile(asha).getXp().getLevel()).isEqualTo(2);
    }

    private void save(String firstName, String lastName, LocalDate dateOfBirth) {
        UpdateProfileRequest request = new UpdateProfileRequest();
        request.setFirstName(firstName);
        request.setLastName(lastName);
        request.setDateOfBirth(dateOfBirth);
        profiles.updateDetails(asha, request);
    }

    // ─── Frames ───────────────────────────────────────────────────

    @ParameterizedTest
    @EnumSource(AvatarFrame.class)
    void aLockedFrame_is403_andAnUnlockedOneCanBeWorn(AvatarFrame frame) {
        assertThatThrownBy(() -> equip(frame)).isInstanceOf(FinVerseException.class)
            .hasMessageContaining(frame.getLabel()).hasFieldOrPropertyWithValue("status", HttpStatus.FORBIDDEN);
        assertThat(profiles.getProfile(asha).getAvatarId()).as("nothing was saved").isEqualTo(1);

        unlock(frame.getAchievementCode());
        equip(frame);

        ProfileDto profile = profiles.getProfile(asha);
        assertThat(profile.getSelectedFrame()).isEqualTo(frame);
        assertThat(profile.getAvatarId()).isEqualTo(7);
        assertThat(profile.getAvatarBg()).isEqualTo(AvatarBackground.PEACH);
        assertThat(profile.getFrames()).filteredOn(ProfileDto.Frame::unlocked).extracting(ProfileDto.Frame::key).containsExactly(frame);
    }

    @Test
    void anotherFramesAchievement_doesNotHelp() {
        unlock("STREAK_7_DAYS");
        assertThatThrownBy(() -> equip(AvatarFrame.MONTH_FLAME)).isInstanceOf(FinVerseException.class);
    }

    @Test
    void theFrameCanBeTakenOff() {
        unlock("STREAK_7_DAYS");
        equip(AvatarFrame.WEEK_FLAME);
        equip(null);
        assertThat(profiles.getProfile(asha).getSelectedFrame()).isNull();
    }

    @ParameterizedTest
    @ValueSource(strings = {
        "STREAK_7_DAYS", "STREAK_30_DAYS", "COMPLETE_ANY_PATH", "PERFECT_SCORE_FIRST", "PASS_10_QUIZZES", "COMPLETE_25_LESSONS",
    })
    void everyFrameNeedsAnAchievementThatExists(String code) {
        assertThat(db.queryForObject("SELECT COUNT(*) FROM achievements WHERE code = ?", Long.class, code)).isOne();
        assertThat(AvatarFrame.values()).extracting(AvatarFrame::getAchievementCode).contains(code).hasSize(6);
    }
}
