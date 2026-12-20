USE logistics_db;

-- 1. Customers Who Shipped to Every Hub Using IN
SELECT c.customer_id, c.customer_name
FROM Customers c
WHERE c.customer_id IN (
    SELECT s.customer_id
    FROM Shipments s
    GROUP BY s.customer_id
    HAVING COUNT(DISTINCT s.destination_hub_id) = (
        SELECT COUNT(*) FROM Hubs
    )
);

-- 2. Customers Who Shipped to Every Hub Using EXISTS
SELECT c.customer_id, c.customer_name
FROM Customers c
WHERE NOT EXISTS (
    SELECT h.hub_id
    FROM Hubs h
    WHERE NOT EXISTS (
        SELECT s.shipment_id
        FROM Shipments s
        WHERE s.customer_id = c.customer_id
        AND s.destination_hub_id = h.hub_id
    )
);

-- 3. Carriers With Average Delay Greater Than ANY Carrier Average
SELECT cr.carrier_id, cr.carrier_name,
       AVG(DATEDIFF(s.delivered_date, s.expected_date)) AS average_delay
FROM Carriers cr
INNER JOIN Shipments s ON cr.carrier_id = s.carrier_id
GROUP BY cr.carrier_id, cr.carrier_name
HAVING AVG(DATEDIFF(s.delivered_date, s.expected_date)) > ANY (
    SELECT AVG(DATEDIFF(delivered_date, expected_date))
    FROM Shipments
    GROUP BY carrier_id
);

-- 4. Carriers With Average Delay Greater Than Overall Average
SELECT cr.carrier_id, cr.carrier_name,
       AVG(DATEDIFF(s.delivered_date, s.expected_date)) AS average_delay
FROM Carriers cr
INNER JOIN Shipments s ON cr.carrier_id = s.carrier_id
GROUP BY cr.carrier_id, cr.carrier_name
HAVING AVG(DATEDIFF(s.delivered_date, s.expected_date)) > ALL (
    SELECT AVG(DATEDIFF(delivered_date, expected_date))
    FROM Shipments
);