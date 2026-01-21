package fhswf.cnsd.project.banking;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

public class PasswordHashGenerator {

    public static void main(String[] args) {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder(4);
        String hash_admin = encoder.encode("admin");
        System.out.println("BCrypt Hash: " + hash_admin);
        String hash_user = encoder.encode("user");
        System.out.println("BCrypt Hash: " + hash_user);
        }
    }

