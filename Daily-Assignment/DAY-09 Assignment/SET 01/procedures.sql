
USE RetailOrderDB;
GO

-- Task 2: Stored Procedure

CREATE OR ALTER PROCEDURE usp_PlaceOrder
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT,
    @OrderID INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

        BEGIN TRANSACTION;

        SET @OrderID = NULL;

        -- Validate customer
        IF NOT EXISTS (
            SELECT 1
            FROM Customers
            WHERE CustomerID = @CustomerID
        )
        BEGIN
            RAISERROR('Invalid Customer ID', 16, 1);
        END;

        -- Validate quantity
        IF @Quantity <= 0
        BEGIN
            RAISERROR('Quantity must be greater than zero', 16, 1);
        END;

        -- Check product stock
        DECLARE @AvailableStock INT;

        SELECT @AvailableStock = StockQuantity
        FROM Products WITH (UPDLOCK, HOLDLOCK)
        WHERE ProductID = @ProductID;

        IF @AvailableStock IS NULL
        BEGIN
            RAISERROR('Invalid Product ID', 16, 1);
        END;

        IF @AvailableStock < @Quantity
        BEGIN
            RAISERROR('Insufficient stock', 16, 1);
        END;

        -- Generate order ID
        SELECT @OrderID = ISNULL(MAX(OrderID), 1000) + 1
        FROM Orders WITH (TABLOCKX, HOLDLOCK);

        -- Insert order
        INSERT INTO Orders
        VALUES (
            @OrderID,
            @CustomerID,
            GETDATE(),
            'Pending'
        );

        -- Generate order line ID
        DECLARE @OrderLineID INT;

        SELECT @OrderLineID = ISNULL(MAX(OrderLineID), 0) + 1
        FROM OrderLines WITH (TABLOCKX, HOLDLOCK);

        -- Insert order line
        INSERT INTO OrderLines
        VALUES (
            @OrderLineID,
            @OrderID,
            @ProductID,
            @Quantity
        );

        -- Update stock
        UPDATE Products
        SET StockQuantity = StockQuantity - @Quantity
        WHERE ProductID = @ProductID;

        COMMIT TRANSACTION;

        PRINT 'Order placed successfully';

    END TRY

    BEGIN CATCH

        DECLARE @ErrorMessage NVARCHAR(4000);

        SET @ErrorMessage = ERROR_MESSAGE();

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        SET @OrderID = NULL;

        RAISERROR('%s', 16, 1, @ErrorMessage);

    END CATCH
END;
GO


-- Test 1: Successful Order Placement

DECLARE @NewOrderID INT;

EXEC usp_PlaceOrder
    @CustomerID = 1,
    @ProductID = 102,
    @Quantity = 3,
    @OrderID = @NewOrderID OUTPUT;

SELECT @NewOrderID AS GeneratedOrderID;

-- Verify Order
SELECT *
FROM Orders
WHERE OrderID = @NewOrderID;

-- Verify Order Lines
SELECT *
FROM OrderLines
WHERE OrderID = @NewOrderID;

-- Verify Updated Stock
SELECT ProductID, ProductName, StockQuantity
FROM Products
WHERE ProductID = 102;
GO


-- Test 2: Insufficient Stock

DECLARE @NewOrderID INT;

EXEC usp_PlaceOrder
    @CustomerID = 1,
    @ProductID = 102,
    @Quantity = 100,
    @OrderID = @NewOrderID OUTPUT;
GO
