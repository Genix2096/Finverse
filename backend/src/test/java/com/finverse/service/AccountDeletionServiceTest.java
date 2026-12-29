package com.finverse.service;

import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.UserRepository;
import com.finverse.support.DatabaseTestConfig;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Import;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.test.context.junit.jupiter.SpringJUnitConfig;

import java.util.List;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.Mockito.doThrow;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@SpringJUnitConfig({DatabaseTestConfig.class, AccountDeletionServiceTest.Config.class})
class AccountDeletionServiceTest {

    @Import(AccountDeletionService.class)
    static class Config {
        @Bean
        PasswordEncoder passwordEncoder() {
            return new BCryptPasswordEncoder(4);
        }
    }

    /** Not exactly 15 days: the clocks of the database and Java can differ by some milliseconds. */
    private static final String JUST_OVER_15_DAYS = "15 days 1 minute";

    @Autowired AccountDeletionService service;
    @Autowired UserRepository         users;
    @Autowired PasswordEncoder        encoder;
    @Autowired JdbcTemplate           db;

    private UUID asha;
    private UUID ravi;

    @BeforeEach
    void twoUsers() {
        db.update("DELETE FROM community_posts");
        db.update("DELETE FROM users WHERE id <> ?", User.DELETED_USER_ID);
        asha = DatabaseTestConfig.addUser(db, "asha1111");
        ravi = DatabaseTestConfig.addUser(db, "ravi2222");
        db.update("UPDATE users SET password = ?", encoder.encode("right"));
        db.update("""
            INSERT INTO user_sessions (id, user_id, created_at, expires_at)
            VALUES (gen_random_uuid(), ?, now(), now() + interval '1 day')
            """, asha);
    }

    private User load(UUID id) {
        return users.findById(id).orElseThrow();
    }

    private void requestedAgo(UUID id, String interval) {
        db.update("UPDATE users SET deletion_requested_at = now() - ?::interval WHERE id = ?", interval, id);
    }

    private long count(String sql, Object... args) {
        return db.queryForObject("SELECT COUNT(*) FROM " + sql, Long.class, args);
    }

    // ─── Requesting ───────────────────────────────────────────────

    @Test
    void deleting_onlyMakesTheAccountInactive_andSignsOutEverywhere() {
        service.request(load(asha), "right");

        assertThat(load(asha).isDeletionRequested()).isTrue();
        assertThat(count("user_sessions WHERE user_id = ?", asha)).isZero();
        assertThat(service.findDue()).isEmpty();
        assertThat(load(ravi).isDeletionRequested()).isFalse();
    }

    @Test
    void wrongPassword_changesNothing() {
        assertThatThrownBy(() -> service.request(load(asha), "wrong"))
            .isInstanceOf(FinVerseException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.UNAUTHORIZED);

        assertThat(load(asha).isDeletionRequested()).isFalse();
        assertThat(count("user_sessions WHERE user_id = ?", asha)).isOne();
    }

    @Test
    void savingAUserLoadedEarlier_doesNotUndoTheRequest() {
        User loadedBefore = load(asha);
        service.request(loadedBefore, "right");
        users.save(loadedBefore);
        assertThat(load(asha).isDeletionRequested()).isTrue();
    }

    // ─── Coming back ──────────────────────────────────────────────

    @Test
    void loggingInWithin15Days_bringsTheAccountBack() {
        requestedAgo(asha, "14 days 23 hours");
        assertThat(service.restore(load(asha))).isTrue();
        assertThat(load(asha).isDeletionRequested()).isFalse();
        assertThat(service.restore(load(asha))).as("already active").isFalse();
    }

    @Test
    void after15Days_loggingInIsRefused_evenBeforeTheAccountIsErased() {
        requestedAgo(asha, JUST_OVER_15_DAYS);
        User user = load(asha);
        assertThatThrownBy(() -> service.restore(user))
            .isInstanceOf(FinVerseException.class)
            .hasFieldOrPropertyWithValue("status", HttpStatus.UNAUTHORIZED);
        assertThat(load(asha).isDeletionRequested()).isTrue();
    }

    // ─── Erasing ──────────────────────────────────────────────────

    @Test
    void erasing_keepsForumTextUnderTheSharedAccount_andRemovesEverythingElse() {
        UUID post  = addPost(asha, "Kept", false);
        UUID gone  = addPost(asha, "Removed by its author", true);
        UUID other = addPost(ravi, "Someone else's", false);
        db.update("INSERT INTO community_replies (post_id, user_id, content) VALUES (?, ?, 'My reply')", other, asha);
        db.update("INSERT INTO community_replies (post_id, user_id, content) VALUES (?, ?, 'His reply')", post, ravi);
        db.update("INSERT INTO community_post_likes (post_id, user_id) VALUES (?, ?)", other, asha);
        db.update("UPDATE community_posts SET like_count = 1 WHERE id = ?", other);
        requestedAgo(asha, JUST_OVER_15_DAYS);

        assertThat(service.findDue()).containsExactly(asha);
        service.erase(asha);

        assertThat(users.findById(asha)).isEmpty();
        assertThat(count("user_sessions WHERE user_id = ?", asha)).isZero();
        assertThat(count("community_posts WHERE id = ? AND user_id = ? AND content = 'Kept'", post, User.DELETED_USER_ID)).isOne();
        assertThat(count("community_posts WHERE id = ? AND content = ''", gone)).isOne();
        assertThat(count("community_replies WHERE user_id = ? AND content = 'My reply'", User.DELETED_USER_ID)).isOne();
        assertThat(count("community_replies WHERE user_id = ?", ravi)).isOne();
        assertThat(count("community_posts WHERE id = ? AND like_count = 0", other)).isOne();
    }

    @Test
    void anAccountThatCameBack_orIsStillWaiting_isNotErased() {
        requestedAgo(asha, "14 days 23 hours");
        service.erase(asha);
        service.erase(ravi);
        assertThat(count("users WHERE id IN (?, ?)", asha, ravi)).isEqualTo(2);
    }

    @Test
    void oneFailure_doesNotHoldUpTheOthers() {
        AccountDeletionService failing = mock(AccountDeletionService.class);
        when(failing.findDue()).thenReturn(List.of(asha, ravi));
        doThrow(new IllegalStateException("database is busy")).when(failing).erase(asha);

        new AccountDeletionScheduler(failing).eraseDueAccounts();

        verify(failing).erase(ravi);
    }

    private UUID addPost(UUID author, String text, boolean removed) {
        return db.queryForObject("""
            INSERT INTO community_posts (user_id, category_id, title, content, slug, deleted)
            VALUES (?, (SELECT id FROM community_categories LIMIT 1), ?, ?, gen_random_uuid()::text, ?) RETURNING id
            """, UUID.class, author, text, text, removed);
    }
}
