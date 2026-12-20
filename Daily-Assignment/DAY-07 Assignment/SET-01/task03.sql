USE logistics_db;

-- 1. Customers Who Have Shipments Using Subquery
SELECT customer_id, customer_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Shipments
);

-- 2. Customers Who Have Shipments Using JOIN
SELECT DISTINCT c.customer_id, c.customer_name
FROM Customers c
INNER JOIN Shipments s
ON c.customer_id = s.customer_id;

-- 3. Carriers Having Shipments Using Subquery
SELECT carrier_id, carrier_name
FROM Carriers
WHERE carrier_id IN (
    SELECT carrier_id
    FROM Shipments
);

-- 4. Carriers Having Shipments Using JOIN
SELECT DISTINCT cr.carrier_id, cr.carrier_name
FROM Carriers cr
INNER JOIN Shipments s
ON cr.carrier_id = s.carrier_id;