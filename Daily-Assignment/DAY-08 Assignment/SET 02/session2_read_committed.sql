USE AirlineBookingDB;
GO

SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
GO

BEGIN TRANSACTION;

DECLARE @SeatStatus VARCHAR(20);

SELECT @SeatStatus = SeatStatus
FROM Seats
WHERE SeatID = 102;

PRINT 'Session 2 checked seat availability.';

IF @SeatStatus = 'Available'
BEGIN
    INSERT INTO Bookings
    (BookingID, FlightID, SeatID, PassengerID, Fare)
    VALUES
    (1005, 1, 102, 3, 4000.00);

    UPDATE Seats
    SET SeatStatus = 'Booked'
    WHERE SeatID = 102;

    PRINT 'Session 2 booking successful.';
END
ELSE
BEGIN
    PRINT 'Session 2: Seat is already booked.';
END;

COMMIT TRANSACTION;
GO
USE AirlineBookingDB;
GO

SELECT * FROM Bookings
WHERE SeatID = 102;
GO

SELECT * FROM Seats
WHERE SeatID = 102;
GO
/*
Task 2 - Simultaneous Seat Booking

READ COMMITTED:
Two sessions tried to book the same seat.
Both sessions initially read the seat as Available.
Session 2 booked the seat successfully.
Session 1 received a duplicate seat error because
the seat was already booked.

SERIALIZABLE:
Both sessions tried to book the same seat.
SQL Server detected a deadlock.
Session 1 was selected as the deadlock victim.
Session 2 completed the booking successfully.

Conclusion:
READ COMMITTED allows concurrent reading but does not
prevent this check-then-book race by itself.
SERIALIZABLE provides stronger isolation, but deadlocks
can occur when transactions acquire conflicting locks.
*/