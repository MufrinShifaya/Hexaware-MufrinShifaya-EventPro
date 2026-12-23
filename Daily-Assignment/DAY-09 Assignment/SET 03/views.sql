USE TelecomDB;
GO

CREATE OR ALTER VIEW vw_prepaid_subscribers
AS
SELECT
    SubscriberID,
    SubscriberName,
    PhoneNumber,
    Balance,
    PlanID,
    ValidityEndDate
FROM Subscribers
WHERE SubscriberType = 'Prepaid';
GO
CREATE OR ALTER VIEW vw_recharge_summary
AS
SELECT
    S.SubscriberID,
    S.SubscriberName,
    COUNT(R.RechargeID) AS TotalRecharges,
    ISNULL(SUM(R.Amount), 0) AS TotalRechargeAmount,
    MAX(R.RechargeDate) AS LastRechargeDate
FROM Subscribers S
LEFT JOIN RechargeHistory R
    ON S.SubscriberID = R.SubscriberID
GROUP BY
    S.SubscriberID,
    S.SubscriberName;
GO
SELECT * FROM vw_prepaid_subscribers;
GO

SELECT * FROM vw_recharge_summary;
GO
USE TelecomDB;
GO

SELECT DB_NAME() AS CurrentDatabase;
GO
USE TelecomDB;
GO

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
GO
USE TelecomDB;
GO

SELECT * FROM dbo.vw_prepaid_subscribers;

SELECT * FROM dbo.vw_recharge_summary;
GO
SELECT name
FROM sys.views;
GO