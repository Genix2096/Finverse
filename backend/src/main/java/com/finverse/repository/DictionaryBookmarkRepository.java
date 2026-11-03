package com.finverse.repository;

import com.finverse.entity.DictionaryBookmark;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.UUID;

@Repository
public interface DictionaryBookmarkRepository extends JpaRepository<DictionaryBookmark, UUID> {

    @Query("SELECT b FROM DictionaryBookmark b JOIN FETCH b.term t WHERE b.user.id = :userId ORDER BY b.createdAt DESC")
    List<DictionaryBookmark> findByUserIdWithTerm(@Param("userId") UUID userId);

    Optional<DictionaryBookmark> findByUserIdAndTermId(UUID userId, UUID termId);

    boolean existsByUserIdAndTermId(UUID userId, UUID termId);

    void deleteByUserIdAndTermId(UUID userId, UUID termId);

    @Query("SELECT b.term.id FROM DictionaryBookmark b WHERE b.user.id = :userId")
    Set<UUID> findBookmarkedTermIdsByUserId(@Param("userId") UUID userId);
}
