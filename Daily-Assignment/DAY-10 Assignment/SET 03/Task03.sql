USE HospitalBedCapacityDB;
GO

-- Insert two patients first
INSERT INTO admissions (AdmissionID, WardID, PatientName)
VALUES
(1, 1, 'Arun'),
(2, 1, 'Priya');
GO

-- Check existing admissions
SELECT * FROM admissions;
GO

-- Try inserting two more patients into the same ward
INSERT INTO admissions (AdmissionID, WardID, PatientName)
VALUES
(3, 1, 'Rahul'),
(4, 1, 'Meena');
GO

-- Check final admissions
SELECT * FROM admissions;
GO

-- Check audit history
SELECT * FROM admission_audit;
GO