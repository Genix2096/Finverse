package com.finverse.repository;

import com.finverse.entity.CommunityCategory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface CommunityCategoryRepository extends JpaRepository<CommunityCategory, UUID> {

    List<CommunityCategory> findByActiveTrueOrderByDisplayOrderAsc();

    Optional<CommunityCategory> findBySlug(String slug);

    boolean existsBySlug(String slug);
}
