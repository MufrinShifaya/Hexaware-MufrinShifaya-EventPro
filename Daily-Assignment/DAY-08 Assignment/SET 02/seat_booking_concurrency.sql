USE AirlineBookingDB;
GO

SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
GO

BEGIN TRANSACTION;

DECLARE @SeatStatus VARCHAR(20);

SELECT @SeatStatus = SeatStatus
FROM Seats
WHERE SeatID = 102;

PRINT 'Session 1 checked seat availability.';

WAITFOR DELAY '00:00:20';

IF @SeatStatus = 'Available'
BEGIN
    INSERT INTO Bookings
    (BookingID, FlightID, SeatID, PassengerID, Fare)
    VALUES
    (1004, 1, 102, 2, 4500.00);

    UPDATE Seats
    SET SeatStatus = 'Booked'
    WHERE SeatID = 102;

    PRINT 'Session 1 booking successful.';
END
ELSE
BEGIN
    PRINT 'Session 1: Seat is already booked.';
END;

COMMIT TRANSACTION;
GO