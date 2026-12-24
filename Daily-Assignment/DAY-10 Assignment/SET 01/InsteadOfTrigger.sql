USE RetailPriceAuditDB;
GO

CREATE TRIGGER trg_RejectPriceBelowCost
ON product_price
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Store rejected price attempts
    INSERT INTO rejected_price_attempt
    (
        ProductID,
        AttemptedPrice,
        CostPrice,
        AttemptedBy,
        AttemptedAt
    )
    SELECT
        i.ProductID,
        i.SellingPrice,
        i.CostPrice,
        SYSTEM_USER,
        GETDATE()
    FROM inserted i
    WHERE i.SellingPrice < i.CostPrice;

    -- Apply only valid price updates
    UPDATE p
    SET p.SellingPrice = i.SellingPrice
    FROM product_price p
    INNER JOIN inserted i
        ON p.ProductID = i.ProductID
    WHERE i.SellingPrice >= i.CostPrice;
END;
GO
SELECT name
FROM sys.triggers
WHERE name = 'trg_RejectPriceBelowCost';
GO
UPDATE product_price
SET SellingPrice = 42000
WHERE ProductID = 101;
GO
SELECT * FROM product_price
WHERE ProductID = 101;
GO
UPDATE product_price
SET SellingPrice = 35000
WHERE ProductID = 101;
GO
SELECT * FROM rejected_price_attempt;
GO
SELECT ProductID, ProductName, CostPrice, SellingPrice
FROM product_price
WHERE ProductID = 101;
GO
SELECT * FROM rejected_price_attempt;
GO

SELECT * FROM product_price
WHERE ProductID = 101;
GO