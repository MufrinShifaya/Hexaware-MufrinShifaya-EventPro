
USE RetailOrderDB;
GO

-- View 1: Order Summary

CREATE OR ALTER VIEW dbo.vw_order_summary AS
SELECT
    o.OrderID,
    c.CustomerName,
    o.OrderDate,
    o.OrderStatus,
    p.ProductName,
    ol.Quantity,
    p.SellingPrice,
    (ol.Quantity * p.SellingPrice) AS TotalAmount
FROM dbo.Orders o
JOIN dbo.Customers c
    ON o.CustomerID = c.CustomerID
JOIN dbo.OrderLines ol
    ON o.OrderID = ol.OrderID
JOIN dbo.Products p
    ON ol.ProductID = p.ProductID;
GO

-- View 2: Low Stock

CREATE OR ALTER VIEW dbo.vw_low_stock AS
SELECT
    ProductID,
    ProductName,
    StockQuantity,
    ReorderLevel
FROM dbo.Products
WHERE StockQuantity <= ReorderLevel
WITH CHECK OPTION;
GO

-- Testing Views

SELECT * FROM dbo.vw_order_summary;

SELECT * FROM dbo.vw_low_stock;

-- Testing Updatable View

UPDATE dbo.vw_low_stock
SET StockQuantity = 6
WHERE ProductID = 101;

SELECT * FROM dbo.vw_low_stock;
GO
