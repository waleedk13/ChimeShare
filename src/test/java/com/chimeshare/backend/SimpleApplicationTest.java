package com.chimeshare.backend;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ActiveProfiles;

@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.NONE)
@ActiveProfiles("test")
public class SimpleApplicationTest {

    @Test
    public void contextLoads() {
        // This test simply verifies that the Spring context loads successfully
    }
}