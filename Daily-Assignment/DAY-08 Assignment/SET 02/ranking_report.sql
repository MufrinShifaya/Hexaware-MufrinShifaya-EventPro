USE AirlineBookingDB;
GO

-- Insert additional bookings
INSERT INTO Bookings
(BookingID, FlightID, SeatID, PassengerID, Fare)
VALUES
(1006, 1, 103, 2, 4000.00),
(1007, 2, 201, 2, 6000.00),
(1008, 2, 202, 1, 6000.00);
GO

-- Update seat status
UPDATE Seats
SET SeatStatus = 'Booked'
WHERE SeatID IN (103, 201, 202);
GO

-- Display booking details
SELECT * FROM Bookings;
GO
USE AirlineBookingDB;
GO

-- Rank passengers based on fare for each flight
SELECT
    F.FlightNumber,
    P.PassengerName,
    B.Fare,

    RANK() OVER (
        PARTITION BY B.FlightID
        ORDER BY B.Fare DESC
    ) AS FareRank,

    DENSE_RANK() OVER (
        PARTITION BY B.FlightID
        ORDER BY B.Fare DESC
    ) AS DenseFareRank

FROM Bookings B
JOIN Flights F
    ON B.FlightID = F.FlightID
JOIN Passengers P
    ON B.PassengerID = P.PassengerID

ORDER BY F.FlightNumber, B.Fare DESC;
GO
USE AirlineBookingDB;
GO

-- Task 4: CTE with Running Total Revenue

WITH FlightRevenue AS
(
    SELECT
        F.FlightNumber,
        P.PassengerName,
        B.Fare,
        B.BookingDate,

        RANK() OVER (
            PARTITION BY B.FlightID
            ORDER BY B.Fare DESC
        ) AS FareRank,

        DENSE_RANK() OVER (
            PARTITION BY B.FlightID
            ORDER BY B.Fare DESC
        ) AS DenseFareRank,

        SUM(B.Fare) OVER (
            PARTITION BY B.FlightID
            ORDER BY B.BookingDate, B.BookingID
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS RunningTotalRevenue

    FROM Bookings B
    JOIN Flights F
        ON B.FlightID = F.FlightID
    JOIN Passengers P
        ON B.PassengerID = P.PassengerID
)

SELECT *
FROM FlightRevenue
ORDER BY FlightNumber, BookingDate;
GO