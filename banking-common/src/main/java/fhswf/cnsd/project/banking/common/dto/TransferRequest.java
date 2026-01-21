package fhswf.cnsd.project.banking.common.dto;

import jakarta.validation.constraints.*;
import java.math.BigDecimal;


public record TransferRequest(
        @NotBlank String fromIban,
        @NotBlank String toIban,
        @NotNull @Positive BigDecimal amount,
        String reference
) {}
