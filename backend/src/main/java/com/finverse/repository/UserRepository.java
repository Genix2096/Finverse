package com.finverse.repository;

import com.finverse.entity.AvatarBackground;
import com.finverse.entity.AvatarFrame;
import com.finverse.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.Instant;
import java.time.LocalDate;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface UserRepository extends JpaRepository<User, UUID> {

    Optional<User> findByEmail(String email);

    boolean existsByEmail(String email);

    boolean existsByHandle(String handle);

    boolean existsByHandleAndIdNot(String handle, UUID id);

    long countByIdNot(UUID id);

    // ── Profile changes ────────────────────────────────────────────
    // Each one updates only its own columns, so that it can't undo XP earned at the same moment.

    /**
     * Changes the username unless it was last changed after the cutoff. A single
     * statement, so two simultaneous requests cannot both succeed.
     *
     * @return 1 if changed, 0 if it is too soon
     */
    @Modifying(clearAutomatically = true)
    @Query("""
            UPDATE User u SET u.handle = :handle, u.handleChangedAt = :now
            WHERE u.id = :id AND (u.handleChangedAt IS NULL OR u.handleChangedAt <= :cutoff)
            """)
    int changeHandle(@Param("id") UUID id, @Param("handle") String handle,
                     @Param("now") Instant now, @Param("cutoff") Instant cutoff);

    @Modifying(clearAutomatically = true)
    @Query("""
            UPDATE User u SET u.firstName = :firstName, u.lastName = :lastName, u.dateOfBirth = :dateOfBirth
            WHERE u.id = :id
            """)
    void updateDetails(@Param("id") UUID id, @Param("firstName") String firstName,
                       @Param("lastName") String lastName, @Param("dateOfBirth") LocalDate dateOfBirth);

    @Modifying(clearAutomatically = true)
    @Query("""
            UPDATE User u SET u.avatarId = :avatarId, u.avatarBackground = :background, u.selectedFrame = :frame
            WHERE u.id = :id
            """)
    void updateAvatar(@Param("id") UUID id, @Param("avatarId") int avatarId,
                      @Param("background") AvatarBackground background, @Param("frame") AvatarFrame frame);
}
