USE TelecomDB;
GO

CREATE OR ALTER PROCEDURE usp_CursorLowBalanceNotifications
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SubscriberID INT;
    DECLARE @SubscriberName VARCHAR(100);

    DECLARE SubscriberCursor CURSOR FOR
    SELECT SubscriberID, SubscriberName
    FROM Subscribers
    WHERE SubscriberType = 'Prepaid'
      AND Balance < 50;

    OPEN SubscriberCursor;

    FETCH NEXT FROM SubscriberCursor
    INTO @SubscriberID, @SubscriberName;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        INSERT INTO NotificationLog
        (SubscriberID, Message, NotificationDate, IsRead)
        VALUES
        (
            @SubscriberID,
            'Your prepaid balance is below 50. Please recharge.',
            CAST(GETDATE() AS DATE),
            0
        );

        FETCH NEXT FROM SubscriberCursor
        INTO @SubscriberID, @SubscriberName;
    END;

    CLOSE SubscriberCursor;
    DEALLOCATE SubscriberCursor;
END;
GO
SELECT name
FROM sys.procedures
WHERE name = 'usp_CursorLowBalanceNotifications';
GO
EXEC usp_CursorLowBalanceNotifications;
GO

SELECT *
FROM NotificationLog;
GO
CREATE OR ALTER PROCEDURE usp_SetBasedLowBalanceNotifications
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO NotificationLog
    (SubscriberID, Message, NotificationDate, IsRead)
    SELECT
        SubscriberID,
        'Your prepaid balance is below 50. Please recharge.',
        CAST(GETDATE() AS DATE),
        0
    FROM Subscribers
    WHERE SubscriberType = 'Prepaid'
      AND Balance < 50;
END;
GO
SELECT name
FROM sys.procedures
WHERE name = 'usp_SetBasedLowBalanceNotifications';
GO
EXEC usp_SetBasedLowBalanceNotifications;
GO

SELECT *
FROM NotificationLog
ORDER BY NotificationID;
GO
USE TelecomDB;
GO

-- Measure cursor execution time
DECLARE @StartCursor DATETIME2;
DECLARE @EndCursor DATETIME2;

SET @StartCursor = SYSDATETIME();

EXEC usp_CursorLowBalanceNotifications;

SET @EndCursor = SYSDATETIME();

-- Measure set-based execution time
DECLARE @StartSetBased DATETIME2;
DECLARE @EndSetBased DATETIME2;

SET @StartSetBased = SYSDATETIME();

EXEC usp_SetBasedLowBalanceNotifications;

SET @EndSetBased = SYSDATETIME();

-- Display comparison
SELECT
    'Cursor' AS Method,
    DATEDIFF(MICROSECOND, @StartCursor, @EndCursor) AS ExecutionTimeMicroseconds

UNION ALL

SELECT
    'Set-Based',
    DATEDIFF(MICROSECOND, @StartSetBased, @EndSetBased);
GO