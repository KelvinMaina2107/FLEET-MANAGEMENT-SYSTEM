Create database FleetManagementDB;

CREATE TABLE Users (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    Username VARCHAR(50) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    Role VARCHAR(30) NOT NULL,
    IsActive BOOLEAN DEFAULT TRUE,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_user_role
    CHECK (Role IN ('Fleet Manager', 'Driver'))
);

CREATE TABLE Vehicles (
    VehicleID INT AUTO_INCREMENT PRIMARY KEY,
    RegistrationNumber VARCHAR(20) NOT NULL UNIQUE,
    Make VARCHAR(50) NOT NULL,
    Model VARCHAR(50) NOT NULL,
    ManufactureYear SMALLINT,
    VehicleType VARCHAR(50),
    CurrentMileage DECIMAL(12,1) NOT NULL DEFAULT 0,
    Status VARCHAR(20) NOT NULL DEFAULT 'Available',

    CONSTRAINT chk_vehicle_mileage
    CHECK (CurrentMileage >= 0),

    CONSTRAINT chk_vehicle_status
    CHECK (Status IN ('Available', 'Maintenance', 'Inactive'))
);

CREATE TABLE Drivers (
    DriverID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT UNIQUE,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    PhoneNumber VARCHAR(20) NOT NULL,
    LicenseNumber VARCHAR(50) NOT NULL UNIQUE,
    LicenseExpiryDate DATE NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',

    CONSTRAINT fk_driver_user
    FOREIGN KEY (UserID)
    REFERENCES Users(UserID),

    CONSTRAINT chk_driver_status
    CHECK (Status IN ('Active', 'Inactive'))
);

CREATE TABLE Trips (
    TripID INT AUTO_INCREMENT PRIMARY KEY,
    VehicleID INT NOT NULL,
    DriverID INT NOT NULL,
    Destination VARCHAR(150) NOT NULL,
    DepartureDate DATETIME NOT NULL,
    ExpectedReturnDate DATETIME NOT NULL,
    ActualReturnDate DATETIME,
    StartingMileage DECIMAL(12,1),
    EndingMileage DECIMAL(12,1),
    Status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',

    CONSTRAINT fk_trip_vehicle
    FOREIGN KEY (VehicleID)
    REFERENCES Vehicles(VehicleID),

    CONSTRAINT fk_trip_driver
    FOREIGN KEY (DriverID)
    REFERENCES Drivers(DriverID),

    CONSTRAINT chk_trip_dates
    CHECK (ExpectedReturnDate >= DepartureDate),

    CONSTRAINT chk_trip_mileage
    CHECK (
        EndingMileage IS NULL
        OR (
            StartingMileage IS NOT NULL
            AND EndingMileage >= StartingMileage
        )
    ),

    CONSTRAINT chk_trip_status
    CHECK (
        Status IN ('Scheduled', 'Ongoing', 'Completed', 'Cancelled')
    ),

    CONSTRAINT chk_completed_trip
    CHECK (
        Status <> 'Completed'
        OR (
            ActualReturnDate IS NOT NULL
            AND StartingMileage IS NOT NULL
            AND EndingMileage IS NOT NULL
        )
    )
);

CREATE TABLE FuelRecords (
    FuelID INT AUTO_INCREMENT PRIMARY KEY,
    VehicleID INT NOT NULL,
    TripID INT,
    FuelDate DATETIME NOT NULL,
    QuantityLitres DECIMAL(10,2) NOT NULL,
    PricePerLitre DECIMAL(10,2) NOT NULL,
    TotalCost DECIMAL(12,2)
        GENERATED ALWAYS AS
        (QuantityLitres * PricePerLitre) STORED,
    RefuellingMileage DECIMAL(12,1) NOT NULL,

    CONSTRAINT fk_fuel_vehicle
    FOREIGN KEY (VehicleID)
    REFERENCES Vehicles(VehicleID),

    CONSTRAINT fk_fuel_trip
    FOREIGN KEY (TripID)
    REFERENCES Trips(TripID),

    CONSTRAINT chk_fuel_quantity
    CHECK (QuantityLitres > 0),

    CONSTRAINT chk_fuel_price
    CHECK (PricePerLitre > 0),

    CONSTRAINT chk_fuel_mileage
    CHECK (RefuellingMileage >= 0)
);

CREATE TABLE ServiceRecords (
    ServiceID INT AUTO_INCREMENT PRIMARY KEY,
    VehicleID INT NOT NULL,
    ServiceDate DATE NOT NULL,
    ServiceType VARCHAR(100) NOT NULL,
    ServiceMileage DECIMAL(12,1) NOT NULL,
    NextServiceMileage DECIMAL(12,1) NOT NULL,
    Description TEXT,

    CONSTRAINT fk_service_vehicle
    FOREIGN KEY (VehicleID)
    REFERENCES Vehicles(VehicleID),

    CONSTRAINT chk_service_mileage
    CHECK (ServiceMileage >= 0),

    CONSTRAINT chk_next_service
    CHECK (NextServiceMileage > ServiceMileage)
);

DESCRIBE Users;
DESCRIBE Vehicles;
DESCRIBE Drivers;
DESCRIBE Trips;
DESCRIBE FuelRecords;
DESCRIBE ServiceRecords;