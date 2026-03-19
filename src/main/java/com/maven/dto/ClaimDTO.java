package com.maven.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ClaimDTO {
    private Long claimId;
    private Long userId;
    private Long policyId;
    private BigDecimal claimAmount;
    private String description;
    private String status;
    private String documentName;
    private LocalDateTime claimDate;
    private LocalDateTime approvalDate;
}
