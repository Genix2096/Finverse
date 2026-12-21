package com.finverse.service;

import com.finverse.entity.*;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.*;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional
public class CommunityLikeService {

    private final CommunityPostLikeRepository  postLikeRepository;
    private final CommunityReplyLikeRepository replyLikeRepository;
    private final CommunityPostRepository      postRepository;
    private final CommunityReplyRepository     replyRepository;
    private final CommunityXpService           xpService;

    // ── Post likes ────────────────────────────────────────────────

    public boolean togglePostLike(UUID postId, User currentUser) {
        CommunityPost post = postRepository.findById(postId)
                .filter(p -> !p.isDeleted())
                .orElseThrow(() -> FinVerseException.notFound("Post"));

        // Prevent self-like
        if (post.getUser().getId().equals(currentUser.getId())) {
            throw new FinVerseException("You cannot like your own post");
        }

        boolean alreadyLiked = postLikeRepository.existsByUserIdAndPostId(currentUser.getId(), postId);
        if (alreadyLiked) {
            postLikeRepository.deleteByUserIdAndPostId(currentUser.getId(), postId);
            postRepository.incrementLikeCount(postId, -1);
            return false;
        } else {
            postLikeRepository.save(
                    CommunityPostLike.builder().user(currentUser).post(post).build()
            );
            postRepository.incrementLikeCount(postId, 1);
            xpService.awardPostLiked(post, currentUser);
            return true;
        }
    }

    public void likePost(UUID postId, User currentUser) {
        CommunityPost post = postRepository.findById(postId)
                .filter(p -> !p.isDeleted())
                .orElseThrow(() -> FinVerseException.notFound("Post"));

        if (post.getUser().getId().equals(currentUser.getId())) {
            throw new FinVerseException("You cannot like your own post");
        }
        if (postLikeRepository.existsByUserIdAndPostId(currentUser.getId(), postId)) {
            throw FinVerseException.conflict("You already liked this post");
        }
        postLikeRepository.save(CommunityPostLike.builder().user(currentUser).post(post).build());
        postRepository.incrementLikeCount(postId, 1);
        xpService.awardPostLiked(post, currentUser);
    }

    public void unlikePost(UUID postId, User currentUser) {
        if (!postLikeRepository.existsByUserIdAndPostId(currentUser.getId(), postId)) {
            throw new FinVerseException("You have not liked this post");
        }
        postLikeRepository.deleteByUserIdAndPostId(currentUser.getId(), postId);
        postRepository.incrementLikeCount(postId, -1);
    }

    // ── Reply likes ───────────────────────────────────────────────

    public boolean toggleReplyLike(UUID replyId, User currentUser) {
        CommunityReply reply = replyRepository.findById(replyId)
                .filter(r -> !r.isDeleted())
                .orElseThrow(() -> FinVerseException.notFound("Reply"));

        if (reply.getUser().getId().equals(currentUser.getId())) {
            throw new FinVerseException("You cannot like your own reply");
        }

        boolean alreadyLiked = replyLikeRepository.existsByUserIdAndReplyId(currentUser.getId(), replyId);
        if (alreadyLiked) {
            replyLikeRepository.deleteByUserIdAndReplyId(currentUser.getId(), replyId);
            replyRepository.incrementLikeCount(replyId, -1);
            return false;
        } else {
            replyLikeRepository.save(
                    CommunityReplyLike.builder().user(currentUser).reply(reply).build()
            );
            replyRepository.incrementLikeCount(replyId, 1);
            xpService.awardReplyLiked(reply, currentUser);
            return true;
        }
    }

    public void likeReply(UUID replyId, User currentUser) {
        CommunityReply reply = replyRepository.findById(replyId)
                .filter(r -> !r.isDeleted())
                .orElseThrow(() -> FinVerseException.notFound("Reply"));

        if (reply.getUser().getId().equals(currentUser.getId())) {
            throw new FinVerseException("You cannot like your own reply");
        }
        if (replyLikeRepository.existsByUserIdAndReplyId(currentUser.getId(), replyId)) {
            throw FinVerseException.conflict("You already liked this reply");
        }
        replyLikeRepository.save(CommunityReplyLike.builder().user(currentUser).reply(reply).build());
        replyRepository.incrementLikeCount(replyId, 1);
        xpService.awardReplyLiked(reply, currentUser);
    }

    public void unlikeReply(UUID replyId, User currentUser) {
        if (!replyLikeRepository.existsByUserIdAndReplyId(currentUser.getId(), replyId)) {
            throw new FinVerseException("You have not liked this reply");
        }
        replyLikeRepository.deleteByUserIdAndReplyId(currentUser.getId(), replyId);
        replyRepository.incrementLikeCount(replyId, -1);
    }
}
