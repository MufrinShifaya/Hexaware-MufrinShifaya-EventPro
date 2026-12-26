
-- Set 1 - Task 1
-- Bank Funds Transfer

-- Create database
CREATE DATABASE BankFundsTransferDB;
GO

-- Use database
USE BankFundsTransferDB;
GO

-- Create Accounts table
CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    AccountHolder VARCHAR(100),
    Balance DECIMAL(12,2),
    AccountStatus VARCHAR(20)
);
GO

-- Insert account details
INSERT INTO Accounts (AccountID, AccountHolder, Balance, AccountStatus)
VALUES
(101, 'Arun', 5000.00, 'ACTIVE'),
(102, 'Priya', 2000.00, 'ACTIVE'),
(103, 'Rahul', 3000.00, 'INACTIVE');
GO

-- Display initial account details
SELECT * FROM Accounts;
GO

-- Declare transfer details
DECLARE @FromAccountID INT = 101;
DECLARE @ToAccountID INT = 102;
DECLARE @Amount DECIMAL(12,2) = 1000.00;

DECLARE @FromBalance DECIMAL(12,2);
DECLARE @ToBalance DECIMAL(12,2);

DECLARE @FromStatus VARCHAR(20);
DECLARE @ToStatus VARCHAR(20);

BEGIN TRY

    -- Start transaction
    BEGIN TRANSACTION;

    -- Validate transfer amount
    IF @Amount <= 0
        THROW 50001, 'Transfer amount must be greater than zero.', 1;

    -- Get sender account details
    SELECT
        @FromBalance = Balance,
        @FromStatus = AccountStatus
    FROM Accounts
    WHERE AccountID = @FromAccountID;

    -- Get receiver account details
    SELECT
        @ToBalance = Balance,
        @ToStatus = AccountStatus
    FROM Accounts
    WHERE AccountID = @ToAccountID;

    -- Check account existence
    IF @FromBalance IS NULL OR @ToBalance IS NULL
        THROW 50002, 'Account does not exist.', 1;

    -- Check account status
    IF @FromStatus <> 'ACTIVE' OR @ToStatus <> 'ACTIVE'
        THROW 50003, 'Account is not active.', 1;

    -- Check sufficient balance
    IF @FromBalance < @Amount
        THROW 50004, 'Insufficient balance.', 1;

    PRINT 'All validations passed successfully.';

    -- Debit amount from sender account
    UPDATE Accounts
    SET Balance = Balance - @Amount
    WHERE AccountID = @FromAccountID;

    -- Credit amount to receiver account
    UPDATE Accounts
    SET Balance = Balance + @Amount
    WHERE AccountID = @ToAccountID;

    -- Commit transaction
    COMMIT TRANSACTION;

    PRINT 'Fund transfer completed successfully.';

END TRY



BEGIN CATCH

    -- Rollback if any error occurs
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT 'Fund transfer failed.';
    PRINT ERROR_MESSAGE();

    THROW;

END CATCH;
GO

-- Display final account balances
SELECT * FROM Accounts;
GO
USE BankFundsTransferDB;
GO

SELECT * FROM Accounts;
GO
