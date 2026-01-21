package fhswf.cnsd.project.banking.common.entity;

import jakarta.persistence.*;

import java.math.BigDecimal;


@Entity
@Table(name = "account")
public class Account {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(optional = false, fetch = FetchType.LAZY)
    private AppUser owner;

    @Column(nullable = false, unique = true, length = 34)
    private String iban;

    @Column(nullable = false, precision = 19, scale = 2)
    private BigDecimal balance;


    @Version
    private long version;

    protected Account() {}

    public Account(AppUser owner, String iban, BigDecimal balance) {
        this.owner = owner;
        this.iban = iban;
        this.balance = balance;
    }

    public Long getId() { return id; }
    public AppUser getOwner() { return owner; }
    public String getIban() { return iban; }
    public BigDecimal getBalance() { return balance; }

    public void setBalance(BigDecimal balance) { this.balance = balance; }
}

