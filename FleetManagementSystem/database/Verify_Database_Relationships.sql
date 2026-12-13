-- Select the Fleet Management database
USE FleetManagementDB;

-- Display drivers together with their linked user accounts
-- LEFT JOIN also displays drivers who do not have a linked account

SELECT
    Drivers.DriverID,
    Drivers.FirstName,
    Drivers.LastName,
    Users.UserID,
    Users.Username,
    Users.Role
FROM Drivers
LEFT JOIN Users
    ON Drivers.UserID = Users.UserID;
    
-- Display each trip together with its assigned vehicle
-- INNER JOIN matches records using VehicleID

SELECT
    Vehicles.VehicleID,
    Vehicles.RegistrationNumber,
    Vehicles.Make,
    Vehicles.Model,
    Trips.TripID,
    Trips.Destination,
    Trips.Status
FROM Vehicles
INNER JOIN Trips
    ON Vehicles.VehicleID = Trips.VehicleID;
    
-- Display each trip together with the assigned driver's details
-- DriverID connects the Drivers and Trips tables

SELECT
    Drivers.DriverID,
    Drivers.FirstName,
    Drivers.LastName,
    Trips.TripID,
    Trips.Destination,
    Trips.DepartureDate,
    Trips.Status
FROM Drivers
INNER JOIN Trips
    ON Drivers.DriverID = Trips.DriverID;
    
-- Display fuel purchases together with vehicle information
-- VehicleID connects the Vehicles and FuelRecords tables

SELECT
    Vehicles.VehicleID,
    Vehicles.RegistrationNumber,
    FuelRecords.FuelID,
    FuelRecords.FuelDate,
    FuelRecords.QuantityLitres,
    FuelRecords.PricePerLitre,
    FuelRecords.TotalCost
FROM Vehicles
INNER JOIN FuelRecords
    ON Vehicles.VehicleID = FuelRecords.VehicleID;
    
-- Display fuel records together with their associated trips
-- INNER JOIN shows fuel records that have a TripID

SELECT
    FuelRecords.FuelID,
    FuelRecords.VehicleID,
    FuelRecords.TripID,
    FuelRecords.QuantityLitres,
    Trips.Destination,
    Trips.Status
FROM FuelRecords
INNER JOIN Trips
    ON FuelRecords.TripID = Trips.TripID;
    
-- Display service records together with vehicle information
-- VehicleID connects the Vehicles and ServiceRecords tables

SELECT
    Vehicles.VehicleID,
    Vehicles.RegistrationNumber,
    ServiceRecords.ServiceID,
    ServiceRecords.ServiceDate,
    ServiceRecords.ServiceType,
    ServiceRecords.ServiceMileage,
    ServiceRecords.NextServiceMileage
FROM Vehicles
INNER JOIN ServiceRecords
    ON Vehicles.VehicleID = ServiceRecords.VehicleID;
    
-- Display all foreign-key constraints in the FleetManagementDB database
-- This verifies the relationships physically defined in MySQL

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'FleetManagementDB'
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, COLUMN_NAME;

