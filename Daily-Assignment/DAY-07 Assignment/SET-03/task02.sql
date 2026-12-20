USE retail_returns_db;

INSERT INTO Customers VALUES
(7, 'Nila', 'Coimbatore');
USE retail_returns_db;

-- 1. Find customers who have made returns using IN
SELECT customer_id, customer_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Returns
);

-- 2. Demonstrate the NULL problem with NOT IN
SELECT customer_id, customer_name
FROM Customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM Returns
    UNION
    SELECT NULL
);

-- 3. Correct NOT IN query by excluding NULL values
SELECT customer_id, customer_name
FROM Customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM Returns
    WHERE customer_id IS NOT NULL
);

-- 4. Find customers without returns using NOT EXISTS
SELECT c.customer_id, c.customer_name
FROM Customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM Returns r
    WHERE r.customer_id = c.customer_id
);