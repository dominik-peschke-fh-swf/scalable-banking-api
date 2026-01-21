package fhswf.cnsd.project.banking.common.dto;

import java.math.BigDecimal;


public record AccountResponse(
        Long id,
        String iban,
        BigDecimal balance
) {}
