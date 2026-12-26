USE RetailInventoryDB;
GO

-- Task 3: Rank products by sales within each category

WITH ProductSales AS
(
    SELECT
        P.ProductID,
        P.ProductName,
        C.CategoryName,
        SUM(OI.Quantity) AS TotalSales
    FROM Products P
    JOIN Categories C
        ON P.CategoryID = C.CategoryID
    LEFT JOIN OrderItems OI
        ON P.ProductID = OI.ProductID
    GROUP BY
        P.ProductID,
        P.ProductName,
        C.CategoryName
),
RankedProducts AS
(
    SELECT
        ProductID,
        ProductName,
        CategoryName,
        TotalSales,
        ROW_NUMBER() OVER (
            PARTITION BY CategoryName
            ORDER BY TotalSales DESC
        ) AS ProductRank
    FROM ProductSales
)
SELECT *
FROM RankedProducts
WHERE ProductRank <= 3
ORDER BY CategoryName, ProductRank;
GO