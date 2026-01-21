package fhswf.cnsd.project.banking;

import org.junit.jupiter.api.Test;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

public class HashTest {

    @Test
    public void generateHashes() {
        BCryptPasswordEncoder encoder = new BCryptPasswordEncoder(4);
        System.out.println(">>> HASH_ADMIN: " + encoder.encode("admin"));
        System.out.println(">>> HASH_USER: " + encoder.encode("user"));
    }
}
