USE BankFundsTransferDB;
GO

SELECT * FROM Accounts;
GO
DECLARE @Amount DECIMAL(12,2) = 500.00;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Debit amount from Arun's account
    UPDATE Accounts
    SET Balance = Balance - @Amount
    WHERE AccountID = 101;

    PRINT 'Amount debited successfully.';

    -- Deliberately generate an error
    THROW 50010, 'Something went wrong. Transfer failed.', 1;

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT 'Transaction rolled back successfully.';
    PRINT ERROR_MESSAGE();

END CATCH;
GO
SELECT * FROM Accounts;
GO