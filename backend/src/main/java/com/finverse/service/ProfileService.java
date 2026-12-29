package com.finverse.service;

import com.finverse.dto.ProfileDto;
import com.finverse.dto.UpdateAvatarRequest;
import com.finverse.dto.UpdateProfileRequest;
import com.finverse.entity.AvatarFrame;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.UserAchievementRepository;
import com.finverse.repository.UserLearningPathRepository;
import com.finverse.repository.UserRepository;
import com.finverse.util.IndiaTime;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.Arrays;
import java.util.EnumSet;
import java.util.Set;
import java.util.UUID;
import java.util.stream.Collectors;

/** The signed-in user's own details, avatar and frame. Callers pass the id of the login, never one from a request. */
@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class ProfileService {

    static final int MIN_AGE = 14;
    private static final LocalDate EARLIEST_DATE_OF_BIRTH = LocalDate.of(1900, 1, 1);

    private final UserRepository             userRepository;
    private final UserAchievementRepository  userAchievementRepository;
    private final UserLearningPathRepository userLearningPathRepository;
    private final XpService                  xpService;
    private final StreakService              streakService;

    public ProfileDto getProfile(UUID userId) {
        User user = userRepository.findById(userId).orElseThrow(() -> FinVerseException.notFound("User"));
        Set<AvatarFrame> unlocked = unlockedFrames(userId);

        return ProfileDto.builder()
            .firstName(user.getFirstName())
            .lastName(user.getLastName())
            .username(user.getHandle())
            .usernameChangeAllowedAt(UsernameService.nextChangeAt(user))
            .dateOfBirth(user.getDateOfBirth())
            .memberSince(user.getCreatedAt())
            .avatarId(user.getAvatarId())
            .avatarBg(user.getAvatarBackground())
            .selectedFrame(user.getSelectedFrame())
            .frames(Arrays.stream(AvatarFrame.values())
                .map(f -> new ProfileDto.Frame(f, f.getLabel(), f.getRequirement(), unlocked.contains(f)))
                .toList())
            .xp(xpService.summary(user))
            .streak(streakService.getStreak(userId))
            .build();
    }

    // ─── Details ──────────────────────────────────────────────────

    @Transactional
    public void updateDetails(UUID userId, UpdateProfileRequest request) {
        checkDateOfBirth(request.getDateOfBirth(), IndiaTime.today());
        userRepository.updateDetails(userId,
            request.getFirstName().trim(), request.getLastName().trim(), request.getDateOfBirth());
    }

    static void checkDateOfBirth(LocalDate dateOfBirth, LocalDate today) {
        if (dateOfBirth == null) return;
        if (dateOfBirth.isAfter(today)) {
            throw new FinVerseException("Your date of birth can't be in the future.");
        }
        if (dateOfBirth.isAfter(today.minusYears(MIN_AGE))) {
            throw new FinVerseException("You must be at least " + MIN_AGE + " years old.");
        }
        if (dateOfBirth.isBefore(EARLIEST_DATE_OF_BIRTH)) {
            throw new FinVerseException("Please check the year of your date of birth.");
        }
    }

    // ─── Avatar and frame ─────────────────────────────────────────

    /** @throws FinVerseException 403 if the user has not unlocked the frame */
    @Transactional
    public void updateAvatar(UUID userId, UpdateAvatarRequest request) {
        AvatarFrame frame = request.getSelectedFrame();
        if (frame != null && !unlockedFrames(userId).contains(frame)) {
            throw FinVerseException.forbidden(
                "You haven't unlocked the " + frame.getLabel() + " frame yet. " + frame.getRequirement() + " to get it.");
        }
        userRepository.updateAvatar(userId, request.getAvatarId(), request.getAvatarBg(), frame);
    }

    private Set<AvatarFrame> unlockedFrames(UUID userId) {
        Set<String> achievements = userAchievementRepository.findCodesByUserId(userId);
        Set<AvatarFrame> unlocked = Arrays.stream(AvatarFrame.values())
            .filter(frame -> achievements.contains(frame.getAchievementCode()))
            .collect(Collectors.toCollection(() -> EnumSet.noneOf(AvatarFrame.class)));

        // Paths finished before V33 only get their achievement with the user's next lesson or quiz
        if (userLearningPathRepository.existsByUserIdAndCompletedAtIsNotNull(userId)) {
            unlocked.add(AvatarFrame.PATHFINDER);
        }
        return unlocked;
    }
}
