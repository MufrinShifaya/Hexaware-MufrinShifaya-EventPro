USE InsuranceDB;
GO

CREATE VIEW vw_policy_due
AS
SELECT
    P.PolicyID,
    C.CustomerID,
    C.CustomerName,
    C.Email,
    P.PolicyType,
    P.Premium,
    P.DueDate,
    P.PolicyStatus
FROM Policies P
INNER JOIN Customers C
    ON P.CustomerID = C.CustomerID
WHERE P.DueDate BETWEEN CAST(GETDATE() AS DATE)
                    AND DATEADD(DAY, 30, CAST(GETDATE() AS DATE));
GO
SELECT * FROM vw_policy_due;
GO
USE InsuranceDB;
GO

SELECT DB_NAME() AS CurrentDatabase;
GO
SELECT * FROM dbo.vw_policy_due;
GO
USE InsuranceDB;
GO

SELECT DB_NAME() AS CurrentDatabase;

SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

SELECT OBJECT_ID('dbo.vw_policy_due') AS ViewID;
GO