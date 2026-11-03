package com.finverse.dto;

import com.finverse.entity.CommunityReport;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class CommunityReportRequest {

    @NotNull(message = "Report reason is required")
    private CommunityReport.Reason reason;

    @Size(max = 1000, message = "Details cannot exceed 1000 characters")
    private String details;
}
