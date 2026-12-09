-- Practive Transaction and create the table Accounts
CREATE TABLE Accounts(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Owner TEXT NOT NULL,
    Balance REAL DEFAULT 0
);

INSERT INTO Accounts(Owner, Balance)
VALUES
    ('Ivan', 1000.00),
    ('Maria', 500.00);

SELECT * FROM Accounts;

-- Start transaction
BEGIN TRANSACTION;

-- Transfer 100 from Ivan to Maria
UPDATE Accounts SET Balance = Balance - 100 WHERE Owner = 'Ivan';
UPDATE Accounts SET Balance = Balance + 100 WHERE Owner = 'Maria';

-- Check intermediate result
SELECT * FROM Accounts;

-- If everything is OK, save changes
COMMIT;

BEGIN TRANSACTION;
UPDATE Accounts SET Balance = Balance - 200 WHERE Owner = 'Ivan';
UPDATE Accounts SET Balance = Balance + 200 WHERE Owner = 'Maria';
SELECT * FROM Accounts;

ROLLBACK;

DROP TABLE Accounts;