USE AirlineBookingDB;
GO
-- Create Flights table
CREATE TABLE Flights (
    FlightID INT PRIMARY KEY,
    FlightNumber VARCHAR(20),
    Source VARCHAR(50),
    Destination VARCHAR(50)
);
GO

-- Create Seats table
CREATE TABLE Seats (
    SeatID INT PRIMARY KEY,
    FlightID INT,
    SeatNumber VARCHAR(10),
    SeatStatus VARCHAR(20),
    FOREIGN KEY (FlightID) REFERENCES Flights(FlightID),
    UNIQUE (FlightID, SeatNumber)
);
GO

-- Create Passengers table
CREATE TABLE Passengers (
    PassengerID INT PRIMARY KEY,
    PassengerName VARCHAR(100)
);
GO

-- Create Bookings table
CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY,
    FlightID INT,
    SeatID INT,
    PassengerID INT,
    Fare DECIMAL(10,2),
    BookingDate DATE DEFAULT GETDATE(),
    FOREIGN KEY (FlightID) REFERENCES Flights(FlightID),
    FOREIGN KEY (SeatID) REFERENCES Seats(SeatID),
    FOREIGN KEY (PassengerID) REFERENCES Passengers(PassengerID),
    UNIQUE (SeatID)
);
GO
-- Insert flight details
INSERT INTO Flights
VALUES
(1, 'AI101', 'Chennai', 'Mumbai'),
(2, 'AI202', 'Chennai', 'Delhi');
GO

-- Insert seat details
INSERT INTO Seats
VALUES
(101, 1, 'A1', 'Available'),
(102, 1, 'A2', 'Available'),
(103, 1, 'A3', 'Available'),
(201, 2, 'B1', 'Available'),
(202, 2, 'B2', 'Available');
GO

-- Insert passenger details
INSERT INTO Passengers
VALUES
(1, 'Arun'),
(2, 'Priya'),
(3, 'Rahul');
GO
SELECT * FROM Flights;
SELECT * FROM Seats;
SELECT * FROM Passengers;
GO
DECLARE @FlightID INT = 1;
DECLARE @SeatID INT = 101;
DECLARE @PassengerID INT = 1;
DECLARE @BookingID INT = 1001;
DECLARE @Fare DECIMAL(10,2) = 5000.00;
DECLARE @SeatStatus VARCHAR(20);

BEGIN TRY
    BEGIN TRANSACTION;

    -- Check seat availability and lock the seat
    SELECT @SeatStatus = SeatStatus
    FROM Seats WITH (UPDLOCK, HOLDLOCK)
    WHERE SeatID = @SeatID
      AND FlightID = @FlightID;

    IF @SeatStatus IS NULL
        THROW 50001, 'Seat does not exist.', 1;

    IF @SeatStatus <> 'Available'
        THROW 50002, 'Seat is already booked.', 1;

    -- Insert booking details
    INSERT INTO Bookings
    (BookingID, FlightID, SeatID, PassengerID, Fare)
    VALUES
    (@BookingID, @FlightID, @SeatID, @PassengerID, @Fare);

    -- Update seat status
    UPDATE Seats
    SET SeatStatus = 'Booked'
    WHERE SeatID = @SeatID;

    COMMIT TRANSACTION;

    PRINT 'Seat booked successfully.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT 'Booking failed.';
    PRINT ERROR_MESSAGE();
END CATCH;
GO
-- Verify booking details
SELECT * FROM Bookings;
GO

-- Verify seat status
SELECT * FROM Seats;
GO