CREATE DATABASE bank_loan_db;
USE bank_loan_db;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    phone VARCHAR(15)
);

CREATE TABLE Branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    branch_id INT,
    FOREIGN KEY (branch_id) REFERENCES Branches(branch_id)
);

CREATE TABLE Loans (
    loan_id INT PRIMARY KEY,
    customer_id INT,
    branch_id INT,
    employee_id INT,
    loan_amount DECIMAL(12,2),
    total_installments INT,
    paid_installments INT,
    loan_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES Branches(branch_id),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

CREATE TABLE Guarantors (
    guarantor_id INT PRIMARY KEY,
    guarantor_name VARCHAR(50),
    customer_id INT,
    loan_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (loan_id) REFERENCES Loans(loan_id)
);

CREATE TABLE Repayments (
    repayment_id INT PRIMARY KEY,
    loan_id INT,
    repayment_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (loan_id) REFERENCES Loans(loan_id)
);
USE bank_loan_db;

-- Add overdue installments for analysis
ALTER TABLE Loans
ADD overdue_installments INT DEFAULT 0;

-- 1. Customers
INSERT INTO Customers VALUES
(1, 'Arun', '9876543210'),
(2, 'Priya', '9876543211'),
(3, 'Rahul', '9876543212'),
(4, 'Meena', '9876543213'),
(5, 'Kavin', '9876543214'),
(6, 'Divya', '9876543215');

-- 2. Branches
INSERT INTO Branches VALUES
(1, 'Chennai Branch', 'Chennai'),
(2, 'Trichy Branch', 'Trichy'),
(3, 'Madurai Branch', 'Madurai'),
(4, 'Salem Branch', 'Salem');

-- 3. Employees
INSERT INTO Employees VALUES
(1, 'Ramesh', 1),
(2, 'Suresh', 1),
(3, 'Karthik', 2),
(4, 'Divya', 2),
(5, 'Anitha', 3);

-- 4. Loans
INSERT INTO Loans
(loan_id, customer_id, branch_id, employee_id,
 loan_amount, total_installments, paid_installments,
 loan_date, overdue_installments)
VALUES
(101, 1, 1, 1, 500000, 24, 10, '2025-01-10', 5),
(102, 2, 1, 2, 300000, 24, 15, '2025-02-15', 2),
(103, 1, 2, 3, 700000, 36, 12, '2025-03-20', 4),
(104, 3, 2, 3, 400000, 24, 20, '2025-04-12', 1),
(105, 4, 3, 5, 900000, 36, 8, '2025-05-18', 6),
(106, 5, 1, 1, 250000, 12, 10, '2025-06-22', 0),
(107, 2, 3, 5, 600000, 24, 9, '2025-07-14', 4),
(108, 6, 2, 4, 350000, 18, 5, '2025-08-19', 3);

-- 5. Guarantors
INSERT INTO Guarantors VALUES
(1, 'Priya', 2, 101),
(2, 'Rahul', 3, 102),
(3, 'Arun', 1, 104),
(4, 'Meena', 4, 106),
(5, 'Kavin', 5, 103);

-- 6. Repayments
INSERT INTO Repayments VALUES
(1, 101, '2026-06-10', 10000),
(2, 101, '2026-07-10', 10000),
(3, 102, '2026-11-10', 15000),
(4, 103, '2026-05-15', 20000),
(5, 104, '2026-11-20', 12000),
(6, 105, '2026-04-10', 25000),
(7, 106, '2026-12-01', 10000),
(8, 107, '2026-08-15', 18000),
(9, 108, '2026-03-10', 9000);


USE bank_loan_db;

-- 1. Loans with customer names
SELECT l.loan_id, c.customer_name, l.loan_amount
FROM Loans l
INNER JOIN Customers c
ON l.customer_id = c.customer_id;

-- 2. Loans with branch names
SELECT l.loan_id, b.branch_name, l.loan_amount
FROM Loans l
INNER JOIN Branches b
ON l.branch_id = b.branch_id;

-- 3. Loans overdue by more than three installments
SELECT l.loan_id, c.customer_name, l.overdue_installments
FROM Loans l
INNER JOIN Customers c
ON l.customer_id = c.customer_id
WHERE l.overdue_installments > 3;

-- 4. Customers having loans in more than one branch
SELECT c.customer_id, c.customer_name,
       COUNT(DISTINCT l.branch_id) AS total_branches
FROM Customers c
INNER JOIN Loans l
ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1;

-- 5. Guarantors who are also borrowers
SELECT g.guarantor_name, c.customer_name
FROM Guarantors g
INNER JOIN Customers c
ON g.customer_id = c.customer_id;

-- 6. Branches with no loans
SELECT b.branch_id, b.branch_name
FROM Branches b
LEFT JOIN Loans l
ON b.branch_id = l.branch_id
WHERE l.loan_id IS NULL;

-- 7. All customers and their loan details
SELECT c.customer_name, l.loan_id, l.loan_amount
FROM Customers c
LEFT JOIN Loans l
ON c.customer_id = l.customer_id;

-- 8. All branches and their employees
SELECT b.branch_name, e.employee_name
FROM Branches b
LEFT JOIN Employees e
ON b.branch_id = e.branch_id;

-- 9. Loans with employee and customer details
SELECT l.loan_id, c.customer_name,
       e.employee_name, l.loan_amount
FROM Loans l
INNER JOIN Customers c
ON l.customer_id = c.customer_id
INNER JOIN Employees e
ON l.employee_id = e.employee_id;

-- 10. Loans with their repayment details
SELECT l.loan_id, l.loan_amount,
       r.repayment_date, r.amount
FROM Loans l
LEFT JOIN Repayments r
ON l.loan_id = r.loan_id;
