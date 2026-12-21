package com.finverse.service;

import com.finverse.dto.CommunityReplyDto;
import com.finverse.dto.CreateReplyRequest;
import com.finverse.dto.UpdateReplyRequest;
import com.finverse.entity.CommunityPost;
import com.finverse.entity.CommunityReply;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.CommunityPostRepository;
import com.finverse.repository.CommunityReplyLikeRepository;
import com.finverse.repository.CommunityReplyRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional(readOnly = true)
public class CommunityReplyService {

    private static final int MAX_DEPTH = 2;

    private final CommunityReplyRepository     replyRepository;
    private final CommunityReplyLikeRepository replyLikeRepository;
    private final CommunityPostService         postService;
    private final CommunityPostRepository      postRepository;
    private final CommunityXpService           xpService;

    // ── List replies ──────────────────────────────────────────────

    public Page<CommunityReplyDto> getReplies(UUID postId, int page, int size, User currentUser) {
        Pageable pageable = PageRequest.of(page, Math.min(size, 50));
        Page<CommunityReply> topLevel = replyRepository.findTopLevelByPostId(postId, pageable);

        // Collect all reply IDs for batch like lookup
        Set<UUID> replyIds = topLevel.stream().map(CommunityReply::getId).collect(Collectors.toSet());
        Set<UUID> likedIds = currentUser != null
                ? replyLikeRepository.findLikedReplyIds(currentUser.getId(), replyIds)
                : Set.of();

        return topLevel.map(r -> toDto(r, currentUser, likedIds, true));
    }

    // ── Create ────────────────────────────────────────────────────

    @Transactional
    public CommunityReplyDto create(UUID postId, CreateReplyRequest req, User author) {
        CommunityPost post = postService.getPostOrThrow(postId);

        if (post.isLocked()) {
            throw new FinVerseException("This discussion is locked and does not accept new replies");
        }

        CommunityReply parent = null;
        if (req.getParentReplyId() != null) {
            parent = replyRepository.findById(req.getParentReplyId())
                    .orElseThrow(() -> FinVerseException.notFound("Parent reply"));

            // Enforce max nesting depth
            if (parent.getParentReply() != null) {
                throw new FinVerseException("Maximum reply nesting depth (" + MAX_DEPTH + ") reached");
            }
            if (!parent.getPost().getId().equals(postId)) {
                throw new FinVerseException("Parent reply does not belong to this post");
            }
        }

        CommunityReply reply = CommunityReply.builder()
                .post(post)
                .user(author)
                .parentReply(parent)
                .content(req.getContent().trim())
                .build();

        CommunityReply saved = replyRepository.save(reply);
        postRepository.incrementReplyCount(postId, 1);
        xpService.awardReplyCreated(author);
        log.info("Reply created on post {} by user {}", postId, author.getId());
        return toDto(saved, author, Set.of(), false);
    }

    // ── Update ────────────────────────────────────────────────────

    @Transactional
    public CommunityReplyDto update(UUID replyId, UpdateReplyRequest req, User currentUser) {
        CommunityReply reply = getReplyOrThrow(replyId);
        assertOwner(reply, currentUser);
        reply.setContent(req.getContent().trim());
        CommunityReply saved = replyRepository.save(reply);
        return toDto(saved, currentUser, Set.of(), false);
    }

    // ── Soft Delete ───────────────────────────────────────────────

    @Transactional
    public void delete(UUID replyId, User currentUser) {
        CommunityReply reply = getReplyOrThrow(replyId);
        assertOwner(reply, currentUser);
        reply.setDeleted(true);
        replyRepository.save(reply);
        postRepository.incrementReplyCount(reply.getPost().getId(), -1);
    }

    // ── Accept Reply ─────────────────────────────────────────────

    @Transactional
    public CommunityReplyDto acceptReply(UUID postId, UUID replyId, User currentUser) {
        CommunityPost post = postService.getPostOrThrow(postId);
        if (!post.getUser().getId().equals(currentUser.getId())) {
            throw FinVerseException.forbidden("Only the post author can accept a reply");
        }
        CommunityReply reply = getReplyOrThrow(replyId);
        if (!reply.getPost().getId().equals(postId)) {
            throw new FinVerseException("Reply does not belong to this post");
        }

        // Already the accepted answer: nothing to change
        if (reply.isAccepted()) {
            return toDto(reply, currentUser, Set.of(), false);
        }

        // Clear previous accepted answers
        replyRepository.clearAccepted(postId);
        reply.setAccepted(true);
        CommunityReply saved = replyRepository.save(reply);

        // Award XP to the reply author
        xpService.awardReplyAccepted(saved, currentUser);
        return toDto(saved, currentUser, Set.of(), false);
    }

    // ── Helpers ──────────────────────────────────────────────────

    public CommunityReply getReplyOrThrow(UUID replyId) {
        CommunityReply reply = replyRepository.findById(replyId)
                .orElseThrow(() -> FinVerseException.notFound("Reply"));
        if (reply.isDeleted()) throw FinVerseException.notFound("Reply");
        return reply;
    }

    private void assertOwner(CommunityReply reply, User user) {
        if (!reply.getUser().getId().equals(user.getId())) {
            throw FinVerseException.forbidden("You can only modify your own replies");
        }
    }

    private CommunityReplyDto toDto(CommunityReply r, User currentUser, Set<UUID> likedIds, boolean loadChildren) {
        List<CommunityReplyDto> children = List.of();
        if (loadChildren && r.getParentReply() == null) {
            children = replyRepository.findChildReplies(r.getId()).stream()
                    .map(child -> toDto(child, currentUser, likedIds, false))
                    .toList();
        }

        boolean liked = likedIds.contains(r.getId());
        boolean owned = currentUser != null && r.getUser().getId().equals(currentUser.getId());

        return CommunityReplyDto.builder()
                .id(r.getId())
                .postId(r.getPost().getId())
                .parentReplyId(r.getParentReply() != null ? r.getParentReply().getId() : null)
                .author(CommunityPostService.toUserDto(r.getUser()))
                .content(r.getContent())
                .accepted(r.isAccepted())
                .likeCount(r.getLikeCount())
                .likedByCurrentUser(liked)
                .ownedByCurrentUser(owned)
                .children(children)
                .createdAt(r.getCreatedAt())
                .updatedAt(r.getUpdatedAt())
                .build();
    }

    // ── User Replies ─────────────────────────────────────────────

    public Page<CommunityReplyDto> getUserReplies(UUID userId, int page, int size, User currentUser) {
        Pageable pageable = PageRequest.of(page, Math.min(size, 50));
        Page<CommunityReply> replies = replyRepository.findByUserId(userId, pageable);
        Set<UUID> likedIds = currentUser != null
                ? replyLikeRepository.findLikedReplyIds(
                        currentUser.getId(),
                        replies.stream().map(CommunityReply::getId).collect(Collectors.toSet()))
                : Set.of();
        return replies.map(r -> toDto(r, currentUser, likedIds, false));
    }
}
