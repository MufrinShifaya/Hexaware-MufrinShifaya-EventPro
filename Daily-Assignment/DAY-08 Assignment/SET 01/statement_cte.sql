USE BankFundsTransferDB;
GO

CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    Amount DECIMAL(12,2),
    TransactionType VARCHAR(20),
    TransactionDate DATE
);
GO
INSERT INTO Transactions
(TransactionID, TransactionDate, AccountID, Amount, TransactionType)
VALUES
(1, '2026-12-01', 101, 1000, 'DEBIT'),
(2, '2026-12-03', 101, 500, 'CREDIT'),
(3, '2026-12-05', 101, 200, 'DEBIT'),
(4, '2026-12-02', 102, 1000, 'CREDIT'),
(5, '2026-12-06', 102, 300, 'DEBIT'),
(6, '2026-12-10', 102, 800, 'CREDIT');
GO
WITH MonthlyStatement AS
(
    SELECT
        TransactionID,
        TransactionDate,
        AccountID,
        Amount,
        TransactionType,

        CASE
            WHEN TransactionType = 'CREDIT' THEN Amount
            WHEN TransactionType = 'DEBIT' THEN -Amount
        END AS SignedAmount

    FROM Transactions
    WHERE TransactionDate >= '2026-12-01'
      AND TransactionDate < '2027-01-01'
),
TransactionReport AS
(
    SELECT
        TransactionID,
        TransactionDate,
        AccountID,
        Amount,
        TransactionType,

        ROW_NUMBER() OVER (
            PARTITION BY AccountID
            ORDER BY TransactionDate, TransactionID
        ) AS RowNumber,

        SUM(SignedAmount) OVER (
            PARTITION BY AccountID
            ORDER BY TransactionDate, TransactionID
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS CurrentBalance

    FROM MonthlyStatement
)
SELECT
    TransactionID,
    TransactionDate,
    AccountID,
    Amount,
    TransactionType,
    RowNumber,
    LAG(CurrentBalance, 1, 0) OVER (
        PARTITION BY AccountID
        ORDER BY TransactionDate, TransactionID
    ) AS PreviousBalance,
    CurrentBalance
FROM TransactionReport
ORDER BY AccountID, TransactionDate, TransactionID;
GO