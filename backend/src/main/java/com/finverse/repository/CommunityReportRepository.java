package com.finverse.repository;

import com.finverse.entity.CommunityReport;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.UUID;

@Repository
public interface CommunityReportRepository extends JpaRepository<CommunityReport, UUID> {

    boolean existsByReporterIdAndPostId(UUID reporterId, UUID postId);

    boolean existsByReporterIdAndReplyId(UUID reporterId, UUID replyId);
}
