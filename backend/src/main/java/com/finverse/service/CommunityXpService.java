package com.finverse.service;

import com.finverse.entity.CommunityReply;
import com.finverse.entity.User;
import com.finverse.entity.XpAward;
import com.finverse.repository.CommunityPostRepository;
import com.finverse.repository.XpAwardRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.finverse.entity.CommunityPost;

import java.util.UUID;

/**
 * Community-specific XP rules.
 *
 * Wraps the existing {@link XpService} — does NOT create a second XP system.
 *
 * XP rules:
 *  +10  Create discussion
 *  +25  First discussion bonus (one-time)
 *  +5   Reply to discussion
 *  +2   Receive a like (once per person and post or reply)
 *  +20  Reply accepted as answer (once per reply, never for your own)
 *  +5   Mark own discussion solved
 *
 * Deleting a discussion or reply takes the XP for writing and solving it back.
 */
@Service
@RequiredArgsConstructor
@Slf4j
@Transactional
public class CommunityXpService {

    private static final int XP_POST_CREATE       = 10;
    private static final int XP_FIRST_POST_BONUS  = 25;
    private static final int XP_REPLY_CREATE      = 5;
    private static final int XP_LIKE_RECEIVED     = 2;
    private static final int XP_REPLY_ACCEPTED    = 20;
    private static final int XP_POST_SOLVED       = 5;

    private final XpService              xpService;
    private final CommunityPostRepository postRepository;
    private final XpAwardRepository      awardRepository;

    public void awardPostCreated(User user, CommunityPost post) {
        xpService.awardXp(user.getId(), XP_POST_CREATE);
        // Deleted posts count too, so deleting a post can't earn the bonus again
        long userPostCount = postRepository.countByUserId(user.getId());
        if (userPostCount == 1) {
            // This was their first post (already saved)
            xpService.awardXp(user.getId(), XP_FIRST_POST_BONUS);
            log.debug("First post bonus +{} XP for user {}", XP_FIRST_POST_BONUS, user.getId());
        }
        log.debug("Post created +{} XP for user {}", XP_POST_CREATE, user.getId());
    }

    public void awardReplyCreated(User user) {
        xpService.awardXp(user.getId(), XP_REPLY_CREATE);
        log.debug("Reply created +{} XP for user {}", XP_REPLY_CREATE, user.getId());
    }

    /** Takes back what its author got for writing and solving a post, now that they delete it. */
    public void takeBackPost(CommunityPost post) {
        int xp = XP_POST_CREATE + (post.isSolved() ? XP_POST_SOLVED : 0);
        xpService.takeBackXp(post.getUser().getId(), xp);
    }

    /** Takes back what its author got for writing a reply, now that they delete it. */
    public void takeBackReply(CommunityReply reply) {
        xpService.takeBackXp(reply.getUser().getId(), XP_REPLY_CREATE);
    }

    /** Awards XP to the post's author. Liking it again after unliking awards nothing. */
    public void awardPostLiked(CommunityPost post, User likedBy) {
        awardOnce(XpAward.Type.POST_LIKED, post.getId(), likedBy, post.getUser(), XP_LIKE_RECEIVED);
    }

    /** Awards XP to the reply's author. Liking it again after unliking awards nothing. */
    public void awardReplyLiked(CommunityReply reply, User likedBy) {
        awardOnce(XpAward.Type.REPLY_LIKED, reply.getId(), likedBy, reply.getUser(), XP_LIKE_RECEIVED);
    }

    public void awardReplyAccepted(CommunityReply reply, User acceptedBy) {
        awardOnce(XpAward.Type.REPLY_ACCEPTED, reply.getId(), acceptedBy, reply.getUser(), XP_REPLY_ACCEPTED);
    }

    public void awardPostSolved(User postOwner) {
        xpService.awardXp(postOwner.getId(), XP_POST_SOLVED);
        log.debug("Post solved +{} XP for user {}", XP_POST_SOLVED, postOwner.getId());
    }

    /** Awards XP the first time only, and never for a user's action on their own content. */
    private void awardOnce(XpAward.Type type, UUID sourceId, User actor, User recipient, int xp) {
        if (actor.getId().equals(recipient.getId()) || recipient.getId().equals(User.DELETED_USER_ID)) return;

        if (awardRepository.recordIfAbsent(type.name(), sourceId, actor.getId(), recipient.getId(), xp) == 1) {
            xpService.awardXp(recipient.getId(), xp);
            log.debug("{} +{} XP for user {}", type, xp, recipient.getId());
        }
    }
}
