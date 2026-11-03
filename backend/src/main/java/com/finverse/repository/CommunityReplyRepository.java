package com.finverse.repository;

import com.finverse.entity.CommunityReply;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface CommunityReplyRepository extends JpaRepository<CommunityReply, UUID> {

    /** Top-level replies for a post (no parent). */
    @Query("SELECT r FROM CommunityReply r JOIN FETCH r.user " +
           "WHERE r.post.id = :postId AND r.parentReply IS NULL AND r.deleted = false " +
           "ORDER BY r.accepted DESC, r.createdAt ASC")
    Page<CommunityReply> findTopLevelByPostId(@Param("postId") UUID postId, Pageable pageable);

    /** Child replies for a given parent reply. */
    @Query("SELECT r FROM CommunityReply r JOIN FETCH r.user " +
           "WHERE r.parentReply.id = :parentId AND r.deleted = false " +
           "ORDER BY r.createdAt ASC")
    List<CommunityReply> findChildReplies(@Param("parentId") UUID parentId);

    /** Replies by user (for user profile page). */
    @Query("SELECT r FROM CommunityReply r JOIN FETCH r.post " +
           "WHERE r.user.id = :userId AND r.deleted = false " +
           "ORDER BY r.createdAt DESC")
    Page<CommunityReply> findByUserId(@Param("userId") UUID userId, Pageable pageable);

    long countByPostIdAndDeletedFalse(UUID postId);

    @Modifying
    @Query("UPDATE CommunityReply r SET r.likeCount = r.likeCount + :delta WHERE r.id = :id")
    void incrementLikeCount(@Param("id") UUID id, @Param("delta") int delta);

    /** Clear any previously accepted replies for a post before setting new one. */
    @Modifying
    @Query("UPDATE CommunityReply r SET r.accepted = false WHERE r.post.id = :postId")
    void clearAccepted(@Param("postId") UUID postId);
}
