USE retail_returns_db;

SELECT
    store_name,
    total_refund
FROM (
    SELECT
        s.store_id,
        s.store_name,
        COALESCE(SUM(f.refund_amount), 0) AS total_refund
    FROM Stores s
    LEFT JOIN Returns r
        ON s.store_id = r.store_id
    LEFT JOIN Refunds f
        ON r.return_id = f.return_id
    GROUP BY s.store_id, s.store_name
) AS StoreTotals
WHERE total_refund > (
    SELECT AVG(total_refund)
    FROM (
        SELECT
            s.store_id,
            COALESCE(SUM(f.refund_amount), 0) AS total_refund
        FROM Stores s
        LEFT JOIN Returns r
            ON s.store_id = r.store_id
        LEFT JOIN Refunds f
            ON r.return_id = f.return_id
        GROUP BY s.store_id
    ) AS AverageTotals
);
SELECT
    product_name,
    total_returned
FROM (
    SELECT
        p.product_id,
        p.product_name,
        COALESCE(SUM(r.return_quantity), 0) AS total_returned
    FROM Products p
    LEFT JOIN Returns r
        ON p.product_id = r.product_id
    GROUP BY p.product_id, p.product_name
) AS ProductTotals
WHERE total_returned > (
    SELECT AVG(total_returned)
    FROM (
        SELECT
            p.product_id,
            COALESCE(SUM(r.return_quantity), 0) AS total_returned
        FROM Products p
        LEFT JOIN Returns r
            ON p.product_id = r.product_id
        GROUP BY p.product_id
    ) AS AverageReturns
);