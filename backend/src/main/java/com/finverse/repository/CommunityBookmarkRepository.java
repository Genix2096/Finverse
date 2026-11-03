package com.finverse.repository;

import com.finverse.entity.CommunityBookmark;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.UUID;

@Repository
public interface CommunityBookmarkRepository extends JpaRepository<CommunityBookmark, UUID> {

    boolean existsByUserIdAndPostId(UUID userId, UUID postId);

    Optional<CommunityBookmark> findByUserIdAndPostId(UUID userId, UUID postId);

    void deleteByUserIdAndPostId(UUID userId, UUID postId);

    @Query("SELECT b FROM CommunityBookmark b JOIN FETCH b.post p JOIN FETCH p.category JOIN FETCH p.user " +
           "WHERE b.user.id = :userId AND p.deleted = false ORDER BY b.createdAt DESC")
    List<CommunityBookmark> findByUserIdWithPost(@Param("userId") UUID userId);

    @Query("SELECT b.post.id FROM CommunityBookmark b WHERE b.user.id = :userId AND b.post.id IN :postIds")
    Set<UUID> findBookmarkedPostIds(@Param("userId") UUID userId, @Param("postIds") Set<UUID> postIds);
}
