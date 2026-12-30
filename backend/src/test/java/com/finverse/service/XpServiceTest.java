package com.finverse.service;

import com.finverse.entity.User;
import com.finverse.repository.UserRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

class XpServiceTest {

    private final UserRepository userRepository = mock(UserRepository.class);
    private final XpService      service        = new XpService(userRepository);

    @ParameterizedTest
    @CsvSource({
        "0, 1", "99, 1", "100, 2", "4399, 9",
        "4400, 10", "4899, 10", "4900, 11", "5399, 11", "5400, 12", "9400, 20"
    })
    void computeLevel_keepsRisingPast10(int xp, int expectedLevel) {
        assertThat(service.computeLevel(xp)).isEqualTo(expectedLevel);
    }

    @Test
    void computeLevel_matchesTheThresholdShownToUsers() {
        for (int level = 2; level <= 60; level++) {
            int threshold = service.xpForLevel(level);
            assertThat(service.computeLevel(threshold)).isEqualTo(level);
            assertThat(service.computeLevel(threshold - 1)).isEqualTo(level - 1);
        }
    }

    @Test
    void takeBackXp_lowersTheLevel_butNeverBelowZero() {
        UUID userId = UUID.randomUUID();
        User user = User.builder().xpPoints(105).level(2).build();
        when(userRepository.findById(userId)).thenReturn(Optional.of(user));

        service.takeBackXp(userId, 10);
        assertThat(user.getXpPoints()).isEqualTo(95);
        assertThat(user.getLevel()).isEqualTo(1);

        service.takeBackXp(userId, 500);
        assertThat(user.getXpPoints()).isZero();
    }

    @Test
    void awardXp_movesAUserPastLevel10() {
        UUID userId = UUID.randomUUID();
        User user = User.builder().xpPoints(4880).level(10).build();
        when(userRepository.findById(userId)).thenReturn(Optional.of(user));

        assertThat(service.awardXp(userId, 50)).isEqualTo(4930);
        assertThat(user.getLevel()).isEqualTo(11);
    }
}
