USE FleetManagementDB;

-- Calculate Trip Distance
SELECT
    TripID,
    Destination,
    StartingMileage,
    EndingMileage,
    EndingMileage - StartingMileage AS DistanceTravelled
FROM Trips
WHERE Status = 'Completed';

-- Calculate fuel expenditure
SELECT
    FuelID,
    VehicleID,
    QuantityLitres,
    PricePerLitre,
    TotalCost
FROM FuelRecords;

-- Display trips with driver and vehicle details
SELECT
    Trips.TripID,
    Drivers.FirstName,
    Drivers.LastName,
    Vehicles.RegistrationNumber,
    Trips.Destination,
    Trips.DepartureDate,
    Trips.Status
FROM Trips
INNER JOIN Drivers
    ON Trips.DriverID = Drivers.DriverID
INNER JOIN Vehicles
    ON Trips.VehicleID = Vehicles.VehicleID;
    
    
-- Identify vehicles due for servicing
SELECT
    v.VehicleID,
    v.RegistrationNumber,
    v.CurrentMileage,
    s.NextServiceMileage
FROM Vehicles v
JOIN ServiceRecords s
    ON s.ServiceID = (
        SELECT s2.ServiceID
        FROM ServiceRecords s2
        WHERE s2.VehicleID = v.VehicleID
        ORDER BY s2.ServiceDate DESC, s2.ServiceID DESC
        LIMIT 1
    )
WHERE v.CurrentMileage >= s.NextServiceMileage;

-- 