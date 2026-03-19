package com.maven.service;

import com.maven.model.Policy;
import com.maven.repository.PolicyRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Service
@Transactional
public class PolicyService {

    private final PolicyRepository policyRepository;

    public PolicyService(PolicyRepository policyRepository) {
        this.policyRepository = policyRepository;
    }

    public Policy createPolicy(Policy policy) {
        if (policy.getPolicyName() == null || policy.getPolicyName().isEmpty()) {
            throw new RuntimeException("Policy name cannot be empty");
        }
        policy.setActive(true);
        return policyRepository.save(policy);
    }

    public Policy getPolicyById(Long policyId) {
        return policyRepository.findById(policyId)
                .orElseThrow(() -> new RuntimeException("Policy not found with id: " + policyId));
    }

    public List<Policy> getAllPolicies() {
        return policyRepository.findAll();
    }

    public List<Policy> getAllActivePolicies() {
        return policyRepository.findAllByActive(true);
    }

    public List<Policy> getPoliciesByType(String policyType) {
        return policyRepository.findByPolicyType(policyType);
    }

    public Policy updatePolicy(Long policyId, Policy policyDetails) {
        Policy policy = getPolicyById(policyId);
        policy.setPolicyName(policyDetails.getPolicyName());
        policy.setPolicyType(policyDetails.getPolicyType());
        policy.setCoverageAmount(policyDetails.getCoverageAmount());
        policy.setPremiumAmount(policyDetails.getPremiumAmount());
        policy.setDuration(policyDetails.getDuration());
        policy.setDescription(policyDetails.getDescription());
        return policyRepository.save(policy);
    }

    public void deletePolicy(Long policyId) {
        Policy policy = getPolicyById(policyId);
        policy.setActive(false);
        policyRepository.save(policy);
    }

    public Policy activatePolicy(Long policyId) {
        Policy policy = getPolicyById(policyId);
        policy.setActive(true);
        return policyRepository.save(policy);
    }

    public void deactivatePolicy(Long policyId) {
        Policy policy = getPolicyById(policyId);
        policy.setActive(false);
        policyRepository.save(policy);
    }

    public List<Policy> searchPolicies(String keyword) {
        return policyRepository.findAll()
                .stream()
                .filter(p -> p.getPolicyName().toLowerCase().contains(keyword.toLowerCase()) ||
                           p.getDescription().toLowerCase().contains(keyword.toLowerCase()))
                .toList();
    }
}
