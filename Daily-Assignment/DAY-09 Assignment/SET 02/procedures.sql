USE InsuranceDB;
GO

CREATE PROCEDURE usp_RenewPolicy
    @PolicyID INT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @OldPremium DECIMAL(10,2);
        DECLARE @NewPremium DECIMAL(10,2);
        DECLARE @PolicyStatus VARCHAR(30);

        -- Check whether policy exists
        SELECT
            @OldPremium = Premium,
            @PolicyStatus = PolicyStatus
        FROM Policies
        WHERE PolicyID = @PolicyID;

        IF @OldPremium IS NULL
        BEGIN
            RAISERROR('Policy does not exist.', 16, 1);
        END;

        -- Check whether policy is active
        IF @PolicyStatus <> 'Active'
        BEGIN
            RAISERROR('Only active policies can be renewed.', 16, 1);
        END;

        -- Check pending claims
        IF EXISTS
        (
            SELECT 1
            FROM Claims
            WHERE PolicyID = @PolicyID
              AND ClaimStatus = 'Pending'
        )
        BEGIN
            RAISERROR('Policy has a pending claim. Renewal not allowed.', 16, 1);
        END;

        -- Calculate new premium (10% increase)
        SET @NewPremium = @OldPremium + (@OldPremium * 0.10);

        -- Update policy premium and due date
        UPDATE Policies
        SET Premium = @NewPremium,
            DueDate = DATEADD(YEAR, 1, DueDate)
        WHERE PolicyID = @PolicyID;

        -- Insert audit record
        INSERT INTO RenewalAudit
        (AuditID, PolicyID, OldPremium, NewPremium, RenewalDate, AuditMessage)
        VALUES
        (
            (SELECT ISNULL(MAX(AuditID), 0) + 1 FROM RenewalAudit),
            @PolicyID,
            @OldPremium,
            @NewPremium,
            CAST(GETDATE() AS DATE),
            'Policy renewed successfully'
        );

        COMMIT TRANSACTION;

        SELECT
            @PolicyID AS PolicyID,
            @OldPremium AS OldPremium,
            @NewPremium AS NewPremium,
            'Renewal Successful' AS Result;

    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        DECLARE @ErrorMessage VARCHAR(4000);
        SET @ErrorMessage = ERROR_MESSAGE();

        RAISERROR('%s', 16, 1, @ErrorMessage);
    END CATCH;
END;
GO
SELECT name
FROM sys.procedures
WHERE name = 'usp_RenewPolicy';
GO
USE InsuranceDB;
GO

EXEC usp_RenewPolicy @PolicyID = 1001;
GO
EXEC usp_RenewPolicy @PolicyID = 1004;
GO
SELECT * FROM RenewalAudit;

SELECT PolicyID, Premium, DueDate
FROM Policies
WHERE PolicyID IN (1001, 1004);
GO
