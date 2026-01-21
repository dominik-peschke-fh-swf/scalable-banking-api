package fhswf.cnsd.project.banking.common.dto;

import java.math.BigDecimal;
import java.time.OffsetDateTime;


public record TransactionResponse(
        Long id,
        String fromIban,
        String toIban,
        BigDecimal amount,
        String reference,
        OffsetDateTime timestamp
) {}
