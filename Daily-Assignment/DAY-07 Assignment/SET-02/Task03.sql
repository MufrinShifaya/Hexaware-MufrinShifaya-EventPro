USE bank_loan_db;

-- 1. Correlated Subquery
SELECT c.customer_name, l.branch_id,
       SUM(l.loan_amount) AS total_exposure
FROM Customers c
JOIN Loans l ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name, l.branch_id
HAVING SUM(l.loan_amount) > (
    SELECT AVG(l2.loan_amount)
    FROM Loans l2
    WHERE l2.branch_id = l.branch_id
);

-- 2. Uncorrelated Subquery
SELECT c.customer_name, l.branch_id,
       SUM(l.loan_amount) AS total_exposure
FROM Customers c
JOIN Loans l ON c.customer_id = l.customer_id
JOIN (
    SELECT branch_id, AVG(loan_amount) AS branch_average
    FROM Loans
    GROUP BY branch_id
) avg_data ON l.branch_id = avg_data.branch_id
GROUP BY c.customer_id, c.customer_name, l.branch_id
HAVING SUM(l.loan_amount) > MAX(avg_data.branch_average);