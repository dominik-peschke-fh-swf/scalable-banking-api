package fhswf.cnsd.project.banking.controller;


import fhswf.cnsd.project.banking.common.dto.AccountResponse;
import fhswf.cnsd.project.banking.common.dto.TransactionResponse;
import fhswf.cnsd.project.banking.common.repo.AccountRepository;
import fhswf.cnsd.project.banking.common.repo.TransactionRepository;
import fhswf.cnsd.project.banking.common.security.CurrentUserService;
import org.springframework.context.annotation.Profile;
import org.springframework.web.bind.annotation.*;

import java.util.List;


@RestController
@RequestMapping("/api/accounts")
public class AccountController {

    private final AccountRepository accounts;
    private final TransactionRepository transactions;
    private final CurrentUserService currentUser;

    public AccountController(AccountRepository accounts, TransactionRepository transactions, CurrentUserService currentUser) {
        this.accounts = accounts;
        this.transactions = transactions;
        this.currentUser = currentUser;
    }

    /**
     * Lists all accounts owned by the logged-in user (overview).
     */
    @GetMapping
    public List<AccountResponse> myAccounts() {
        String u = currentUser.username();
        return accounts.findByOwnerUsername(u).stream()
                       .map(a -> new AccountResponse(a.getId(), a.getIban(), a.getBalance()))
                       .toList();
    }

    /**
     * Shows latest transactions relevant to the logged-in user.
     */
    @GetMapping("/transactions")
    public List<TransactionResponse> latestTransactions() {
        String u = currentUser.username();
        return transactions
                       .findTop20ByFromAccountOwnerUsernameOrToAccountOwnerUsernameOrderByCreatedAtDesc(u, u)
                       .stream()
                       .map(t -> new TransactionResponse(
                               t.getId(),
                               t.getFromAccount().getIban(),
                               t.getToAccount().getIban(),
                               t.getAmount(),
                               t.getReferenceText(),
                               t.getCreatedAt()
                       ))
                       .toList();
    }
}
