USE TelecomDB;
GO

CREATE OR ALTER FUNCTION fn_ValidityDaysLeft
(
    @SubscriberID INT
)
RETURNS INT
AS
BEGIN
    DECLARE @DaysLeft INT;

    SELECT @DaysLeft = DATEDIFF(
        DAY,
        CAST(GETDATE() AS DATE),
        ValidityEndDate
    )
    FROM Subscribers
    WHERE SubscriberID = @SubscriberID;

    RETURN ISNULL(@DaysLeft, 0);
END;
GO
SELECT
    SubscriberID,
    SubscriberName,
    dbo.fn_ValidityDaysLeft(SubscriberID) AS ValidityDaysLeft
FROM Subscribers;
GO
CREATE OR ALTER FUNCTION fn_LastFiveRecharges
(
    @SubscriberID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP 5
        RechargeID,
        SubscriberID,
        PlanID,
        Amount,
        RechargeDate
    FROM RechargeHistory
    WHERE SubscriberID = @SubscriberID
    ORDER BY RechargeDate DESC, RechargeID DESC
);
GO
SELECT *
FROM dbo.fn_LastFiveRecharges(101);
GO