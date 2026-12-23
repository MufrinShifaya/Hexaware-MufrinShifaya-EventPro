USE RetailOrderDB;
GO

CREATE TABLE FollowUps
(
    FollowUpID INT PRIMARY KEY,
    OrderID INT,
    FollowUpDate DATE,
    Message VARCHAR(200),

    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
GO
SELECT * FROM FollowUps;
GO
CREATE OR ALTER PROCEDURE dbo.usp_CursorFollowUps
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @OrderID INT;
    DECLARE @FollowUpID INT;

    DECLARE OrderCursor CURSOR FOR
    SELECT OrderID
    FROM Orders
    WHERE OrderStatus = 'Pending'
      AND DATEDIFF(DAY, OrderDate, GETDATE()) > 3;

    OPEN OrderCursor;

    FETCH NEXT FROM OrderCursor INTO @OrderID;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SELECT @FollowUpID =
            ISNULL(MAX(FollowUpID), 0) + 1
        FROM FollowUps;

        INSERT INTO FollowUps
        VALUES
        (
            @FollowUpID,
            @OrderID,
            CAST(GETDATE() AS DATE),
            'Order pending for more than 3 days'
        );

        FETCH NEXT FROM OrderCursor INTO @OrderID;
    END;

    CLOSE OrderCursor;
    DEALLOCATE OrderCursor;
END;
GO
EXEC dbo.usp_CursorFollowUps;
GO

SELECT * FROM FollowUps;
GO
CREATE OR ALTER PROCEDURE dbo.usp_SetBasedFollowUps
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO FollowUps
    (
        FollowUpID,
        OrderID,
        FollowUpDate,
        Message
    )
    SELECT
        ISNULL(
            (SELECT MAX(FollowUpID) FROM FollowUps), 0
        ) + ROW_NUMBER() OVER (ORDER BY o.OrderID),
        o.OrderID,
        CAST(GETDATE() AS DATE),
        'Order pending for more than 3 days'
    FROM Orders o
    WHERE o.OrderStatus = 'Pending'
      AND DATEDIFF(DAY, o.OrderDate, GETDATE()) > 3
      AND NOT EXISTS
      (
          SELECT 1
          FROM FollowUps f
          WHERE f.OrderID = o.OrderID
      );
END;
GO
EXEC dbo.usp_SetBasedFollowUps;
GO

SELECT * FROM FollowUps;
GO
/*
CURSOR VS SET-BASED APPROACH

1. Cursor:
   - Processes records one by one.
   - Takes more execution time for large datasets.
   - Uses OPEN, FETCH, CLOSE and DEALLOCATE.
   - Useful when row-by-row processing is required.

2. Set-Based:
   - Processes multiple records in a single query.
   - Generally faster for large datasets.
   - Uses INSERT, SELECT, UPDATE and DELETE.
   - Requires less code.

Conclusion:
Set-based operations are generally preferred because
they are faster and more efficient than cursors.
*/