package com.maven.config;

import com.maven.model.Policy;
import com.maven.model.User;
import com.maven.repository.PolicyRepository;
import com.maven.repository.UserRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Configuration
public class DatabaseInitializer {

    @Bean
    public CommandLineRunner initializeDatabase(UserRepository userRepository, 
                                                 PolicyRepository policyRepository,
                                                 PasswordEncoder passwordEncoder) {
        return args -> {
            // Initialize admin user
            if (userRepository.findByEmail("admin@medical.com").isEmpty()) {
                User admin = new User();
                admin.setName("System Administrator");
                admin.setEmail("admin@medical.com");
                admin.setPassword(passwordEncoder.encode("admin123"));
                admin.setContact("9999999999");
                admin.setAddress("System Admin");
                admin.setRole("ADMIN");
                admin.setActive(true);
                admin.setCreatedAt(LocalDateTime.now());
                admin.setUpdatedAt(LocalDateTime.now());
                userRepository.save(admin);
                System.out.println("Admin user created successfully!");
            }

            // Initialize sample policies
            if (policyRepository.count() == 0) {
                Policy healthPolicy = new Policy();
                healthPolicy.setPolicyName("Comprehensive Health Coverage");
                healthPolicy.setPolicyType("Health");
                healthPolicy.setCoverageAmount(new BigDecimal("500000"));
                healthPolicy.setPremiumAmount(new BigDecimal("5000"));
                healthPolicy.setDuration(12);
                healthPolicy.setDescription("Comprehensive health insurance covering hospitalization, surgeries, and outpatient care");
                healthPolicy.setActive(true);
                healthPolicy.setCreatedAt(LocalDateTime.now());
                healthPolicy.setUpdatedAt(LocalDateTime.now());
                policyRepository.save(healthPolicy);

                Policy lifePolicy = new Policy();
                lifePolicy.setPolicyName("Life Insurance Plus");
                lifePolicy.setPolicyType("Life");
                lifePolicy.setCoverageAmount(new BigDecimal("1000000"));
                lifePolicy.setPremiumAmount(new BigDecimal("3000"));
                lifePolicy.setDuration(12);
                lifePolicy.setDescription("Life insurance policy providing financial security for your family");
                lifePolicy.setActive(true);
                lifePolicy.setCreatedAt(LocalDateTime.now());
                lifePolicy.setUpdatedAt(LocalDateTime.now());
                policyRepository.save(lifePolicy);

                Policy dentalPolicy = new Policy();
                dentalPolicy.setPolicyName("Dental Care Protection");
                dentalPolicy.setPolicyType("Dental");
                dentalPolicy.setCoverageAmount(new BigDecimal("100000"));
                dentalPolicy.setPremiumAmount(new BigDecimal("1500"));
                dentalPolicy.setDuration(12);
                dentalPolicy.setDescription("Dental insurance covering regular checkups, cleanings, and procedures");
                dentalPolicy.setActive(true);
                dentalPolicy.setCreatedAt(LocalDateTime.now());
                dentalPolicy.setUpdatedAt(LocalDateTime.now());
                policyRepository.save(dentalPolicy);

                Policy accidentalPolicy = new Policy();
                accidentalPolicy.setPolicyName("Accidental Coverage");
                accidentalPolicy.setPolicyType("Accident");
                accidentalPolicy.setCoverageAmount(new BigDecimal("300000"));
                accidentalPolicy.setPremiumAmount(new BigDecimal("2000"));
                accidentalPolicy.setDuration(12);
                accidentalPolicy.setDescription("Insurance coverage for accidental injuries and emergency medical care");
                accidentalPolicy.setActive(true);
                accidentalPolicy.setCreatedAt(LocalDateTime.now());
                accidentalPolicy.setUpdatedAt(LocalDateTime.now());
                policyRepository.save(accidentalPolicy);

                System.out.println("Sample policies created successfully!");
            }
        };
    }
}
