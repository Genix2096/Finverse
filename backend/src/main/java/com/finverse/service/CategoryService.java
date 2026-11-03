package com.finverse.service;

import com.finverse.dto.CategoryDto;
import com.finverse.entity.Category;
import com.finverse.exception.FinVerseException;
import com.finverse.repository.CategoryRepository;
import com.finverse.repository.LessonRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class CategoryService {

    private final CategoryRepository categoryRepository;
    private final LessonRepository   lessonRepository;

    // ─── Queries ──────────────────────────────────────────────────

    public List<CategoryDto> getAllCategories() {
        return categoryRepository.findAllOrdered().stream()
                .map(this::toDto)
                .toList();
    }

    public CategoryDto getCategoryBySlug(String slug) {
        Category category = categoryRepository.findBySlug(slug)
                .orElseThrow(() -> FinVerseException.notFound("Category"));
        return toDto(category);
    }

    // ─── Mapping ──────────────────────────────────────────────────

    public CategoryDto toDto(Category category) {
        long count = lessonRepository.countPublishedByCategoryId(category.getId());
        return CategoryDto.builder()
                .id(category.getId())
                .name(category.getName())
                .slug(category.getSlug())
                .description(category.getDescription())
                .icon(category.getIcon())
                .color(category.getColor())
                .displayOrder(category.getDisplayOrder())
                .lessonCount(count)
                .build();
    }
}
