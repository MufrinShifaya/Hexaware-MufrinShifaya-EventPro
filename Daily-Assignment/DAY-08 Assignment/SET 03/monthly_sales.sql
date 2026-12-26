USE RetailInventoryDB;
GO

-- Insert sample monthly sales

INSERT INTO Orders VALUES
(1003, 'Priya', '2026-10-15', 4000.00),
(1004, 'Rahul', '2026-11-15', 6000.00),
(1005, 'Arun', '2026-12-15', 8000.00);

INSERT INTO OrderItems VALUES
(1003, 1003, 102, 2, 2000.00),
(1004, 1004, 102, 3, 2000.00),
(1005, 1005, 102, 4, 2000.00);
GO
USE RetailInventoryDB;
GO

-- Task 4: Month-on-Month Sales Analysis

WITH MonthlySales AS
(
    SELECT
        OI.ProductID,
        P.ProductName,
        YEAR(O.OrderDate) AS SalesYear,
        MONTH(O.OrderDate) AS SalesMonth,
        SUM(OI.Quantity * OI.Price) AS TotalSales
    FROM Orders O
    JOIN OrderItems OI
        ON O.OrderID = OI.OrderID
    JOIN Products P
        ON OI.ProductID = P.ProductID
    GROUP BY
        OI.ProductID,
        P.ProductName,
        YEAR(O.OrderDate),
        MONTH(O.OrderDate)
)
SELECT
    ProductName,
    SalesYear,
    SalesMonth,
    TotalSales,
    LAG(TotalSales) OVER (
        PARTITION BY ProductID
        ORDER BY SalesYear, SalesMonth
    ) AS PreviousMonthSales,
    LEAD(TotalSales) OVER (
        PARTITION BY ProductID
        ORDER BY SalesYear, SalesMonth
    ) AS NextMonthSales,
    TotalSales - LAG(TotalSales) OVER (
        PARTITION BY ProductID
        ORDER BY SalesYear, SalesMonth
    ) AS SalesChange
FROM MonthlySales
ORDER BY ProductID, SalesYear, SalesMonth;
GO