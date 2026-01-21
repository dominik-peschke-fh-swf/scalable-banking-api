package fhswf.cnsd.project.banking.common.repo;

import fhswf.cnsd.project.banking.common.entity.Account;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface AccountRepository extends JpaRepository<Account, Long> {
    List<Account> findByOwnerUsername(String username);
    Optional<Account> findByIban(String iban);
}

