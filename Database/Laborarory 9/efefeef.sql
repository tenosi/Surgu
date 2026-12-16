
BEGIN;

CREATE TABLE accounts (
    id INT PRIMARY KEY,
    owner_name VARCHAR(255),
    balance DECIMAL(12, 2) NOT NULL CHECK (balance >= 0)
);

INSERT INTO accounts (id, owner_name, balance) VALUES
(1, 'Иван', 1000.00),
(2, 'Мария', 2500.00);
COMMIT;

BEGIN ISOLATION LEVEL READ COMMITTED;

SELECT *
FROM accounts
WHERE id = 1
FOR UPDATE;