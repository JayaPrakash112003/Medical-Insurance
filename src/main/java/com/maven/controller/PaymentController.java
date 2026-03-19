package com.maven.controller;

import com.maven.dto.PaymentDTO;
import com.maven.model.Payment;
import com.maven.service.PaymentService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/payments")
@CrossOrigin(origins = "*", maxAge = 3600)
public class PaymentController {

    private final PaymentService paymentService;

    public PaymentController(PaymentService paymentService) {
        this.paymentService = paymentService;
    }

    @PostMapping
    public ResponseEntity<PaymentDTO> initiatePayment(@RequestBody Payment payment) {
        Payment initiatedPayment = paymentService.initiatePayment(payment);
        return ResponseEntity.status(HttpStatus.CREATED).body(convertToDTO(initiatedPayment));
    }

    @GetMapping("/{id}")
    public ResponseEntity<PaymentDTO> getPaymentById(@PathVariable Long id) {
        Payment payment = paymentService.getPaymentById(id);
        return ResponseEntity.ok(convertToDTO(payment));
    }

    @GetMapping
    public ResponseEntity<List<PaymentDTO>> getAllPayments() {
        List<Payment> payments = paymentService.getAllPayments();
        List<PaymentDTO> dtos = payments.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @GetMapping("/user/{userId}")
    public ResponseEntity<List<PaymentDTO>> getPaymentsByUserId(@PathVariable Long userId) {
        List<Payment> payments = paymentService.getPaymentsByUserId(userId);
        List<PaymentDTO> dtos = payments.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @GetMapping("/policy/{policyId}")
    public ResponseEntity<List<PaymentDTO>> getPaymentsByPolicyId(@PathVariable Long policyId) {
        List<Payment> payments = paymentService.getPaymentsByPolicyId(policyId);
        List<PaymentDTO> dtos = payments.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @GetMapping("/status/{status}")
    public ResponseEntity<List<PaymentDTO>> getPaymentsByStatus(@PathVariable String status) {
        List<Payment> payments = paymentService.getPaymentsByStatus(status);
        List<PaymentDTO> dtos = payments.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @GetMapping("/completed/all")
    public ResponseEntity<List<PaymentDTO>> getCompletedPayments() {
        List<Payment> payments = paymentService.getCompletedPayments();
        List<PaymentDTO> dtos = payments.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @GetMapping("/pending/all")
    public ResponseEntity<List<PaymentDTO>> getPendingPayments() {
        List<Payment> payments = paymentService.getPendingPayments();
        List<PaymentDTO> dtos = payments.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @PutMapping("/{id}/complete")
    public ResponseEntity<PaymentDTO> completePayment(@PathVariable Long id) {
        Payment completedPayment = paymentService.completePayment(id);
        return ResponseEntity.ok(convertToDTO(completedPayment));
    }

    @PutMapping("/{id}/fail")
    public ResponseEntity<PaymentDTO> failPayment(@PathVariable Long id) {
        Payment failedPayment = paymentService.failPayment(id);
        return ResponseEntity.ok(convertToDTO(failedPayment));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<String> deletePayment(@PathVariable Long id) {
        paymentService.deletePayment(id);
        return ResponseEntity.ok("Payment deleted successfully");
    }

    @GetMapping("/stats/completed")
    public ResponseEntity<Long> getCompletedPaymentsCount() {
        return ResponseEntity.ok(paymentService.getCompletedPaymentsCount());
    }

    @GetMapping("/stats/pending")
    public ResponseEntity<Long> getPendingPaymentsCount() {
        return ResponseEntity.ok(paymentService.getPendingPaymentsCount());
    }

    private PaymentDTO convertToDTO(Payment payment) {
        return new PaymentDTO(
                payment.getPaymentId(),
                payment.getUserId(),
                payment.getPolicyId(),
                payment.getAmount(),
                payment.getPaymentMethod(),
                payment.getStatus(),
                payment.getTransactionId(),
                payment.getPaymentDate(),
                payment.getCompletionDate()
        );
    }
}
