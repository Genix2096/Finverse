package com.finverse.repository;

import com.finverse.entity.LearningRecommendation;
import com.finverse.entity.LearningRecommendation.RecommendationType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface LearningRecommendationRepository extends JpaRepository<LearningRecommendation, UUID> {

    @Query("SELECT r FROM LearningRecommendation r "
         + "LEFT JOIN FETCH r.lesson l LEFT JOIN FETCH l.category "
         + "LEFT JOIN FETCH r.category "
         + "WHERE r.user.id = :userId AND r.type = :type "
         + "ORDER BY r.createdAt DESC")
    List<LearningRecommendation> findByUserIdAndType(
            @Param("userId") UUID userId,
            @Param("type") RecommendationType type);

    void deleteByUserIdAndType(UUID userId, RecommendationType type);
}
