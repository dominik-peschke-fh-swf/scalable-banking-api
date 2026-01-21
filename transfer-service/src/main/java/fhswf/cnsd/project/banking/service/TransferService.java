package fhswf.cnsd.project.banking.service;

import fhswf.cnsd.project.banking.common.entity.Account;
import fhswf.cnsd.project.banking.common.entity.Transaction;
import fhswf.cnsd.project.banking.common.repo.AccountRepository;
import fhswf.cnsd.project.banking.common.repo.TransactionRepository;

import jakarta.transaction.Transactional;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;

@Service
@Transactional
public class TransferService {

    private final AccountRepository accounts;
    private final TransactionRepository transactions;

    public TransferService(AccountRepository accounts, TransactionRepository transactions) {
        this.accounts = accounts;
        this.transactions = transactions;
    }

    @Transactional
    public Transaction transfer(String currentUsername, String fromIban, String toIban, BigDecimal amount, String reference) {
        if (fromIban.equals(toIban)) {
            throw new IllegalArgumentException("fromIban and toIban must differ");
        }
        if (amount == null || amount.signum() <= 0) {
            throw new IllegalArgumentException("amount must be > 0");
        }

        Account from = accounts.findByIban(fromIban)
                               .orElseThrow(() -> new IllegalArgumentException("Sender account not found"));
        Account to = accounts.findByIban(toIban)
                             .orElseThrow(() -> new IllegalArgumentException("Receiver account not found"));

        if (!from.getOwner().getUsername().equals(currentUsername)) {
            throw new SecurityException("Not allowed to transfer from this account");
        }

        BigDecimal newFromBalance = from.getBalance().subtract(amount);
        if (newFromBalance.signum() < 0) {
            throw new IllegalArgumentException("Insufficient funds");
        }

        from.setBalance(newFromBalance);
        to.setBalance(to.getBalance().add(amount));

        Transaction tx = new Transaction(from, to, amount, reference);
        return transactions.save(tx);
    }
}
