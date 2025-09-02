package com.chimeshare.backend.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.actuate.health.Health;
import org.springframework.boot.actuate.health.HealthIndicator;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.sql.DataSource;
import java.sql.Connection;
import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/health")
public class HealthController {

    @Autowired
    private DataSource dataSource;

    @Autowired
    private RedisTemplate<String, Object> redisTemplate;

    @GetMapping
    public ResponseEntity<Map<String, Object>> health() {
        Map<String, Object> healthStatus = new HashMap<>();
        healthStatus.put("status", "UP");
        healthStatus.put("timestamp", LocalDateTime.now());
        healthStatus.put("service", "ChimeShare Backend API");
        healthStatus.put("version", "0.0.1-SNAPSHOT");
        
        // Check database connection
        healthStatus.put("database", checkDatabase());
        
        // Check Redis connection
        healthStatus.put("redis", checkRedis());
        
        return ResponseEntity.ok(healthStatus);
    }

    @GetMapping("/liveness")
    public ResponseEntity<Map<String, String>> liveness() {
        Map<String, String> status = new HashMap<>();
        status.put("status", "UP");
        status.put("check", "liveness");
        return ResponseEntity.ok(status);
    }

    @GetMapping("/readiness")
    public ResponseEntity<Map<String, Object>> readiness() {
        Map<String, Object> readinessStatus = new HashMap<>();
        boolean isReady = true;
        
        Map<String, String> dbStatus = checkDatabase();
        Map<String, String> redisStatus = checkRedis();
        
        if (!"UP".equals(dbStatus.get("status")) || !"UP".equals(redisStatus.get("status"))) {
            isReady = false;
        }
        
        readinessStatus.put("status", isReady ? "UP" : "DOWN");
        readinessStatus.put("database", dbStatus);
        readinessStatus.put("redis", redisStatus);
        
        return ResponseEntity.ok(readinessStatus);
    }

    private Map<String, String> checkDatabase() {
        Map<String, String> dbStatus = new HashMap<>();
        try {
            Connection connection = dataSource.getConnection();
            connection.close();
            dbStatus.put("status", "UP");
            dbStatus.put("database", "PostgreSQL");
        } catch (Exception e) {
            dbStatus.put("status", "DOWN");
            dbStatus.put("error", e.getMessage());
        }
        return dbStatus;
    }

    private Map<String, String> checkRedis() {
        Map<String, String> redisStatus = new HashMap<>();
        try {
            redisTemplate.opsForValue().set("health_check", "test");
            String value = (String) redisTemplate.opsForValue().get("health_check");
            redisTemplate.delete("health_check");
            
            if ("test".equals(value)) {
                redisStatus.put("status", "UP");
                redisStatus.put("cache", "Redis");
            } else {
                redisStatus.put("status", "DOWN");
                redisStatus.put("error", "Failed to read/write test value");
            }
        } catch (Exception e) {
            redisStatus.put("status", "DOWN");
            redisStatus.put("error", e.getMessage());
        }
        return redisStatus;
    }
}