USE FleetManagementDB;

-- 1. Insert user accounts
INSERT INTO Users
(Username, PasswordHash, Role)
VALUES
('manager01', 'DEMO_HASH_REPLACE_LATER', 'Fleet Manager'),
('driver01', 'DEMO_HASH_REPLACE_LATER', 'Driver');
SELECT * FROM Users;


-- 2. Insert a vehicle
INSERT INTO Vehicles
(RegistrationNumber, Make, Model, ManufactureYear,
 VehicleType, CurrentMileage, Status)
VALUES
('KDA123A', 'Toyota', 'Hilux', 2022,
 'Pickup', 12620, 'Available');
SELECT * FROM Vehicles;

-- 3. Insert a driver linked to the driver account
INSERT INTO Drivers
(UserID, FirstName, LastName, PhoneNumber,
 LicenseNumber, LicenseExpiryDate)
VALUES
(2, 'John', 'Kamau', '0712345678',
 'DL123456', '2028-12-31');
SELECT * FROM Drivers;

-- 4. Insert a completed trip
INSERT INTO Trips
(VehicleID, DriverID, Destination, DepartureDate,
 ExpectedReturnDate, ActualReturnDate,
 StartingMileage, EndingMileage, Status)
VALUES
(1, 1, 'Nairobi', '2026-12-01 08:00:00',
 '2026-12-01 18:00:00', '2026-12-01 17:30:00',
 12500, 12620, 'Completed');
SELECT * FROM Trips;

-- 5. Insert a fuel record associated with the trip
INSERT INTO FuelRecords
(VehicleID, TripID, FuelDate, QuantityLitres,
 PricePerLitre, RefuellingMileage)
VALUES
(1, 1, '2026-12-01 07:30:00',
 20, 180, 12500);
SELECT * FROM FuelRecords;

-- 6. Insert a service record
INSERT INTO ServiceRecords
(VehicleID, ServiceDate, ServiceType,
 ServiceMileage, NextServiceMileage, Description)
VALUES
(1, '2026-11-15', 'Engine Oil Service',
 12000, 15000, 'Engine oil and oil filter changed');
 SELECT * FROM ServiceRecords;