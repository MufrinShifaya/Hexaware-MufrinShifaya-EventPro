CREATE DATABASE retail_returns_db;
USE retail_returns_db;

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    total_sold INT
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE Stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    region VARCHAR(50)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    store_id INT,
    manager_id INT,
    FOREIGN KEY (store_id) REFERENCES Stores(store_id),
    FOREIGN KEY (manager_id) REFERENCES Employees(employee_id)
);

CREATE TABLE Returns (
    return_id INT PRIMARY KEY,
    product_id INT,
    customer_id INT,
    store_id INT,
    employee_id INT,
    return_date DATE,
    return_quantity INT,
    reason VARCHAR(100),
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES Stores(store_id),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

CREATE TABLE Refunds (
    refund_id INT PRIMARY KEY,
    return_id INT,
    refund_amount DECIMAL(10,2),
    refund_date DATE,
    FOREIGN KEY (return_id) REFERENCES Returns(return_id)
);

INSERT INTO Products VALUES
(1, 'Laptop', 'Electronics', 100),
(2, 'Mobile', 'Electronics', 200),
(3, 'Headphones', 'Accessories', 150),
(4, 'Keyboard', 'Accessories', 100),
(5, 'Shoes', 'Fashion', 80),
(6, 'Watch', 'Fashion', 120);

INSERT INTO Customers VALUES
(1, 'Arun', 'Chennai'),
(2, 'Priya', 'Trichy'),
(3, 'Rahul', 'Madurai'),
(4, 'Meena', 'Salem'),
(5, 'Kavin', 'Chennai'),
(6, 'Divya', 'Trichy');

INSERT INTO Stores VALUES
(1, 'Chennai Central', 'South'),
(2, 'Trichy Mall', 'South'),
(3, 'Madurai Plaza', 'South'),
(4, 'Bangalore City', 'West');

INSERT INTO Employees VALUES
(1, 'Ramesh', 1, NULL),
(2, 'Suresh', 1, 1),
(3, 'Karthik', 2, NULL),
(4, 'Divya', 2, 3),
(5, 'Anitha', 3, NULL),
(6, 'Vijay', 3, 5),
(7, 'Manoj', 4, NULL);

INSERT INTO Returns VALUES
(101, 1, 1, 1, 2, '2026-11-01', 5, 'Damaged'),
(102, 2, 2, 1, 2, '2026-11-05', 10, 'Defective'),
(103, 3, 3, 2, 4, '2026-11-08', 20, 'Not working'),
(104, 4, 1, 2, 4, '2026-11-10', 5, 'Wrong item'),
(105, 5, 4, 3, 6, '2026-11-12', 15, 'Size issue'),
(106, 6, 5, 3, 6, '2026-11-15', 8, 'Damaged'),
(107, 1, 6, 1, 2, '2026-11-18', 7, 'Defective'),
(108, 2, 3, 4, 7, '2026-11-20', 5, 'Wrong item'),
(109, 3, 4, 2, 4, '2026-11-22', 10, 'Damaged'),
(110, 5, 2, 3, 6, '2026-11-25', 6, 'Size issue');

INSERT INTO Refunds VALUES
(1, 101, 25000, '2026-11-03'),
(2, 102, 15000, '2026-11-07'),
(3, 103, 8000, '2026-11-10'),
(4, 105, 12000, '2026-11-14'),
(5, 106, 6000, '2026-11-17'),
(6, 108, 5000, '2026-11-22'),
(7, 109, 4000, '2026-11-24');
SHOW TABLES;

SELECT * FROM Products;
SELECT * FROM Customers;
SELECT * FROM Stores;
SELECT * FROM Employees;
SELECT * FROM Returns;
SELECT * FROM Refunds;
USE retail_returns_db;

-- 1. Display all returns with product names
SELECT r.return_id, p.product_name, r.return_quantity, r.reason
FROM Returns r
INNER JOIN Products p
ON r.product_id = p.product_id;

-- 2. Display customer names and their returned products
SELECT c.customer_name, p.product_name, r.return_quantity
FROM Returns r
INNER JOIN Customers c
ON r.customer_id = c.customer_id
INNER JOIN Products p
ON r.product_id = p.product_id;

-- 3. Find products with a return rate above 10 percent
SELECT p.product_name,
       p.total_sold,
       SUM(r.return_quantity) AS total_returned,
       ROUND(SUM(r.return_quantity) * 100.0 / p.total_sold, 2) AS return_rate
FROM Products p
INNER JOIN Returns r
ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name, p.total_sold
HAVING return_rate > 10;

-- 4. Find customers who have returns but no refunds
SELECT DISTINCT c.customer_name
FROM Customers c
INNER JOIN Returns r
ON c.customer_id = r.customer_id
LEFT JOIN Refunds f
ON r.return_id = f.return_id
WHERE f.refund_id IS NULL;

-- 5. Display stores with their total refund value
SELECT s.store_name, COALESCE(SUM(f.refund_amount), 0) AS total_refund
FROM Stores s
LEFT JOIN Returns r
ON s.store_id = r.store_id
LEFT JOIN Refunds f
ON r.return_id = f.return_id
GROUP BY s.store_id, s.store_name;

-- 6. Find the store with the highest refund value
SELECT s.store_name, SUM(f.refund_amount) AS total_refund
FROM Stores s
INNER JOIN Returns r
ON s.store_id = r.store_id
INNER JOIN Refunds f
ON r.return_id = f.return_id
GROUP BY s.store_id, s.store_name
ORDER BY total_refund DESC
LIMIT 1;

-- 7. Display employees with their managers
SELECT e.employee_name AS employee,
       m.employee_name AS manager
FROM Employees e
LEFT JOIN Employees m
ON e.manager_id = m.employee_id;

-- 8. Find stores that have no returns
SELECT s.store_name
FROM Stores s
LEFT JOIN Returns r
ON s.store_id = r.store_id
WHERE r.return_id IS NULL;

-- 9. Display each refund with customer and product details
SELECT f.refund_id, c.customer_name, p.product_name,
       f.refund_amount, f.refund_date
FROM Refunds f
INNER JOIN Returns r
ON f.return_id = r.return_id
INNER JOIN Customers c
ON r.customer_id = c.customer_id
INNER JOIN Products p
ON r.product_id = p.product_id;

-- 10. Find customers who returned more than one product
SELECT c.customer_name, COUNT(r.return_id) AS total_returns
FROM Customers c
INNER JOIN Returns r
ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(r.return_id) > 1;
