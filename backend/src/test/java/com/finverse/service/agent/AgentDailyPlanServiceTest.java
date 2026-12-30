package com.finverse.service.agent;

import com.finverse.dto.AgentDailyPlanDto;
import com.finverse.dto.AgentDailyPlanItemDto;
import com.finverse.entity.User;
import com.finverse.entity.UserOnboarding;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.UserRepository;
import com.finverse.support.DatabaseTestConfig;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.junit.jupiter.SpringJUnitConfig;

import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

/** Saving the plan. What goes into it is covered by {@link AgentDailyPlanTest}. */
@SpringJUnitConfig(DatabaseTestConfig.class)
class AgentDailyPlanServiceTest {

    @Autowired AgentDailyPlanService plans;
    @Autowired UserRepository        users;
    @Autowired JdbcTemplate          db;

    private User asha;

    @BeforeEach
    void oneUser() {
        db.update("DELETE FROM users WHERE id <> ?", User.DELETED_USER_ID);
        asha = users.findById(DatabaseTestConfig.addUser(db, "asha1111")).orElseThrow();
    }

    @Test
    void regenerating_replacesTheOnePlanOfTheDay() {
        AgentDailyPlanDto first = plans.getTodaysPlan(asha, context(15));
        assertThat(first.getItems()).isNotEmpty();
        plans.setItemCompleted(asha.getId(), first.getId(), 0, true);

        AgentDailyPlanDto second = plans.regenerate(asha, context(30));

        assertThat(second.getBudgetMinutes()).isEqualTo(30);
        assertThat(second.getItems()).isNotEmpty().noneMatch(AgentDailyPlanItemDto::isCompleted);
        assertThat(db.queryForObject("SELECT count(*) FROM agent_daily_plans", Integer.class)).isEqualTo(1);
    }

    @Test
    void regenerating_worksWithoutAPlanToo() {
        assertThat(plans.regenerate(asha, context(15)).getItems()).isNotEmpty();
    }

    @Test
    void aTick_isStillThereLater() {
        UUID plan = plans.getTodaysPlan(asha, context(15)).getId();

        AgentDailyPlanDto ticked = plans.setItemCompleted(asha.getId(), plan, 0, true);
        assertThat(ticked.getCompletedMinutes()).isPositive();
        assertThat(plans.getTodaysPlan(asha, context(15)).getItems().get(0).isCompleted()).isTrue();

        plans.setItemCompleted(asha.getId(), plan, 0, false);
        assertThat(plans.getTodaysPlan(asha, context(15)).getItems().get(0).isCompleted()).isFalse();
    }

    @Test
    void onlyItemsOfYourOwnPlan_canBeTicked() {
        AgentDailyPlanDto plan = plans.getTodaysPlan(asha, context(15));
        UUID ravi = DatabaseTestConfig.addUser(db, "ravi2222");

        assertNotFound(() -> plans.setItemCompleted(ravi, plan.getId(), 0, true));
        assertNotFound(() -> plans.setItemCompleted(asha.getId(), plan.getId(), -1, true));
        assertNotFound(() -> plans.setItemCompleted(asha.getId(), plan.getId(), plan.getItems().size(), true));
        assertThat(plans.getTodaysPlan(asha, context(15)).getItems())
            .noneMatch(AgentDailyPlanItemDto::isCompleted);
    }

    private static void assertNotFound(org.assertj.core.api.ThrowableAssert.ThrowingCallable call) {
        assertThatThrownBy(call).isInstanceOf(FinVerseException.class).hasMessageContaining("not found");
    }

    private UserLearningContext context(int minutes) {
        return UserLearningContext.builder()
            .userId(asha.getId())
            .userDisplayName("Asha")
            .knowledgeLevel(UserOnboarding.KnowledgeLevel.BEGINNER)
            .learningGoal(UserOnboarding.LearningGoal.INVESTING)
            .dailyStudyMinutes(minutes)
            .build();
    }
}
