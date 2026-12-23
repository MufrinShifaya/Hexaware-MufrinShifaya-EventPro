USE RetailOrderDB;
GO

CREATE OR ALTER FUNCTION dbo.fn_OrderTotalWithTax
(
    @OrderID INT
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @TotalAmount DECIMAL(12,2);

    SELECT @TotalAmount =
        SUM(ol.Quantity * p.SellingPrice)
    FROM OrderLines ol
    JOIN Products p
        ON ol.ProductID = p.ProductID
    WHERE ol.OrderID = @OrderID;

    RETURN ISNULL(@TotalAmount, 0) * 1.10;
END;
GO
SELECT
    OrderID,
    dbo.fn_OrderTotalWithTax(OrderID) AS TotalWithTax
FROM Orders;
GO
CREATE OR ALTER FUNCTION dbo.fn_GetCustomerOrders
(
    @CustomerID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        o.OrderID,
        c.CustomerName,
        o.OrderDate,
        o.OrderStatus
    FROM Orders o
    JOIN Customers c
        ON o.CustomerID = c.CustomerID
    WHERE o.CustomerID = @CustomerID
);
GO
SELECT *
FROM dbo.fn_GetCustomerOrders(1);
GO
/*
FUNCTION VS STORED PROCEDURE

1. Function:
   - Must return a value or table.
   - Can be used inside SELECT statements.
   - Cannot directly modify database records.
   - Example: fn_OrderTotalWithTax

2. Stored Procedure:
   - Can perform INSERT, UPDATE and DELETE.
   - Can accept input and output parameters.
   - Can contain transaction handling.
   - Example: usp_PlaceOrder

Conclusion:
Functions are mainly used for calculations and retrieving data.
Stored procedures are used to perform database operations.
*/
