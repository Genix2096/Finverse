package com.finverse.service;

import com.finverse.dto.SelectPathRequest;
import com.finverse.entity.User;
import com.finverse.repository.UserRepository;
import com.finverse.support.DatabaseTestConfig;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.junit.jupiter.SpringJUnitConfig;

import static org.assertj.core.api.Assertions.assertThat;

@SpringJUnitConfig(DatabaseTestConfig.class)
class RoadmapServiceTest {

    @Autowired RoadmapService      roadmaps;
    @Autowired LearningPathService paths;
    @Autowired UserRepository      users;
    @Autowired JdbcTemplate        db;

    private User asha;

    @BeforeEach
    void oneUser() {
        db.update("DELETE FROM users WHERE id <> ?", User.DELETED_USER_ID);
        asha = users.findById(DatabaseTestConfig.addUser(db, "asha1111")).orElseThrow();
    }

    @Test
    void withoutAPath_showsTheOneChosenLast() {
        choose("insurance-essentials");
        choose("tax-planning");
        assertThat(pathOf(asha)).isEqualTo("tax-planning");

        choose("insurance-essentials");
        assertThat(pathOf(asha)).isEqualTo("insurance-essentials");
    }

    @Test
    void withoutAPath_guestsAndNewUsersGetTheDefault() {
        assertThat(pathOf(null)).isEqualTo("personal-finance-fundamentals");
        assertThat(pathOf(asha)).isEqualTo("personal-finance-fundamentals");
    }

    @Test
    void aPathThatWasAskedFor_wins() {
        choose("tax-planning");

        assertThat(roadmaps.getRoadmap(asha, "insurance-essentials").getPath().getSlug())
            .isEqualTo("insurance-essentials");
    }

    private void choose(String slug) {
        paths.selectPath(asha, new SelectPathRequest(slug));
    }

    private String pathOf(User user) {
        return roadmaps.getRoadmap(user, null).getPath().getSlug();
    }
}
