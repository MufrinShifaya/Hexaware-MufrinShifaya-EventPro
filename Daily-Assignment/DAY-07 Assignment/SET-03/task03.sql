USE retail_returns_db;

SELECT
    s.store_name,
    s.region,
    SUM(f.refund_amount) AS total_refund
FROM Stores s
INNER JOIN Returns r
    ON s.store_id = r.store_id
INNER JOIN Refunds f
    ON r.return_id = f.return_id
GROUP BY s.store_id, s.store_name, s.region
HAVING SUM(f.refund_amount) > ANY (
    SELECT SUM(f2.refund_amount)
    FROM Stores s2
    INNER JOIN Returns r2
        ON s2.store_id = r2.store_id
    INNER JOIN Refunds f2
        ON r2.return_id = f2.return_id
    WHERE s2.region = s.region
      AND s2.store_id <> s.store_id
    GROUP BY s2.store_id
);