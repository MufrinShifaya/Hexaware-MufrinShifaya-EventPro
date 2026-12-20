CREATE DATABASE logistics_db;

USE logistics_db;
SHOW DATABASES;

USE logistics_db;

SELECT DATABASE();

CREATE DATABASE IF NOT EXISTS logistics_db;

USE logistics_db;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

INSERT INTO Customers VALUES
(1, 'Arun'),
(2, 'Priya'),
(3, 'Rahul'),
(4, 'Meena'),
(5, 'Kavin');

CREATE TABLE Carriers (
    carrier_id INT PRIMARY KEY,
    carrier_name VARCHAR(100) NOT NULL
);

INSERT INTO Carriers VALUES
(1, 'BlueDart'),
(2, 'DTDC'),
(3, 'Delhivery'),
(4, 'FedEx');

CREATE TABLE Hubs (
    hub_id INT PRIMARY KEY,
    hub_name VARCHAR(100) NOT NULL
);

INSERT INTO Hubs VALUES
(1, 'Chennai Hub'),
(2, 'Bangalore Hub'),
(3, 'Mumbai Hub'),
(4, 'Delhi Hub'),
(5, 'Hyderabad Hub');

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    supervisor_id INT,
    FOREIGN KEY (supervisor_id)
        REFERENCES Employees(employee_id)
);

INSERT INTO Employees VALUES
(1, 'Ramesh', NULL),
(2, 'Suresh', 1),
(3, 'Karthik', 1),
(4, 'Divya', 2),
(5, 'Anitha', 2);

CREATE TABLE Shipments (
    shipment_id INT PRIMARY KEY,
    customer_id INT,
    carrier_id INT,
    origin_hub_id INT,
    destination_hub_id INT,
    ship_date DATE,
    expected_date DATE,
    delivered_date DATE,
    shipping_cost DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (carrier_id) REFERENCES Carriers(carrier_id),
    FOREIGN KEY (origin_hub_id) REFERENCES Hubs(hub_id),
    FOREIGN KEY (destination_hub_id) REFERENCES Hubs(hub_id)
);

INSERT INTO Shipments VALUES
(101, 1, 1, 1, 2, '2026-01-01', '2026-01-04', '2026-01-07', 500.00),
(102, 2, 2, 1, 3, '2026-01-02', '2026-01-05', '2026-01-05', 700.00),
(103, 3, 3, 2, 4, '2026-01-03', '2026-01-06', '2026-01-10', 900.00),
(104, 1, 1, 3, 4, '2026-01-04', '2026-01-08', '2026-01-08', 600.00),
(105, 4, 2, 2, 1, '2026-01-05', '2026-01-09', '2026-01-13', 800.00),
(106, 2, 3, 4, 1, '2026-01-06', '2026-01-10', '2026-01-11', 400.00),
(107, 3, 1, 1, 4, '2026-01-07', '2026-01-12', '2026-01-12', 1000.00),
(108, 4, 2, 3, 2, '2026-01-08', '2026-01-13', '2026-01-17', 750.00);

CREATE TABLE DeliveryEvents (
    event_id INT PRIMARY KEY,
    shipment_id INT,
    event_date DATE,
    event_status VARCHAR(100),
    FOREIGN KEY (shipment_id) REFERENCES Shipments(shipment_id)
);

INSERT INTO DeliveryEvents VALUES
(1, 101, '2026-01-01', 'Picked Up'),
(2, 101, '2026-01-03', 'In Transit'),
(3, 101, '2026-01-07', 'Delivered'),
(4, 102, '2026-01-02', 'Picked Up'),
(5, 102, '2026-01-05', 'Delivered'),
(6, 103, '2026-01-10', 'Delivered'),
(7, 104, '2026-01-08', 'Delivered'),
(8, 105, '2026-01-13', 'Delivered');

SHOW TABLES;

SELECT * FROM Customers;
SELECT * FROM Carriers;
SELECT * FROM Hubs;
SELECT * FROM Employees;
SELECT * FROM Shipments;
SELECT * FROM DeliveryEvents;
USE logistics_db;

-- 1. Delayed Shipments
SELECT s.shipment_id, c.carrier_name, s.expected_date, s.delivered_date
FROM Shipments s
INNER JOIN Carriers c ON s.carrier_id = c.carrier_id
WHERE DATEDIFF(s.delivered_date, s.expected_date) > 2;

-- 2. Hubs Without Outbound Shipments
SELECT h.hub_id, h.hub_name
FROM Hubs h
LEFT JOIN Shipments s ON h.hub_id = s.origin_hub_id
WHERE s.shipment_id IS NULL;

-- 3. Employees and Supervisors
SELECT e.employee_name AS Employee,
       sp.employee_name AS Supervisor
FROM Employees e
LEFT JOIN Employees sp ON e.supervisor_id = sp.employee_id;

-- 4. Shipments with Customer Names
SELECT s.shipment_id, c.customer_name
FROM Shipments s
INNER JOIN Customers c ON s.customer_id = c.customer_id;

-- 5. Origin and Destination Hubs
SELECT s.shipment_id,
       h1.hub_name AS Origin_Hub,
       h2.hub_name AS Destination_Hub
FROM Shipments s
INNER JOIN Hubs h1 ON s.origin_hub_id = h1.hub_id
INNER JOIN Hubs h2 ON s.destination_hub_id = h2.hub_id;

-- 6. All Carriers and Their Shipments
SELECT c.carrier_name, s.shipment_id
FROM Carriers c
LEFT JOIN Shipments s ON c.carrier_id = s.carrier_id;

-- 7. Customers Without Shipments
SELECT c.customer_id, c.customer_name
FROM Customers c
LEFT JOIN Shipments s ON c.customer_id = s.customer_id
WHERE s.shipment_id IS NULL;

-- 8. Full Outer Join
SELECT c.carrier_name, s.shipment_id
FROM Carriers c
LEFT JOIN Shipments s ON c.carrier_id = s.carrier_id
UNION ALL
SELECT c.carrier_name, s.shipment_id
FROM Carriers c
RIGHT JOIN Shipments s ON c.carrier_id = s.carrier_id
WHERE c.carrier_id IS NULL;

-- 9. Shipments with Delivery Events
SELECT s.shipment_id, d.event_date, d.event_status
FROM Shipments s
INNER JOIN DeliveryEvents d ON s.shipment_id = d.shipment_id;

-- 10. Complete Shipment Details
SELECT s.shipment_id,
       c.customer_name,
       cr.carrier_name,
       s.shipping_cost
FROM Shipments s
INNER JOIN Customers c ON s.customer_id = c.customer_id
INNER JOIN Carriers cr ON s.carrier_id = cr.carrier_id;
