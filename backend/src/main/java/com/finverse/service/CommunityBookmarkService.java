package com.finverse.service;

import com.finverse.dto.CommunityPostSummaryDto;
import com.finverse.entity.CommunityBookmark;
import com.finverse.entity.CommunityPost;
import com.finverse.entity.User;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.CommunityBookmarkRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Set;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Transactional
public class CommunityBookmarkService {

    private final CommunityBookmarkRepository bookmarkRepository;
    private final CommunityPostService        postService;

    public List<CommunityPostSummaryDto> getUserBookmarks(User user) {
        return bookmarkRepository.findByUserIdWithPost(user.getId()).stream()
                .map(b -> postService.toSummaryDto(b.getPost(), Set.of(), Set.of(b.getPost().getId())))
                .toList();
    }

    public boolean addBookmark(UUID postId, User user) {
        if (bookmarkRepository.existsByUserIdAndPostId(user.getId(), postId)) {
            return false; // already bookmarked — idempotent
        }
        CommunityPost post = postService.getPostOrThrow(postId);
        bookmarkRepository.save(CommunityBookmark.builder().user(user).post(post).build());
        return true;
    }

    public boolean removeBookmark(UUID postId, User user) {
        if (!bookmarkRepository.existsByUserIdAndPostId(user.getId(), postId)) {
            return false;
        }
        bookmarkRepository.deleteByUserIdAndPostId(user.getId(), postId);
        return true;
    }
}
