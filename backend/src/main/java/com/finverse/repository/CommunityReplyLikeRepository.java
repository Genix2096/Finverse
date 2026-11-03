package com.finverse.repository;

import com.finverse.entity.CommunityReplyLike;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.Set;
import java.util.UUID;

@Repository
public interface CommunityReplyLikeRepository extends JpaRepository<CommunityReplyLike, UUID> {

    boolean existsByUserIdAndReplyId(UUID userId, UUID replyId);

    Optional<CommunityReplyLike> findByUserIdAndReplyId(UUID userId, UUID replyId);

    void deleteByUserIdAndReplyId(UUID userId, UUID replyId);

    @Query("SELECT l.reply.id FROM CommunityReplyLike l WHERE l.user.id = :userId AND l.reply.id IN :replyIds")
    Set<UUID> findLikedReplyIds(@Param("userId") UUID userId, @Param("replyIds") Set<UUID> replyIds);
}
