USE BankFundsTransferDB;
GO

SELECT * FROM Accounts;
GO
DECLARE @Amount DECIMAL(12,2) = 500.00;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Transfer money
    UPDATE Accounts
    SET Balance = Balance - @Amount
    WHERE AccountID = 101;

    UPDATE Accounts
    SET Balance = Balance + @Amount
    WHERE AccountID = 102;

    PRINT 'Fund transfer completed.';

    -- Create savepoint after transfer
    SAVE TRANSACTION TransferCompleted;

    -- Attempt to post transaction fee
    UPDATE Accounts
    SET Balance = Balance - 100
    WHERE AccountID = 101;

    -- Deliberately generate an error
    THROW 50020, 'Fee posting failed.', 1;

END TRY
BEGIN CATCH

    IF XACT_STATE() = 1
    BEGIN
        ROLLBACK TRANSACTION TransferCompleted;
        COMMIT TRANSACTION;

        PRINT 'Fee posting rolled back. Transfer retained.';
    END
    ELSE IF XACT_STATE() = -1
    BEGIN
        ROLLBACK TRANSACTION;
        PRINT 'Full transaction rolled back.';
    END

    PRINT ERROR_MESSAGE();

END CATCH;
GO
SELECT * FROM Accounts;
GO