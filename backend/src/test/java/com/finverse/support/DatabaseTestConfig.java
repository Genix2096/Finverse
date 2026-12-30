package com.finverse.support;

import com.finverse.service.AchievementService;
import com.finverse.service.BadgeService;
import com.finverse.service.CommunityCategoryService;
import com.finverse.service.CommunityPostService;
import com.finverse.service.CommunityReplyService;
import com.finverse.service.CommunityXpService;
import com.finverse.service.LearningPathService;
import com.finverse.service.LessonProgressService;
import com.finverse.service.LessonService;
import com.finverse.service.MilestoneService;
import com.finverse.service.ProfileProgressService;
import com.finverse.service.ProfileService;
import com.finverse.service.RoadmapService;
import com.finverse.service.StreakService;
import com.finverse.service.UserService;
import com.finverse.service.UsernameService;
import com.finverse.service.XpService;
import com.finverse.service.agent.AgentDailyPlanService;
import jakarta.persistence.EntityManagerFactory;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Import;
import org.springframework.data.jpa.repository.config.EnableJpaAuditing;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.orm.jpa.JpaTransactionManager;
import org.springframework.orm.jpa.LocalContainerEntityManagerFactoryBean;
import org.springframework.orm.jpa.vendor.HibernateJpaVendorAdapter;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.annotation.EnableTransactionManagement;
import tools.jackson.databind.ObjectMapper;

import javax.sql.DataSource;

/**
 * The real repositories and services on a temporary database with all
 * migrations applied. Set up by hand instead of with Spring Boot, which would
 * read .env and could connect to the real database.
 *
 * Not marked @Configuration, because the app's own component scan would find it.
 */
@EnableJpaAuditing
@EnableTransactionManagement
@EnableJpaRepositories("com.finverse.repository")
@Import({
    UserService.class, UsernameService.class, ProfileService.class, ProfileProgressService.class,
    BadgeService.class, AchievementService.class, MilestoneService.class, XpService.class, StreakService.class,
    LearningPathService.class, LessonProgressService.class, LessonService.class, RoadmapService.class,
    CommunityPostService.class, CommunityReplyService.class, CommunityCategoryService.class,
    CommunityXpService.class, AgentDailyPlanService.class
})
public class DatabaseTestConfig {

    @Bean
    DataSource dataSource() {
        DataSource database = TestDatabase.create();
        TestDatabase.migrate(database, "latest");
        return database;
    }

    @Bean
    ObjectMapper objectMapper() {
        return new ObjectMapper();
    }

    @Bean
    JdbcTemplate jdbcTemplate(DataSource dataSource) {
        return new JdbcTemplate(dataSource);
    }

    @Bean
    LocalContainerEntityManagerFactoryBean entityManagerFactory(DataSource dataSource) {
        var factory = new LocalContainerEntityManagerFactoryBean();
        factory.setDataSource(dataSource);
        factory.setPackagesToScan("com.finverse.entity");
        factory.setJpaVendorAdapter(new HibernateJpaVendorAdapter());
        factory.getJpaPropertyMap().put("hibernate.default_schema", "public");
        return factory;
    }

    @Bean
    PlatformTransactionManager transactionManager(EntityManagerFactory entityManagerFactory) {
        return new JpaTransactionManager(entityManagerFactory);
    }

    /** Adds a user straight to the database and returns the id. */
    public static java.util.UUID addUser(JdbcTemplate db, String username) {
        return db.queryForObject("""
            INSERT INTO users (first_name, last_name, email, password, username, avatar_id)
            VALUES ('Asha', 'Rao', ? || '@example.com', 'x', ?, 1) RETURNING id
            """, java.util.UUID.class, username, username);
    }
}
