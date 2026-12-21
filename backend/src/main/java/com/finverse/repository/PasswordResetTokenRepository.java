package com.finverse.repository;

import com.finverse.entity.PasswordResetToken;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface PasswordResetTokenRepository extends JpaRepository<PasswordResetToken, UUID> {

    Optional<PasswordResetToken> findByTokenHash(String tokenHash);

    /** Stores the user's link, replacing any earlier one. */
    @Transactional
    @Modifying
    @Query(value = """
            INSERT INTO password_reset_tokens (user_id, token_hash, expires_at)
            VALUES (:userId, :tokenHash, :expiresAt)
            ON CONFLICT (user_id) DO UPDATE
            SET token_hash = EXCLUDED.token_hash, expires_at = EXCLUDED.expires_at
            """, nativeQuery = true)
    void replace(
            @Param("userId") UUID userId,
            @Param("tokenHash") String tokenHash,
            @Param("expiresAt") Instant expiresAt);

    /** @return 1 the first time, 0 if a simultaneous request already used the link */
    @Modifying
    @Query("DELETE FROM PasswordResetToken t WHERE t.tokenHash = :tokenHash")
    int use(@Param("tokenHash") String tokenHash);
}
