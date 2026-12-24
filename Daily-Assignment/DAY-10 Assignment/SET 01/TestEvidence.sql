USE RetailPriceAuditDB;
GO

-- Check current product prices
SELECT * FROM product_price;
GO

-- Update multiple products with valid and invalid prices
UPDATE product_price
SET SellingPrice =
    CASE
        WHEN ProductID = 102 THEN 10000
        WHEN ProductID = 103 THEN 2000
        WHEN ProductID = 104 THEN 100
    END
WHERE ProductID IN (102, 103, 104);
GO
SELECT ProductID, ProductName, CostPrice, SellingPrice
FROM product_price
WHERE ProductID IN (102, 103, 104);
GO
SELECT * FROM rejected_price_attempt;
GO
SELECT * FROM price_audit;
GO