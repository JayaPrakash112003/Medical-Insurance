package com.maven.repository;

import com.maven.model.Policy;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface PolicyRepository extends JpaRepository<Policy, Long> {
    List<Policy> findAllByActive(Boolean active);
    List<Policy> findByPolicyType(String policyType);
}
