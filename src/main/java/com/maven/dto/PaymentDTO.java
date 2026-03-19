package com.maven.dto;

import lombok.Data;
import lombok.NoArgsConstructor;
import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
public class PaymentDTO {
    private Long paymentId;
    private Long userId;
    private Long policyId;
    private BigDecimal amount;
    private String paymentMethod;
    private String status;
    private String transactionId;
    private LocalDateTime paymentDate;
    private LocalDateTime completionDate;

    public PaymentDTO(Long paymentId, Long userId, Long policyId, BigDecimal amount,
                      String paymentMethod, String status, String transactionId,
                      LocalDateTime paymentDate, LocalDateTime completionDate) {
        this.paymentId = paymentId;
        this.userId = userId;
        this.policyId = policyId;
        this.amount = amount;
        this.paymentMethod = paymentMethod;
        this.status = status;
        this.transactionId = transactionId;
        this.paymentDate = paymentDate;
        this.completionDate = completionDate;
    }
}
