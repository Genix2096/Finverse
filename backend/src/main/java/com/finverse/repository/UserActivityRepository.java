package com.finverse.repository;

import com.finverse.entity.User;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.Repository;
import org.springframework.data.repository.query.Param;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;

/** The days on which a user finished a lesson or a quiz (user_activity_days). */
public interface UserActivityRepository extends Repository<User, UUID> {

    @Modifying
    @Query(value = """
            INSERT INTO user_activity_days (user_id, activity_date) VALUES (:userId, :day)
            ON CONFLICT DO NOTHING
            """, nativeQuery = true)
    void record(@Param("userId") UUID userId, @Param("day") LocalDate day);

    @Query(value = """
            SELECT activity_date FROM user_activity_days
            WHERE user_id = :userId AND activity_date BETWEEN :from AND :to
            ORDER BY activity_date
            """, nativeQuery = true)
    List<LocalDate> findDays(@Param("userId") UUID userId, @Param("from") LocalDate from, @Param("to") LocalDate to);
}
