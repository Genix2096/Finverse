package com.finverse.repository;

import com.finverse.entity.CommunityPost;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface CommunityPostRepository extends JpaRepository<CommunityPost, UUID> {

    // ── Feed queries ───────────────────────────────────────────────

    @Query("SELECT p FROM CommunityPost p JOIN FETCH p.user JOIN FETCH p.category " +
           "WHERE p.deleted = false " +
           "AND (:categoryId IS NULL OR p.category.id = :categoryId)")
    Page<CommunityPost> findFeed(
            @Param("categoryId") UUID categoryId,
            Pageable pageable);

    @Query("SELECT p FROM CommunityPost p JOIN FETCH p.user JOIN FETCH p.category " +
           "WHERE p.deleted = false " +
           "AND (:categoryId IS NULL OR p.category.id = :categoryId) " +
           "AND (LOWER(p.title) LIKE CONCAT('%', :search, '%') " +
           "     OR LOWER(p.content) LIKE CONCAT('%', :search, '%'))")
    Page<CommunityPost> findFeedWithSearch(
            @Param("categoryId") UUID categoryId,
            @Param("search") String search,
            Pageable pageable);

    default Page<CommunityPost> findFeed(
            UUID categoryId,
            String search,
            Pageable pageable) {
        if (search != null && !search.trim().isEmpty()) {
            return findFeedWithSearch(categoryId, search.trim().toLowerCase(), pageable);
        }
        return findFeed(categoryId, pageable);
    }

    @Query("SELECT p FROM CommunityPost p JOIN FETCH p.user JOIN FETCH p.category " +
           "WHERE p.deleted = false AND p.replyCount = 0 " +
           "AND (:categoryId IS NULL OR p.category.id = :categoryId)")
    Page<CommunityPost> findUnanswered(
            @Param("categoryId") UUID categoryId,
            Pageable pageable);

    // ── Single post ────────────────────────────────────────────────

    @Query("SELECT p FROM CommunityPost p " +
           "JOIN FETCH p.user JOIN FETCH p.category " +
           "LEFT JOIN FETCH p.lesson " +
           "WHERE p.slug = :slug AND p.deleted = false")
    Optional<CommunityPost> findBySlugWithDetails(@Param("slug") String slug);

    Optional<CommunityPost> findBySlug(String slug);

    boolean existsBySlug(String slug);

    // ── User posts ─────────────────────────────────────────────────

    @Query("SELECT p FROM CommunityPost p JOIN FETCH p.category " +
           "WHERE p.user.id = :userId AND p.deleted = false " +
           "ORDER BY p.createdAt DESC")
    Page<CommunityPost> findByUserId(@Param("userId") UUID userId, Pageable pageable);

    // ── Counts ─────────────────────────────────────────────────────

    /** Includes deleted posts. */
    long countByUserId(UUID userId);

    // ── Denormalized counter updates ───────────────────────────────

    @Modifying
    @Query("UPDATE CommunityPost p SET p.likeCount = p.likeCount + :delta WHERE p.id = :id")
    void incrementLikeCount(@Param("id") UUID id, @Param("delta") int delta);

    @Modifying
    @Query("UPDATE CommunityPost p SET p.replyCount = p.replyCount + :delta WHERE p.id = :id")
    void incrementReplyCount(@Param("id") UUID id, @Param("delta") int delta);

    @Modifying
    @Query("UPDATE CommunityPost p SET p.viewCount = p.viewCount + 1 WHERE p.id = :id")
    void incrementViewCount(@Param("id") UUID id);
}
