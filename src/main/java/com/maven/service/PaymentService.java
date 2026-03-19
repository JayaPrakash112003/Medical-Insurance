package com.maven.service;

import com.maven.model.Payment;
import com.maven.repository.PaymentRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

@Service
@Transactional
public class PaymentService {

    private final PaymentRepository paymentRepository;

    public PaymentService(PaymentRepository paymentRepository) {
        this.paymentRepository = paymentRepository;
    }

    public Payment initiatePayment(Payment payment) {
        if (payment.getUserId() == null || payment.getPolicyId() == null) {
            throw new RuntimeException("User ID and Policy ID are required");
        }
        payment.setStatus("PENDING");
        payment.setPaymentDate(LocalDateTime.now());
        payment.setTransactionId(generateTransactionId());
        return paymentRepository.save(payment);
    }

    public Payment getPaymentById(Long paymentId) {
        return paymentRepository.findById(paymentId)
                .orElseThrow(() -> new RuntimeException("Payment not found with id: " + paymentId));
    }

    public List<Payment> getAllPayments() {
        return paymentRepository.findAll();
    }

    public List<Payment> getPaymentsByUserId(Long userId) {
        return paymentRepository.findByUserId(userId);
    }

    public List<Payment> getPaymentsByPolicyId(Long policyId) {
        return paymentRepository.findByPolicyId(policyId);
    }

    public List<Payment> getPaymentsByStatus(String status) {
        return paymentRepository.findByStatus(status);
    }

    public List<Payment> getCompletedPayments() {
        return paymentRepository.findByStatus("COMPLETED");
    }

    public List<Payment> getPendingPayments() {
        return paymentRepository.findByStatus("PENDING");
    }

    public Payment completePayment(Long paymentId) {
        Payment payment = getPaymentById(paymentId);
        if (!payment.getStatus().equals("PENDING")) {
            throw new RuntimeException("Payment is not in PENDING status");
        }
        payment.setStatus("COMPLETED");
        payment.setCompletionDate(LocalDateTime.now());
        return paymentRepository.save(payment);
    }

    public Payment failPayment(Long paymentId) {
        Payment payment = getPaymentById(paymentId);
        payment.setStatus("FAILED");
        return paymentRepository.save(payment);
    }

    public void deletePayment(Long paymentId) {
        paymentRepository.deleteById(paymentId);
    }

    public long getCompletedPaymentsCount() {
        return getCompletedPayments().size();
    }

    public long getPendingPaymentsCount() {
        return getPendingPayments().size();
    }

    private String generateTransactionId() {
        return "TXN-" + System.currentTimeMillis() + "-" + UUID.randomUUID().toString().substring(0, 8);
    }
}
