CREATE DATABASE RetailInventoryDB;
GO

USE RetailInventoryDB;
GO
USE RetailInventoryDB;
GO

-- Create Categories table
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100)
);
GO

-- Create Products table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    CategoryID INT,
    Stock INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);
GO

-- Create Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    OrderDate DATE,
    TotalAmount DECIMAL(10,2)
);
GO

-- Create OrderItems table
CREATE TABLE OrderItems (
    OrderItemID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    Price DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
GO
USE RetailInventoryDB;
GO

-- Insert categories
INSERT INTO Categories VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Furniture');
GO

-- Insert products
INSERT INTO Products VALUES
(101, 'Laptop', 1, 10, 50000.00),
(102, 'Mobile', 1, 15, 20000.00),
(103, 'Headphones', 1, 5, 2000.00),
(201, 'Shirt', 2, 20, 800.00),
(202, 'Jeans', 2, 12, 1500.00),
(301, 'Office Chair', 3, 8, 5000.00),
(302, 'Table', 3, 6, 8000.00);
GO

-- Check product records
SELECT * FROM Categories;
SELECT * FROM Products;
GO
USE RetailInventoryDB;
GO

CREATE OR ALTER PROCEDURE usp_ReserveStock
    @OrderID INT,
    @CustomerName VARCHAR(100),
    @ProductID INT,
    @Quantity INT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @AvailableStock INT;
        DECLARE @Price DECIMAL(10,2);
        DECLARE @TotalAmount DECIMAL(10,2);

        SELECT
            @AvailableStock = Stock,
            @Price = Price
        FROM Products
        WHERE ProductID = @ProductID;

        IF @AvailableStock IS NULL
            THROW 50001, 'Product not found.', 1;

        IF @Quantity <= 0
            THROW 50002, 'Quantity must be greater than zero.', 1;

        IF @AvailableStock < @Quantity
            THROW 50003, 'Insufficient stock. Order cannot be placed.', 1;

        SET @TotalAmount = @Price * @Quantity;

        UPDATE Products
        SET Stock = Stock - @Quantity
        WHERE ProductID = @ProductID;

        INSERT INTO Orders
        VALUES (@OrderID, @CustomerName, GETDATE(), @TotalAmount);

        INSERT INTO OrderItems
        VALUES (@OrderID, @OrderID, @ProductID, @Quantity, @Price);

        COMMIT TRANSACTION;

        PRINT 'Order placed successfully.';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        PRINT ERROR_MESSAGE();
    END CATCH
END;
GO
USE RetailInventoryDB;
GO

EXEC usp_ReserveStock
    @OrderID = 1001,
    @CustomerName = 'Arun',
    @ProductID = 101,
    @Quantity = 2;
GO

-- Check updated stock
SELECT * FROM Products
WHERE ProductID = 101;

-- Check order details
SELECT * FROM Orders;

SELECT * FROM OrderItems;
GO
USE RetailInventoryDB;
GO

EXEC usp_ReserveStock
    @OrderID = 1002,
    @CustomerName = 'Rahul',
    @ProductID = 101,
    @Quantity = 20;
GO

-- Check laptop stock
SELECT * FROM Products
WHERE ProductID = 101;

-- Check whether failed order was inserted
SELECT * FROM Orders
WHERE OrderID = 1002;

SELECT * FROM OrderItems
WHERE OrderID = 1002;
GO
USE RetailInventoryDB;
GO

SELECT
    P.ProductName,
    P.Stock,
    O.OrderID,
    O.CustomerName,
    O.TotalAmount,
    OI.Quantity
FROM Products P
LEFT JOIN OrderItems OI
    ON P.ProductID = OI.ProductID
LEFT JOIN Orders O
    ON OI.OrderID = O.OrderID
WHERE P.ProductID = 101;
GO
-- Task 2: Correlated Subquery

USE RetailInventoryDB;
GO

SELECT
    P.ProductID,
    P.ProductName,
    C.CategoryName,
    P.Stock
FROM Products P
JOIN Categories C
    ON P.CategoryID = C.CategoryID
WHERE P.Stock < (
    SELECT AVG(P2.Stock)
    FROM Products P2
    WHERE P2.CategoryID = P.CategoryID
);
GO