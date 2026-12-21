package com.finverse.repository;

import com.finverse.entity.XpAward;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.UUID;

@Repository
public interface XpAwardRepository extends JpaRepository<XpAward, UUID> {

    /**
     * Record an award unless it already exists. A single statement, so two
     * simultaneous requests cannot both succeed.
     *
     * @return 1 if the award is new, 0 if it was already given
     */
    @Modifying
    @Query(value = """
            INSERT INTO xp_awards (award_type, source_id, actor_id, recipient_id, xp)
            VALUES (:type, :sourceId, :actorId, :recipientId, :xp)
            ON CONFLICT (award_type, source_id, actor_id) DO NOTHING
            """, nativeQuery = true)
    int recordIfAbsent(
            @Param("type") String type,
            @Param("sourceId") UUID sourceId,
            @Param("actorId") UUID actorId,
            @Param("recipientId") UUID recipientId,
            @Param("xp") int xp);
}
