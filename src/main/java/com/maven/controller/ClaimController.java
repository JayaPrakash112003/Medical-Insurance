package com.maven.controller;

import com.maven.dto.ClaimDTO;
import com.maven.model.Claim;
import com.maven.service.ClaimService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/claims")
@CrossOrigin(origins = "*", maxAge = 3600)
public class ClaimController {

    private final ClaimService claimService;

    public ClaimController(ClaimService claimService) {
        this.claimService = claimService;
    }

    @PostMapping
    public ResponseEntity<ClaimDTO> createClaim(@RequestBody Claim claim) {
        Claim createdClaim = claimService.createClaim(claim);
        return ResponseEntity.status(HttpStatus.CREATED).body(convertToDTO(createdClaim));
    }

    @GetMapping("/{id}")
    public ResponseEntity<ClaimDTO> getClaimById(@PathVariable Long id) {
        Claim claim = claimService.getClaimById(id);
        return ResponseEntity.ok(convertToDTO(claim));
    }

    @GetMapping
    public ResponseEntity<List<ClaimDTO>> getAllClaims() {
        List<Claim> claims = claimService.getAllClaims();
        List<ClaimDTO> dtos = claims.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @GetMapping("/user/{userId}")
    public ResponseEntity<List<ClaimDTO>> getClaimsByUserId(@PathVariable Long userId) {
        List<Claim> claims = claimService.getClaimsByUserId(userId);
        List<ClaimDTO> dtos = claims.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @GetMapping("/policy/{policyId}")
    public ResponseEntity<List<ClaimDTO>> getClaimsByPolicyId(@PathVariable Long policyId) {
        List<Claim> claims = claimService.getClaimsByPolicyId(policyId);
        List<ClaimDTO> dtos = claims.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @GetMapping("/status/{status}")
    public ResponseEntity<List<ClaimDTO>> getClaimsByStatus(@PathVariable String status) {
        List<Claim> claims = claimService.getClaimsByStatus(status);
        List<ClaimDTO> dtos = claims.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @GetMapping("/pending/all")
    public ResponseEntity<List<ClaimDTO>> getPendingClaims() {
        List<Claim> claims = claimService.getPendingClaims();
        List<ClaimDTO> dtos = claims.stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }

    @PutMapping("/{id}")
    public ResponseEntity<ClaimDTO> updateClaim(@PathVariable Long id, @RequestBody Claim claimDetails) {
        Claim updatedClaim = claimService.updateClaim(id, claimDetails);
        return ResponseEntity.ok(convertToDTO(updatedClaim));
    }

    @PutMapping("/{id}/approve")
    public ResponseEntity<ClaimDTO> approveClaim(
            @PathVariable Long id,
            @RequestParam(required = false) String approvalNotes) {
        Claim approvedClaim = claimService.approveClaim(id, approvalNotes);
        return ResponseEntity.ok(convertToDTO(approvedClaim));
    }

    @PutMapping("/{id}/reject")
    public ResponseEntity<ClaimDTO> rejectClaim(
            @PathVariable Long id,
            @RequestParam String rejectionReason) {
        Claim rejectedClaim = claimService.rejectClaim(id, rejectionReason);
        return ResponseEntity.ok(convertToDTO(rejectedClaim));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<String> deleteClaim(@PathVariable Long id) {
        claimService.deleteClaim(id);
        return ResponseEntity.ok("Claim deleted successfully");
    }

    @GetMapping("/stats/pending")
    public ResponseEntity<Long> getPendingClaimsCount() {
        return ResponseEntity.ok(claimService.getPendingClaimsCount());
    }

    @GetMapping("/stats/approved")
    public ResponseEntity<Long> getApprovedClaimsCount() {
        return ResponseEntity.ok(claimService.getApprovedClaimsCount());
    }

    @GetMapping("/stats/rejected")
    public ResponseEntity<Long> getRejectedClaimsCount() {
        return ResponseEntity.ok(claimService.getRejectedClaimsCount());
    }

    private ClaimDTO convertToDTO(Claim claim) {
        return new ClaimDTO(
        );
    }
}
