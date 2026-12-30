package com.finverse.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

/** Ticks or unticks one item of the daily study plan. */
@Data
public class PlanItemRequest {

    @NotNull(message = "Completed is required")
    private Boolean completed;
}
