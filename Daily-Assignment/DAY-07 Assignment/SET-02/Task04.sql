USE bank_loan_db;

-- Find branches with highest loan above bank-wide average
SELECT b.branch_id, b.branch_name,
       MAX(l.loan_amount) AS highest_loan
FROM Branches b
JOIN Loans l ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
HAVING MAX(l.loan_amount) > (
    SELECT AVG(branch_max)
    FROM (
        SELECT MAX(loan_amount) AS branch_max
        FROM Loans
        GROUP BY branch_id
    ) AS branch_data
);