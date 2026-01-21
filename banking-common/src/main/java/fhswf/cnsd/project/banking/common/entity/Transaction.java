package fhswf.cnsd.project.banking.common.entity;

import jakarta.persistence.*;

import java.math.BigDecimal;
import java.time.OffsetDateTime;


@Entity
@Table(name = "transaction")
public class Transaction {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(optional = false, fetch = FetchType.LAZY)
    private Account fromAccount;

    @ManyToOne(optional = false, fetch = FetchType.LAZY)
    private Account toAccount;

    @Column(nullable = false, precision = 19, scale = 2)
    private BigDecimal amount;

    @Column(nullable = false, length = 140)
    private String referenceText;

    @Column(nullable = false)
    private OffsetDateTime createdAt;

    protected Transaction() {}

    public Transaction(Account fromAccount, Account toAccount, BigDecimal amount, String referenceText) {
        this.fromAccount = fromAccount;
        this.toAccount = toAccount;
        this.amount = amount;
        this.referenceText = referenceText;
        this.createdAt = OffsetDateTime.now();
    }

    public Long getId() { return id; }
    public Account getFromAccount() { return fromAccount; }
    public Account getToAccount() { return toAccount; }
    public BigDecimal getAmount() { return amount; }
    public String getReferenceText() { return referenceText; }
    public OffsetDateTime getCreatedAt() { return createdAt; }
}
