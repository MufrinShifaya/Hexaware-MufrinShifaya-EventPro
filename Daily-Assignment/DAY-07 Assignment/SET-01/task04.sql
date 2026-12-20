USE logistics_db;

SELECT h.hub_name, s.shipping_cost
FROM Shipments s
INNER JOIN Hubs h
ON s.origin_hub_id = h.hub_id
WHERE 1 = (
    SELECT COUNT(DISTINCT s2.shipping_cost)
    FROM Shipments s2
    WHERE s2.origin_hub_id = s.origin_hub_id
    AND s2.shipping_cost > s.shipping_cost
);