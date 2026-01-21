package fhswf.cnsd.project.banking.common.repo;

import fhswf.cnsd.project.banking.common.entity.Transaction;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface TransactionRepository extends JpaRepository<Transaction, Long> {
    List<Transaction> findTop20ByFromAccountOwnerUsernameOrToAccountOwnerUsernameOrderByCreatedAtDesc(String u1, String u2);
}
