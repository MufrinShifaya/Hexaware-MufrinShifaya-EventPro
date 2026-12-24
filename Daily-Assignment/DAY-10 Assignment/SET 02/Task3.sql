
USE BankAccountGuardDB;
GO

-- Add fifth savings account
INSERT INTO accounts
VALUES (106, 'Divya', 'Savings', 18000);
GO

-- Check balances before update
SELECT AccountID, AccountHolder, Balance
FROM vw_savings_accounts;
GO

-- Batch update: one account has a negative balance
UPDATE vw_savings_accounts
SET Balance = CASE
    WHEN AccountID = 101 THEN 11000
    WHEN AccountID = 102 THEN 16000
    WHEN AccountID = 103 THEN -500
    WHEN AccountID = 104 THEN 13000
    WHEN AccountID = 106 THEN 19000
END
WHERE AccountID IN (101, 102, 103, 104, 106);
GO

-- Check balances after update
SELECT AccountID, AccountHolder, Balance
FROM vw_savings_accounts;
GO
SELECT AccountID, AccountHolder, Balance
FROM vw_savings_accounts
ORDER BY AccountID;
