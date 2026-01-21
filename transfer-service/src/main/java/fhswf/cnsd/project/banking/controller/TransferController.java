package fhswf.cnsd.project.banking.controller;

import fhswf.cnsd.project.banking.common.dto.TransactionResponse;
import fhswf.cnsd.project.banking.common.dto.TransferRequest;
import fhswf.cnsd.project.banking.common.entity.Transaction;
import fhswf.cnsd.project.banking.common.security.CurrentUserService;
import fhswf.cnsd.project.banking.service.TransferService;
import jakarta.validation.Valid;
import org.springframework.context.annotation.Profile;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/transfers")
public class TransferController {

    private final TransferService transferService;
    private final CurrentUserService currentUser;

    public TransferController(TransferService transferService, CurrentUserService currentUser) {
        this.transferService = transferService;
        this.currentUser = currentUser;
    }

    @PostMapping
    public TransactionResponse transfer(@Valid @RequestBody TransferRequest req) {
        String u = currentUser.username();
        Transaction tx = transferService.transfer(u, req.fromIban(), req.toIban(), req.amount(), req.reference());
        return new TransactionResponse(
                tx.getId(),
                tx.getFromAccount().getIban(),
                tx.getToAccount().getIban(),
                tx.getAmount(),
                tx.getReferenceText(),
                tx.getCreatedAt()
        );
    }
}
