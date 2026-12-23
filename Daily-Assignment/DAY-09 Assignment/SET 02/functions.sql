USE InsuranceDB;
GO

CREATE FUNCTION fn_PremiumWithNoClaimDiscount
(
    @PolicyID INT
)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @Premium DECIMAL(10,2);
    DECLARE @FinalPremium DECIMAL(10,2);

    SELECT @Premium = Premium
    FROM Policies
    WHERE PolicyID = @PolicyID;

    IF @Premium IS NULL
        RETURN NULL;

    IF NOT EXISTS
    (
        SELECT 1
        FROM Claims
        WHERE PolicyID = @PolicyID
    )
        SET @FinalPremium = @Premium - (@Premium * 0.10);
    ELSE
        SET @FinalPremium = @Premium;

    RETURN @FinalPremium;
END;
GO
SELECT
    PolicyID,
    Premium,
    dbo.fn_PremiumWithNoClaimDiscount(PolicyID) AS DiscountedPremium
FROM Policies;
GO
USE InsuranceDB;
GO

CREATE FUNCTION fn_AgentRenewalQuotes
(
    @AgentID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        P.PolicyID,
        C.CustomerName,
        P.PolicyType,
        P.Premium AS CurrentPremium,
        P.Premium * 0.90 AS RenewalQuote,
        P.DueDate,
        P.PolicyStatus
    FROM Policies P
    INNER JOIN Customers C
        ON P.CustomerID = C.CustomerID
    WHERE P.AgentID = @AgentID
);
GO
SELECT *
FROM dbo.fn_AgentRenewalQuotes(101);
GO
SELECT *
FROM dbo.fn_AgentRenewalQuotes(102);
GO
/*
FUNCTION VS STORED PROCEDURE

1. Functions must return a value or table.
2. Stored procedures can return result sets and output parameters.
3. Functions can be used inside SELECT statements.
4. Stored procedures are executed using EXEC.
5. Functions are mainly used for calculations and retrieving data.
6. Stored procedures are used for performing operations like
   inserting, updating and deleting records.
*/