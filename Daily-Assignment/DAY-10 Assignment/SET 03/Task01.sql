USE HospitalBedCapacityDB;
GO

-- Create wards table
CREATE TABLE wards (
    WardID INT PRIMARY KEY,
    WardName VARCHAR(100),
    BedCapacity INT
);
GO

-- Create admissions table
CREATE TABLE admissions (
    AdmissionID INT PRIMARY KEY,
    WardID INT,
    PatientName VARCHAR(100),
    AdmissionDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (WardID) REFERENCES wards(WardID)
);
GO

-- Insert sample ward details
INSERT INTO wards VALUES
(1, 'General Ward', 3),
(2, 'ICU', 2),
(3, 'Emergency Ward', 4);
GO

-- Create trigger to prevent excess admissions
CREATE TRIGGER trg_CheckBedCapacity
ON admissions
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM admissions a
        INNER JOIN wards w
            ON a.WardID = w.WardID
        WHERE (
            SELECT COUNT(*)
            FROM admissions a2
            WHERE a2.WardID = a.WardID
        ) > w.BedCapacity
    )
    BEGIN
        ROLLBACK TRANSACTION;
        THROW 50001, 'Admission rejected. Ward bed capacity is full.', 1;
    END;
END;
GO