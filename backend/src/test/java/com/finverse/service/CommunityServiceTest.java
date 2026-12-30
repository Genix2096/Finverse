package com.finverse.service;

import com.finverse.dto.CommunityReplyDto;
import com.finverse.dto.CommunityStatsDto;
import com.finverse.dto.CreatePostRequest;
import com.finverse.dto.CreateReplyRequest;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.UserRepository;
import com.finverse.support.DatabaseTestConfig;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.junit.jupiter.SpringJUnitConfig;

import java.util.List;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

/** Discussions and replies together, on a real database. */
@SpringJUnitConfig(DatabaseTestConfig.class)
class CommunityServiceTest {

    @Autowired CommunityPostService  posts;
    @Autowired CommunityReplyService replies;
    @Autowired UserRepository        users;
    @Autowired JdbcTemplate          db;

    private User asha;
    private User ravi;

    @BeforeEach
    void twoUsers() {
        db.update("DELETE FROM community_replies");
        db.update("DELETE FROM community_posts");
        db.update("DELETE FROM users WHERE id <> ?", User.DELETED_USER_ID);
        asha = users.findById(DatabaseTestConfig.addUser(db, "asha1111")).orElseThrow();
        ravi = users.findById(DatabaseTestConfig.addUser(db, "ravi2222")).orElseThrow();
    }

    // ─── XP ───────────────────────────────────────────────────────

    @Test
    void postingAndDeletingAgainAndAgain_earnsNothing() {
        posts.delete(post(asha), asha);
        int afterTheFirstPost = xp(asha);
        assertThat(afterTheFirstPost).isEqualTo(25); // the bonus for the first post

        for (int i = 0; i < 3; i++) posts.delete(post(asha), asha);

        assertThat(xp(asha)).isEqualTo(afterTheFirstPost);
    }

    @Test
    void deletingASolvedDiscussion_takesBackTheXpForSolvingItToo() {
        UUID post = post(asha);
        posts.markSolved(post, asha);
        assertThat(xp(asha)).isEqualTo(40);

        posts.delete(post, asha);

        assertThat(xp(asha)).isEqualTo(25);
    }

    @Test
    void deletingAReply_takesItsXpBack() {
        UUID reply = reply(post(asha), null, ravi);
        assertThat(xp(ravi)).isEqualTo(5);

        replies.delete(reply, ravi);

        assertThat(xp(ravi)).isZero();
    }

    // ─── Statistics ───────────────────────────────────────────────

    @Test
    void statistics_leaveOutDeletedDiscussionsAndTheirReplies() {
        UUID solved = post(asha);
        posts.markSolved(solved, asha);
        reply(solved, null, ravi);
        replies.delete(reply(solved, null, ravi), ravi);
        UUID deleted = post(asha);
        posts.markSolved(deleted, asha);
        reply(deleted, null, ravi);
        posts.delete(deleted, asha);

        CommunityStatsDto stats = posts.getStats();

        assertThat(stats.getTotalPosts()).isEqualTo(1);
        assertThat(stats.getSolvedPosts()).isEqualTo(1);
        assertThat(stats.getTotalReplies()).isEqualTo(1);
        assertThat(stats.getTotalMembers()).isEqualTo(2); // not the stand-in for deleted users
    }

    // ─── Deleted replies ──────────────────────────────────────────

    @Test
    void aDeletedReply_leavesItsPlace_whileOthersHaveAnsweredIt() {
        UUID post = post(asha);
        UUID parent = reply(post, null, ravi);
        UUID answer = reply(post, parent, asha);

        replies.delete(parent, ravi);

        assertThat(shown(post)).singleElement().satisfies(r -> {
            assertThat(r.isDeleted()).isTrue();
            assertThat(r.getContent()).isEmpty();
            assertThat(r.getAuthor().getUsername()).isEqualTo("Anonymous");
            assertThat(r.getChildren()).extracting(CommunityReplyDto::getId).containsExactly(answer);
        });
        assertThatThrownBy(() -> reply(post, parent, asha)).isInstanceOf(FinVerseException.class);

        replies.delete(answer, asha);
        assertThat(shown(post)).isEmpty();
    }

    @Test
    void onlyTheAuthor_canDelete() {
        UUID post = post(asha);
        UUID reply = reply(post, null, asha);

        assertThatThrownBy(() -> posts.delete(post, ravi)).isInstanceOf(FinVerseException.class);
        assertThatThrownBy(() -> replies.delete(reply, ravi)).isInstanceOf(FinVerseException.class);
        assertThat(shown(post)).hasSize(1);
    }

    private UUID post(User author) {
        CreatePostRequest request = new CreatePostRequest();
        request.setTitle("How do I start?");
        request.setContent("I would like to save some money.");
        request.setCategoryId(db.queryForObject("SELECT id FROM community_categories LIMIT 1", UUID.class));
        return posts.create(request, author).getId();
    }

    private UUID reply(UUID post, UUID parent, User author) {
        CreateReplyRequest request = new CreateReplyRequest();
        request.setContent("Write down what you spend.");
        request.setParentReplyId(parent);
        return replies.create(post, request, author).getId();
    }

    private List<CommunityReplyDto> shown(UUID post) {
        return replies.getReplies(post, 0, 20, asha).getContent();
    }

    private int xp(User user) {
        return db.queryForObject("SELECT xp_points FROM users WHERE id = ?", Integer.class, user.getId());
    }
}
