package com.finverse.service;

import com.finverse.dto.CommunityReportRequest;
import com.finverse.entity.*;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.CommunityReportRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional
public class CommunityReportService {

    private final CommunityReportRepository reportRepository;
    private final CommunityPostService      postService;
    private final CommunityReplyService     replyService;

    public void reportPost(UUID postId, CommunityReportRequest req, User reporter) {
        CommunityPost post = postService.getPostOrThrow(postId);

        // Cannot report own content
        if (post.getUser().getId().equals(reporter.getId())) {
            throw new FinVerseException("You cannot report your own post");
        }

        // Prevent duplicate reports
        if (reportRepository.existsByReporterIdAndPostId(reporter.getId(), postId)) {
            throw FinVerseException.conflict("You have already reported this post");
        }

        reportRepository.save(CommunityReport.builder()
                .reporter(reporter)
                .post(post)
                .reason(req.getReason())
                .details(req.getDetails())
                .build());

        log.info("Post {} reported by user {} — reason: {}", postId, reporter.getId(), req.getReason());
    }

    public void reportReply(UUID replyId, CommunityReportRequest req, User reporter) {
        CommunityReply reply = replyService.getReplyOrThrow(replyId);

        if (reply.getUser().getId().equals(reporter.getId())) {
            throw new FinVerseException("You cannot report your own reply");
        }

        if (reportRepository.existsByReporterIdAndReplyId(reporter.getId(), replyId)) {
            throw FinVerseException.conflict("You have already reported this reply");
        }

        reportRepository.save(CommunityReport.builder()
                .reporter(reporter)
                .reply(reply)
                .reason(req.getReason())
                .details(req.getDetails())
                .build());

        log.info("Reply {} reported by user {} — reason: {}", replyId, reporter.getId(), req.getReason());
    }
}
