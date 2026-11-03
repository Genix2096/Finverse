package com.finverse.service;

import com.finverse.dto.CommunityCategoryDto;
import com.finverse.entity.CommunityCategory;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.CommunityCategoryRepository;
import com.finverse.repository.CommunityPostRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class CommunityCategoryService {

    private final CommunityCategoryRepository categoryRepository;
    private final CommunityPostRepository     postRepository;

    public List<CommunityCategoryDto> getActiveCategories() {
        return categoryRepository.findByActiveTrueOrderByDisplayOrderAsc()
                .stream()
                .map(c -> toDto(c, 0L))
                .toList();
    }

    public CommunityCategory getById(UUID id) {
        return categoryRepository.findById(id)
                .orElseThrow(() -> FinVerseException.notFound("Community category"));
    }

    public CommunityCategory getBySlug(String slug) {
        return categoryRepository.findBySlug(slug)
                .orElseThrow(() -> FinVerseException.notFound("Community category"));
    }

    @Transactional
    public CommunityCategoryDto create(String name, String slug, String description,
                                       String icon, String color, int displayOrder) {
        if (categoryRepository.existsBySlug(slug)) {
            throw FinVerseException.conflict("A category with slug '" + slug + "' already exists");
        }
        CommunityCategory saved = categoryRepository.save(
                CommunityCategory.builder()
                        .name(name).slug(slug).description(description)
                        .icon(icon).color(color).displayOrder(displayOrder)
                        .build()
        );
        return toDto(saved, 0L);
    }

    // ── Mapping ───────────────────────────────────────────────────

    public CommunityCategoryDto toDto(CommunityCategory c, long postCount) {
        return CommunityCategoryDto.builder()
                .id(c.getId())
                .name(c.getName())
                .slug(c.getSlug())
                .description(c.getDescription())
                .icon(c.getIcon())
                .color(c.getColor())
                .displayOrder(c.getDisplayOrder())
                .postCount(postCount)
                .build();
    }
}
