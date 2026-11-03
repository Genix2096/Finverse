package com.finverse.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/** A dictionary category with its term count. */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DictionaryCategoryDto {

    private String name;
    private long   termCount;
    private String icon;
}
