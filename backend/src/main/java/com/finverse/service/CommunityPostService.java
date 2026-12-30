package com.finverse.service;

import com.finverse.dto.*;
import com.finverse.entity.*;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.*;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.text.Normalizer;
import java.util.*;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Slf4j
@Transactional(readOnly = true)
public class CommunityPostService {

    private final CommunityPostRepository     postRepository;
    private final CommunityReplyRepository    replyRepository;
    private final CommunityCategoryRepository  categoryRepository;
    private final LessonRepository            lessonRepository;
    private final CommunityPostLikeRepository  likeRepository;
    private final CommunityBookmarkRepository  bookmarkRepository;
    private final CommunityCategoryService     categoryService;
    private final CommunityXpService          xpService;
    private final UserRepository              userRepository;

    private static final int    PREVIEW_LENGTH = 200;
    private static final String SORT_POPULAR   = "popular";
    private static final String SORT_UNANSWERED = "unanswered";
    private static final String SORT_MOST_REPLIED = "most-replied";

    // ── Feed ──────────────────────────────────────────────────────

    public Page<CommunityPostSummaryDto> getFeed(
            String categorySlug, String search, String sort,
            int page, int size, User currentUser) {

        UUID categoryId = null;
        if (StringUtils.hasText(categorySlug) && !"all".equalsIgnoreCase(categorySlug)) {
            categoryId = categoryRepository.findBySlug(categorySlug)
                    .map(CommunityCategory::getId).orElse(null);
        }

        String trimSearch = StringUtils.hasText(search) ? search.trim() : null;
        Pageable pageable = buildPageable(sort, page, size);

        Page<CommunityPost> posts;
        if (SORT_UNANSWERED.equals(sort)) {
            posts = postRepository.findUnanswered(categoryId, pageable);
        } else {
            posts = postRepository.findFeed(categoryId, trimSearch, pageable);
        }

        return enrichPage(posts, currentUser);
    }

    // ── Detail ────────────────────────────────────────────────────

    @Transactional
    public CommunityPostDetailDto getDetail(String slug, User currentUser) {
        CommunityPost post = postRepository.findBySlugWithDetails(slug)
                .orElseThrow(() -> FinVerseException.notFound("Post"));

        // Authors' own visits don't count. A failure here must not hide the post
        boolean isAuthor = currentUser != null && currentUser.getId().equals(post.getUser().getId());
        if (!isAuthor) {
            try { postRepository.incrementViewCount(post.getId()); } catch (Exception ignored) {}
        }

        return toDetailDto(post, currentUser);
    }

    // ── Create ────────────────────────────────────────────────────

    @Transactional
    public CommunityPostDetailDto create(CreatePostRequest req, User author) {
        CommunityCategory category = categoryService.getById(req.getCategoryId());

        Lesson lesson = null;
        if (req.getLessonId() != null) {
            lesson = lessonRepository.findById(req.getLessonId())
                    .orElseThrow(() -> FinVerseException.notFound("Lesson"));
        }

        String slug = generateSlug(req.getTitle(), author.getId());

        CommunityPost post = CommunityPost.builder()
                .user(author)
                .category(category)
                .lesson(lesson)
                .title(req.getTitle().trim())
                .content(req.getContent().trim())
                .slug(slug)
                .build();

        CommunityPost saved = postRepository.save(post);
        xpService.awardPostCreated(author, saved);
        log.info("Community post created: {} by user {}", saved.getSlug(), author.getId());
        return toDetailDto(saved, author);
    }

    // ── Update ────────────────────────────────────────────────────

    @Transactional
    public CommunityPostDetailDto update(UUID postId, UpdatePostRequest req, User currentUser) {
        CommunityPost post = getPostOrThrow(postId);
        assertOwner(post, currentUser);

        post.setTitle(req.getTitle().trim());
        post.setContent(req.getContent().trim());
        CommunityPost saved = postRepository.save(post);
        return toDetailDto(saved, currentUser);
    }

    // ── Soft Delete ───────────────────────────────────────────────

    @Transactional
    public void delete(UUID postId, User currentUser) {
        CommunityPost post = getPostOrThrow(postId);
        assertOwner(post, currentUser);
        post.setDeleted(true);
        postRepository.save(post);
        xpService.takeBackPost(post);
    }

    // ── Mark Solved ───────────────────────────────────────────────

    @Transactional
    public CommunityPostDetailDto markSolved(UUID postId, User currentUser) {
        CommunityPost post = getPostOrThrow(postId);
        assertOwner(post, currentUser);
        if (!post.isSolved()) {
            post.setSolved(true);
            postRepository.save(post);
            xpService.awardPostSolved(currentUser);
        }
        return toDetailDto(post, currentUser);
    }

    // ── Stats ─────────────────────────────────────────────────────

    public CommunityStatsDto getStats() {
        return CommunityStatsDto.builder()
                .totalPosts(postRepository.countByDeletedFalse())
                .totalReplies(replyRepository.countVisible())
                .solvedPosts(postRepository.countByDeletedFalseAndSolvedTrue())
                .totalMembers(userRepository.countByIdNot(User.DELETED_USER_ID))
                .build();
    }

    // ── Helpers ──────────────────────────────────────────────────

    public CommunityPost getPostOrThrow(UUID postId) {
        CommunityPost post = postRepository.findById(postId)
                .orElseThrow(() -> FinVerseException.notFound("Post"));
        if (post.isDeleted()) throw FinVerseException.notFound("Post");
        return post;
    }

    private void assertOwner(CommunityPost post, User user) {
        if (!post.getUser().getId().equals(user.getId())) {
            throw FinVerseException.forbidden("You can only modify your own posts");
        }
    }

    private Page<CommunityPostSummaryDto> enrichPage(Page<CommunityPost> posts, User user) {
        Set<UUID> postIds = posts.stream().map(CommunityPost::getId).collect(Collectors.toSet());
        Set<UUID> likedIds    = user != null ? likeRepository.findLikedPostIds(user.getId(), postIds)     : Set.of();
        Set<UUID> bookmarkedIds = user != null ? bookmarkRepository.findBookmarkedPostIds(user.getId(), postIds) : Set.of();
        return posts.map(p -> toSummaryDto(p, likedIds, bookmarkedIds));
    }

    private Pageable buildPageable(String sort, int page, int size) {
        Sort s = switch (sort == null ? "latest" : sort) {
            case SORT_POPULAR       -> Sort.by(Sort.Direction.DESC, "likeCount");
            case SORT_MOST_REPLIED  -> Sort.by(Sort.Direction.DESC, "replyCount");
            default                 -> Sort.by(Sort.Direction.DESC, "pinned")
                                           .and(Sort.by(Sort.Direction.DESC, "createdAt"));
        };
        return PageRequest.of(page, Math.min(size, 50), s);
    }

    private String generateSlug(String title, UUID userId) {
        String base = Normalizer.normalize(title, Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "")
                .toLowerCase()
                .replaceAll("[^a-z0-9\\s-]", "")
                .trim()
                .replaceAll("\\s+", "-")
                .replaceAll("-+", "-");
        if (base.length() > 200) base = base.substring(0, 200);
        String candidate = base;
        int counter = 0;
        while (postRepository.existsBySlug(candidate)) {
            counter++;
            candidate = base + "-" + counter;
        }
        return candidate;
    }

    // ── DTO Mapping ───────────────────────────────────────────────

    public CommunityPostSummaryDto toSummaryDto(CommunityPost p, Set<UUID> likedIds, Set<UUID> bookmarkedIds) {
        String preview = p.getContent().length() > PREVIEW_LENGTH
                ? p.getContent().substring(0, PREVIEW_LENGTH) + "…"
                : p.getContent();

        return CommunityPostSummaryDto.builder()
                .id(p.getId())
                .title(p.getTitle())
                .slug(p.getSlug())
                .contentPreview(preview)
                .author(toUserDto(p.getUser()))
                .category(categoryService.toDto(p.getCategory(), 0L))
                .relatedLessonTitle(p.getLesson() != null ? p.getLesson().getTitle() : null)
                .relatedLessonSlug(p.getLesson() != null ? p.getLesson().getSlug() : null)
                .solved(p.isSolved())
                .pinned(p.isPinned())
                .locked(p.isLocked())
                .viewCount(p.getViewCount())
                .likeCount(p.getLikeCount())
                .replyCount(p.getReplyCount())
                .likedByCurrentUser(likedIds.contains(p.getId()))
                .bookmarkedByCurrentUser(bookmarkedIds.contains(p.getId()))
                .createdAt(p.getCreatedAt())
                .updatedAt(p.getUpdatedAt())
                .build();
    }

    public CommunityPostDetailDto toDetailDto(CommunityPost p, User currentUser) {
        boolean liked      = currentUser != null && likeRepository.existsByUserIdAndPostId(currentUser.getId(), p.getId());
        boolean bookmarked = currentUser != null && bookmarkRepository.existsByUserIdAndPostId(currentUser.getId(), p.getId());
        boolean owned      = currentUser != null && p.getUser().getId().equals(currentUser.getId());

        return CommunityPostDetailDto.builder()
                .id(p.getId())
                .title(p.getTitle())
                .slug(p.getSlug())
                .content(p.getContent())
                .author(toUserDto(p.getUser()))
                .category(categoryService.toDto(p.getCategory(), 0L))
                .relatedLessonId(p.getLesson() != null ? p.getLesson().getId().toString() : null)
                .relatedLessonTitle(p.getLesson() != null ? p.getLesson().getTitle() : null)
                .relatedLessonSlug(p.getLesson() != null ? p.getLesson().getSlug() : null)
                .relatedLessonCategorySlug(p.getLesson() != null ? p.getLesson().getCategory().getSlug() : null)
                .relatedLessonDescription(p.getLesson() != null ? p.getLesson().getDescription() : null)
                .solved(p.isSolved())
                .pinned(p.isPinned())
                .locked(p.isLocked())
                .viewCount(p.getViewCount())
                .likeCount(p.getLikeCount())
                .replyCount(p.getReplyCount())
                .likedByCurrentUser(liked)
                .bookmarkedByCurrentUser(bookmarked)
                .ownedByCurrentUser(owned)
                .createdAt(p.getCreatedAt())
                .updatedAt(p.getUpdatedAt())
                .build();
    }

    static CommunityUserDto anonymous() {
        return CommunityUserDto.builder()
                .username("Anonymous")
                .avatarBg(AvatarBackground.MIST)
                .level(1)
                .build();
    }

    public static CommunityUserDto toUserDto(User u) {
        // Also during the 15 days in which the user can still come back
        if (User.DELETED_USER_ID.equals(u.getId()) || u.isDeletionRequested()) {
            return anonymous();
        }
        return CommunityUserDto.builder()
                .username(u.getHandle())
                .avatarId(u.getAvatarId())
                .avatarBg(u.getAvatarBackground())
                .selectedFrame(u.getSelectedFrame())
                .level(u.getLevel())
                .build();
    }
}
