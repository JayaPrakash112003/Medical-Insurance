package com.maven.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class PolicyDTO {
    private Long policyId;
    private String policyName;
    private String policyType;
    private BigDecimal coverageAmount;
    private BigDecimal premiumAmount;
    private Integer duration;
    private String description;
    private Boolean active;
    private LocalDateTime createdAt;
}
