package com.finverse.repository;

import com.finverse.entity.RoadmapNode;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface RoadmapNodeRepository extends JpaRepository<RoadmapNode, UUID> {

    @Query("""
            SELECT rn FROM RoadmapNode rn
            JOIN FETCH rn.lesson l
            JOIN FETCH l.category
            WHERE rn.learningPath.id = :pathId
            ORDER BY rn.displayOrder ASC
            """)
    List<RoadmapNode> findByLearningPathIdOrderByDisplayOrderAsc(@Param("pathId") UUID learningPathId);
}
