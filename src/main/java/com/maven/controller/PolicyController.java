package com.maven.controller;

import com.maven.dto.PolicyDTO;
import com.maven.model.Policy;
import com.maven.service.PolicyService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/policies")
@CrossOrigin(origins = "*", maxAge = 3600)
public class PolicyController {

    private final PolicyService policyService;

    public PolicyController(PolicyService policyService) {
        this.policyService = policyService;
    }

    @PostMapping
    public ResponseEntity<PolicyDTO> createPolicy(@RequestBody Policy policy) {
        Policy createdPolicy = policyService.createPolicy(policy);
        return ResponseEntity.status(HttpStatus.CREATED).body(convertToDTO(createdPolicy));
    }

    @GetMapping("/{id}")
    public ResponseEntity<PolicyDTO> getPolicyById(@PathVariable Long id) {
        Policy policy = policyService.getPolicyById(id);
        return ResponseEntity.ok(convertToDTO(policy));
    }

    @GetMapping
    public ResponseEntity<List<PolicyDTO>> getAllPolicies() {
        List<Policy> policies = policyService.getAllPolicies();
        List<PolicyDTO> dtos = policies.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @GetMapping("/active")
    public ResponseEntity<List<PolicyDTO>> getAllActivePolicies() {
        List<Policy> policies = policyService.getAllActivePolicies();
        List<PolicyDTO> dtos = policies.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @GetMapping("/type/{type}")
    public ResponseEntity<List<PolicyDTO>> getPoliciesByType(@PathVariable String type) {
        List<Policy> policies = policyService.getPoliciesByType(type);
        List<PolicyDTO> dtos = policies.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @GetMapping("/search")
    public ResponseEntity<List<PolicyDTO>> searchPolicies(@RequestParam String keyword) {
        List<Policy> policies = policyService.searchPolicies(keyword);
        List<PolicyDTO> dtos = policies.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @PutMapping("/{id}")
    public ResponseEntity<PolicyDTO> updatePolicy(@PathVariable Long id, @RequestBody Policy policyDetails) {
        Policy updatedPolicy = policyService.updatePolicy(id, policyDetails);
        return ResponseEntity.ok(convertToDTO(updatedPolicy));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<String> deletePolicy(@PathVariable Long id) {
        policyService.deletePolicy(id);
        return ResponseEntity.ok("Policy deactivated successfully");
    }

    @PostMapping("/{id}/activate")
    public ResponseEntity<PolicyDTO> activatePolicy(@PathVariable Long id) {
        Policy policy = policyService.activatePolicy(id);
        return ResponseEntity.ok(convertToDTO(policy));
    }

    @PostMapping("/{id}/deactivate")
    public ResponseEntity<String> deactivatePolicy(@PathVariable Long id) {
        policyService.deactivatePolicy(id);
        return ResponseEntity.ok("Policy deactivated successfully");
    }

    private PolicyDTO convertToDTO(Policy policy) {
        return new PolicyDTO(
        );
    }
}
