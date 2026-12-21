package com.finverse.repository;

import com.finverse.entity.UserSession;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.Instant;
import java.util.UUID;

@Repository
public interface UserSessionRepository extends JpaRepository<UserSession, UUID> {

    boolean existsByIdAndUserIdAndExpiresAtAfter(UUID id, UUID userId, Instant now);

    @Modifying
    @Query("DELETE FROM UserSession s WHERE s.id = :id")
    void end(@Param("id") UUID id);

    @Modifying
    @Query("DELETE FROM UserSession s WHERE s.userId = :userId")
    void endAll(@Param("userId") UUID userId);

    @Modifying
    @Query("DELETE FROM UserSession s WHERE s.userId = :userId AND s.expiresAt <= :now")
    void deleteExpired(@Param("userId") UUID userId, @Param("now") Instant now);
}
