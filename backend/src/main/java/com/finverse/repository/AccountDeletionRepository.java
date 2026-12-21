package com.finverse.repository;

import com.finverse.entity.User;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.Repository;
import org.springframework.data.repository.query.Param;

import java.util.UUID;

/** The steps of deleting an account. Call them through AccountDeletionService only. */
public interface AccountDeletionRepository extends Repository<User, UUID> {

    /** Makes new posts, likes and other rows of this user wait until the deletion is done. */
    @Query(value = "SELECT password FROM users WHERE id = :userId FOR UPDATE", nativeQuery = true)
    String lockAndGetPassword(@Param("userId") UUID userId);

    @Modifying
    @Query(value = """
            UPDATE community_posts SET like_count = GREATEST(like_count - 1, 0)
            WHERE id IN (SELECT post_id FROM community_post_likes WHERE user_id = :userId)
            """, nativeQuery = true)
    void takeBackPostLikes(@Param("userId") UUID userId);

    @Modifying
    @Query(value = """
            UPDATE community_replies SET like_count = GREATEST(like_count - 1, 0)
            WHERE id IN (SELECT reply_id FROM community_reply_likes WHERE user_id = :userId)
            """, nativeQuery = true)
    void takeBackReplyLikes(@Param("userId") UUID userId);

    /** The user had already removed these, so their text goes too. */
    @Modifying
    @Query(value = """
            UPDATE community_posts SET title = 'Deleted', content = '', slug = 'deleted-' || id
            WHERE user_id = :userId AND deleted
            """, nativeQuery = true)
    void eraseRemovedPosts(@Param("userId") UUID userId);

    @Modifying
    @Query(value = "UPDATE community_replies SET content = '' WHERE user_id = :userId AND deleted", nativeQuery = true)
    void eraseRemovedReplies(@Param("userId") UUID userId);

    @Modifying
    @Query(value = "UPDATE community_posts SET user_id = :newOwner WHERE user_id = :userId", nativeQuery = true)
    void movePosts(@Param("userId") UUID userId, @Param("newOwner") UUID newOwner);

    @Modifying
    @Query(value = "UPDATE community_replies SET user_id = :newOwner WHERE user_id = :userId", nativeQuery = true)
    void moveReplies(@Param("userId") UUID userId, @Param("newOwner") UUID newOwner);

    /** Every table with personal data points to the user with ON DELETE CASCADE, so this empties them all. */
    @Modifying
    @Query(value = "DELETE FROM users WHERE id = :userId", nativeQuery = true)
    void deleteUser(@Param("userId") UUID userId);
}
