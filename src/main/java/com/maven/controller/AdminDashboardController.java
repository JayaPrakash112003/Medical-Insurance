package com.maven.controller;

import com.maven.service.ClaimService;
import com.maven.service.PaymentService;
import com.maven.service.PolicyService;
import com.maven.service.UserService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/admin/dashboard")
@CrossOrigin(origins = "*", maxAge = 3600)
public class AdminDashboardController {

    private final UserService userService;
    private final PolicyService policyService;
    private final ClaimService claimService;
    private final PaymentService paymentService;

    public AdminDashboardController(UserService userService, PolicyService policyService,
                                    ClaimService claimService, PaymentService paymentService) {
        this.userService = userService;
        this.policyService = policyService;
        this.claimService = claimService;
        this.paymentService = paymentService;
    }

    @GetMapping("/statistics")
    public ResponseEntity<Map<String, Object>> getDashboardStatistics() {
        Map<String, Object> stats = new HashMap<>();

        // User Statistics
        stats.put("totalUsers", userService.getAllUsers().size());
        stats.put("activeUsers", userService.getAllActiveUsers().size());

        // Policy Statistics
        stats.put("totalPolicies", policyService.getAllPolicies().size());
        stats.put("activePolicies", policyService.getAllActivePolicies().size());

        // Claim Statistics
        stats.put("totalClaims", claimService.getAllClaims().size());
        stats.put("pendingClaims", claimService.getPendingClaimsCount());
        stats.put("approvedClaims", claimService.getApprovedClaimsCount());
        stats.put("rejectedClaims", claimService.getRejectedClaimsCount());

        // Payment Statistics
        stats.put("totalPayments", paymentService.getAllPayments().size());
        stats.put("completedPayments", paymentService.getCompletedPaymentsCount());
        stats.put("pendingPayments", paymentService.getPendingPaymentsCount());

        return ResponseEntity.ok(stats);
    }

    @GetMapping("/summary")
    public ResponseEntity<Map<String, String>> getDashboardSummary() {
        Map<String, String> summary = new HashMap<>();
        summary.put("systemStatus", "Running");
        summary.put("version", "1.0.0");
        summary.put("database", "MySQL");
        summary.put("lastUpdated", System.currentTimeMillis() + "");
        return ResponseEntity.ok(summary);
    }
}
