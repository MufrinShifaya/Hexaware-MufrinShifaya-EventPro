
USE HospitalBedCapacityDB;
GO

-- Create audit table
CREATE TABLE admission_audit (
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    AdmissionID INT,
    OldWardID INT,
    NewWardID INT,
    OldPatientName VARCHAR(100),
    NewPatientName VARCHAR(100),
    ActionType VARCHAR(20),
    ChangedBy VARCHAR(100),
    ChangedAt DATETIME
);
GO

-- Create audit trigger
CREATE TRIGGER trg_AdmissionAudit
ON admissions
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO admission_audit (
        AdmissionID,
        OldWardID,
        NewWardID,
        OldPatientName,
        NewPatientName,
        ActionType,
        ChangedBy,
        ChangedAt
    )
    SELECT
        COALESCE(i.AdmissionID, d.AdmissionID),
        d.WardID,
        i.WardID,
        d.PatientName,
        i.PatientName,
        CASE
            WHEN d.AdmissionID IS NULL THEN 'INSERT'
            WHEN i.AdmissionID IS NULL THEN 'DELETE'
            ELSE 'UPDATE'
        END,
        SYSTEM_USER,
        GETDATE()
    FROM inserted i
    FULL OUTER JOIN deleted d
        ON i.AdmissionID = d.AdmissionID;
END;
GO
