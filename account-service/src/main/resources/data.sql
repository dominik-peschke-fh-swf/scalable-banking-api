-- Connect to DB


--Create Table
CREATE TABLE IF NOT EXISTS app_user (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(100) NOT NULL
);
CREATE TABLE IF NOT EXISTS account (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    iban VARCHAR(34) UNIQUE NOT NULL,
    balance DECIMAL(15, 2) NOT NULL,
    version INTEGER NOT NULL,
    FOREIGN KEY (owner_id) REFERENCES app_user(id)
);

-- Users
INSERT INTO app_user (id, username, password_hash)
VALUES
    (1, 'admin', '$2a$10$zrgbQ4d1FP6Yd05mMNMTkerPggSQ4OK/wprlm7tTHYhJ51rH26go2')
    ON CONFLICT (id) DO NOTHING;

INSERT INTO app_user (id, username, password_hash)
VALUES
    (2, 'user', '$2a$10$KWonPkSJzNr1WRECn0Ods.D2lhgMrUIZ2InS2JKzn0DHiw9QhjC4i')
    ON CONFLICT (id) DO NOTHING;

-- Accounts
INSERT INTO account (id, owner_id, iban, balance, version)
VALUES
    (1, 1, 'DE00123456780000000001', 1000.00, 0),
    (2, 1, 'DE00123456780000000002', 250.00, 0),
    (3, 2, 'DE00123456780000000003', 500.00, 0)
    ON CONFLICT (id) DO NOTHING;
