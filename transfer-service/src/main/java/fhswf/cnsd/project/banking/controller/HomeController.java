package fhswf.cnsd.project.banking.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.Map;

@RestController
public class HomeController {

    @GetMapping("/")
    public Map<String, Object> home() {
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Banking API is running");
        response.put("status", "UP");
        response.put("version", "1.0");
        response.put("serverTime", LocalDateTime.now());
        response.put("endpoints", Map.of(
            "accounts", "/api/accounts",
            "transfers", "/api/transfers",
            "auth", "/api/auth/me"
        ));
        return response;
    }
}
