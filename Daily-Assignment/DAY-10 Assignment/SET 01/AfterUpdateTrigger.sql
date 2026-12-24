USE RetailPriceAuditDB;
GO
CREATE TABLE product_price (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    CostPrice DECIMAL(10,2),
    SellingPrice DECIMAL(10,2)
);
GO
CREATE TABLE price_audit (
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    OldPrice DECIMAL(10,2),
    NewPrice DECIMAL(10,2),
    ChangedBy VARCHAR(100),
    ChangedAt DATETIME2
);
GO
CREATE TABLE rejected_price_attempt (
    AttemptID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    AttemptedPrice DECIMAL(10,2),
    CostPrice DECIMAL(10,2),
    AttemptedBy VARCHAR(100),
    AttemptedAt DATETIME2
);
GO
INSERT INTO product_price
VALUES
(101, 'Laptop', 40000, 45000),
(102, 'Mobile', 15000, 18000),
(103, 'Keyboard', 500, 800),
(104, 'Mouse', 300, 500),
(105, 'Monitor', 8000, 10000);
GO
SELECT * FROM product_price;
SELECT * FROM price_audit;
SELECT * FROM rejected_price_attempt;
GO
USE RetailPriceAuditDB;
GO

CREATE TRIGGER trg_PriceUpdateAudit
ON product_price
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO price_audit
    (
        ProductID,
        OldPrice,
        NewPrice,
        ChangedBy,
        ChangedAt
    )
    SELECT
        i.ProductID,
        d.SellingPrice,
        i.SellingPrice,
        SYSTEM_USER,
        GETDATE()
    FROM inserted i
    INNER JOIN deleted d
        ON i.ProductID = d.ProductID
    WHERE i.SellingPrice <> d.SellingPrice;
END;
GO
SELECT name
FROM sys.triggers
WHERE parent_id = OBJECT_ID('product_price');
GO
UPDATE product_price
SET SellingPrice = 48000
WHERE ProductID = 101;
GO
SELECT * 
FROM product_price
WHERE ProductID = 101;
GO
SELECT * FROM price_audit;
GO
UPDATE product_price
SET SellingPrice = SellingPrice + 1000
WHERE ProductID IN (102, 103, 104);
GO

SELECT * FROM price_audit;
GO