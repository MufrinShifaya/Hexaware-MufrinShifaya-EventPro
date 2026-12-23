USE InsuranceDB;
GO

CREATE PROCEDURE usp_CursorLapsedPolicies
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @PolicyID INT;
    DECLARE @OldStatus VARCHAR(30);

    DECLARE PolicyCursor CURSOR FOR
    SELECT PolicyID, PolicyStatus
    FROM Policies
    WHERE DueDate < CAST(GETDATE() AS DATE)
      AND PolicyStatus = 'Active';

    OPEN PolicyCursor;

    FETCH NEXT FROM PolicyCursor
    INTO @PolicyID, @OldStatus;

    WHILE @@FETCH_STATUS = 0
    BEGIN

        UPDATE Policies
        SET PolicyStatus = 'Lapsed'
        WHERE PolicyID = @PolicyID;

        INSERT INTO PolicyStatusLog
        (LogID, PolicyID, OldStatus, NewStatus, UpdatedDate)
        VALUES
        (
            (SELECT ISNULL(MAX(LogID), 0) + 1 FROM PolicyStatusLog),
            @PolicyID,
            @OldStatus,
            'Lapsed',
            CAST(GETDATE() AS DATE)
        );

        FETCH NEXT FROM PolicyCursor
        INTO @PolicyID, @OldStatus;

    END;

    CLOSE PolicyCursor;
    DEALLOCATE PolicyCursor;
END;
GO
EXEC usp_CursorLapsedPolicies;
GO
SELECT PolicyID, PolicyStatus, DueDate
FROM Policies
ORDER BY PolicyID;

SELECT *
FROM PolicyStatusLog;
GO
USE InsuranceDB;
GO

CREATE OR ALTER PROCEDURE usp_SetBasedLapsedPolicies
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @UpdatedPolicies TABLE
    (
        PolicyID INT,
        OldStatus VARCHAR(30),
        NewStatus VARCHAR(30),
        UpdatedDate DATE
    );

    UPDATE Policies
    SET PolicyStatus = 'Lapsed'
    OUTPUT
        inserted.PolicyID,
        deleted.PolicyStatus,
        inserted.PolicyStatus,
        CAST(GETDATE() AS DATE)
    INTO @UpdatedPolicies
    WHERE DueDate < CAST(GETDATE() AS DATE)
      AND PolicyStatus = 'Active';

    INSERT INTO PolicyStatusLog
    (PolicyID, OldStatus, NewStatus, UpdatedDate)
    SELECT
        PolicyID,
        OldStatus,
        NewStatus,
        UpdatedDate
    FROM @UpdatedPolicies;

END;
GO
UPDATE Policies
SET PolicyStatus = 'Active'
WHERE PolicyID IN (1003, 1006);
GO
EXEC usp_SetBasedLapsedPolicies;
GO
SELECT PolicyID, PolicyStatus
FROM Policies;

SELECT *
FROM PolicyStatusLog;
GO