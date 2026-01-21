package fhswf.cnsd.project.banking.common.repo;

import fhswf.cnsd.project.banking.common.entity.AppUser;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface UserRepository extends JpaRepository<AppUser, Long> {
    Optional<AppUser> findByUsername(String username);
}
