package com.maven.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api")
@CrossOrigin(origins = "*", maxAge = 3600)
public class HealthController {

    @GetMapping("/health")
    public ResponseEntity<Map<String, Object>> healthCheck() {
        Map<String, Object> health = new HashMap<>();
        health.put("status", "UP");
        health.put("message", "Medical Insurance Management System is running");
        health.put("timestamp", LocalDateTime.now());
        health.put("version", "1.0.0");
        return ResponseEntity.ok(health);
    }

    @GetMapping("/info")
    public ResponseEntity<Map<String, String>> getApplicationInfo() {
        Map<String, String> info = new HashMap<>();
        info.put("name", "Medical Insurance Management System");
        info.put("version", "1.0.0");
        info.put("description", "A comprehensive web-based medical insurance management system with JWT authentication and role-based access control");
        info.put("author", "Healthcare Systems Team");
        info.put("database", "MySQL");
        info.put("framework", "Spring Boot 4.0.3");
        return ResponseEntity.ok(info);
    }
}
