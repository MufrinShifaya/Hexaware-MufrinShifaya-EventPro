USE BankAccountGuardDB;
GO

CREATE TABLE accounts (
    AccountID INT PRIMARY KEY,
    AccountHolder VARCHAR(100),
    AccountType VARCHAR(20),
    Balance DECIMAL(12,2)
);
GO

CREATE TABLE account_transaction (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    Amount DECIMAL(12,2),
    TransactionType VARCHAR(20),
    TransactionDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (AccountID) REFERENCES accounts(AccountID)
);
GO

CREATE TABLE transaction_audit (
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    TransactionID INT,
    AccountID INT,
    OldAmount DECIMAL(12,2),
    NewAmount DECIMAL(12,2),
    ActionType VARCHAR(20),
    ChangedBy VARCHAR(100),
    ChangedAt DATETIME
);
GO
USE BankAccountGuardDB;
GO

CREATE TRIGGER trg_TransactionAudit
ON account_transaction
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO transaction_audit
    (
        TransactionID,
        AccountID,
        OldAmount,
        NewAmount,
        ActionType,
        ChangedBy,
        ChangedAt
    )
    SELECT
        COALESCE(i.TransactionID, d.TransactionID),
        COALESCE(i.AccountID, d.AccountID),
        d.Amount,
        i.Amount,
        CASE
            WHEN d.TransactionID IS NULL THEN 'INSERT'
            WHEN i.TransactionID IS NULL THEN 'DELETE'
            ELSE 'UPDATE'
        END,
        SYSTEM_USER,
        GETDATE()
    FROM inserted i
    FULL OUTER JOIN deleted d
        ON i.TransactionID = d.TransactionID;
END;
GO
USE BankAccountGuardDB;
GO

INSERT INTO accounts VALUES
(101, 'Arun', 'Savings', 10000),
(102, 'Priya', 'Savings', 15000),
(103, 'Rahul', 'Savings', 20000),
(104, 'Meena', 'Savings', 12000),
(105, 'Kavin', 'Current', 25000);
GO

CREATE VIEW vw_savings_accounts
AS
SELECT AccountID, AccountHolder, Balance
FROM accounts
WHERE AccountType = 'Savings';
GO
USE BankAccountGuardDB;
GO

CREATE TRIGGER trg_PreventNegativeBalance
ON vw_savings_accounts
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted
        WHERE Balance < 0
    )
    BEGIN
        THROW 50001, 'Savings account balance cannot be negative.', 1;
    END;

    UPDATE a
    SET a.Balance = i.Balance
    FROM accounts a
    INNER JOIN inserted i
        ON a.AccountID = i.AccountID;
END;
GO