package com.maven.service;

import com.maven.model.Claim;
import com.maven.repository.ClaimRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.time.LocalDateTime;
import java.util.List;

@Service
@Transactional
public class ClaimService {

    private final ClaimRepository claimRepository;

    public ClaimService(ClaimRepository claimRepository) {
        this.claimRepository = claimRepository;
    }

    public Claim createClaim(Claim claim) {
        if (claim.getUserId() == null || claim.getPolicyId() == null) {
            throw new RuntimeException("User ID and Policy ID are required");
        }
        claim.setStatus("PENDING");
        claim.setClaimDate(LocalDateTime.now());
        return claimRepository.save(claim);
    }

    public Claim getClaimById(Long claimId) {
        return claimRepository.findById(claimId)
                .orElseThrow(() -> new RuntimeException("Claim not found with id: " + claimId));
    }

    public List<Claim> getAllClaims() {
        return claimRepository.findAll();
    }

    public List<Claim> getClaimsByUserId(Long userId) {
        return claimRepository.findByUserId(userId);
    }

    public List<Claim> getClaimsByPolicyId(Long policyId) {
        return claimRepository.findByPolicyId(policyId);
    }

    public List<Claim> getClaimsByStatus(String status) {
        return claimRepository.findByStatus(status);
    }

    public List<Claim> getPendingClaims() {
        return claimRepository.findByStatus("PENDING");
    }

    public Claim approveClaim(Long claimId, String approvalNotes) {
        Claim claim = getClaimById(claimId);
        if (!claim.getStatus().equals("PENDING")) {
            throw new RuntimeException("Only PENDING claims can be approved");
        }
        claim.setStatus("APPROVED");
        claim.setApprovalDate(LocalDateTime.now());
        return claimRepository.save(claim);
    }

    public Claim rejectClaim(Long claimId, String rejectionReason) {
        Claim claim = getClaimById(claimId);
        if (!claim.getStatus().equals("PENDING")) {
            throw new RuntimeException("Only PENDING claims can be rejected");
        }
        claim.setStatus("REJECTED");
        claim.setRejectionReason(rejectionReason);
        claim.setApprovalDate(LocalDateTime.now());
        return claimRepository.save(claim);
    }

    public Claim updateClaim(Long claimId, Claim claimDetails) {
        Claim claim = getClaimById(claimId);
        if (claim.getStatus().equals("PENDING")) {
            claim.setClaimAmount(claimDetails.getClaimAmount());
            claim.setDescription(claimDetails.getDescription());
            claim.setDocumentData(claimDetails.getDocumentData());
            claim.setDocumentName(claimDetails.getDocumentName());
        } else {
            throw new RuntimeException("Cannot update claim that is not in PENDING status");
        }
        return claimRepository.save(claim);
    }

    public void deleteClaim(Long claimId) {
        claimRepository.deleteById(claimId);
    }

    public long getPendingClaimsCount() {
        return getPendingClaims().size();
    }

    public long getApprovedClaimsCount() {
        return claimRepository.findByStatus("APPROVED").size();
    }

    public long getRejectedClaimsCount() {
        return claimRepository.findByStatus("REJECTED").size();
    }
}
