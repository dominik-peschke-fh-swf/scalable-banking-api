package fhswf.cnsd.project.banking.controller;


import fhswf.cnsd.project.banking.common.dto.AccountResponse;
import fhswf.cnsd.project.banking.common.dto.LoginRequest;
import fhswf.cnsd.project.banking.common.security.CurrentUserService;
import org.springframework.context.annotation.Profile;
import org.springframework.web.bind.annotation.*;


@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final CurrentUserService currentUser;

    public AuthController(CurrentUserService currentUser) {
        this.currentUser = currentUser;
    }

    @GetMapping("/me")
    public String me() {
        return currentUser.username();
    }
}
