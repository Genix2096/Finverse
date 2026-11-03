package com.finverse.dto;

import lombok.Builder;
import lombok.Data;

import java.util.UUID;

@Data
@Builder
public class CommunityCategoryDto {
    private UUID   id;
    private String name;
    private String slug;
    private String description;
    private String icon;
    private String color;
    private int    displayOrder;
    private long   postCount;
}
