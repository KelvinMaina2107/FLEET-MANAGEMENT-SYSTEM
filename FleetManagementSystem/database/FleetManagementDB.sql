-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: fleetmanagementdb
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `drivers`
--

DROP TABLE IF EXISTS `drivers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drivers` (
  `DriverID` int NOT NULL AUTO_INCREMENT,
  `UserID` int DEFAULT NULL,
  `FirstName` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `LastName` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PhoneNumber` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `LicenseNumber` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `LicenseExpiryDate` date NOT NULL,
  `Status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  PRIMARY KEY (`DriverID`),
  UNIQUE KEY `LicenseNumber` (`LicenseNumber`),
  UNIQUE KEY `UserID` (`UserID`),
  CONSTRAINT `fk_driver_user` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`),
  CONSTRAINT `chk_driver_status` CHECK ((`Status` in (_utf8mb4'Active',_utf8mb4'Inactive')))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `drivers`
--

LOCK TABLES `drivers` WRITE;
/*!40000 ALTER TABLE `drivers` DISABLE KEYS */;
INSERT INTO `drivers` VALUES (1,2,'John','Kamau','0712345678','DL123456','2028-12-31','Active');
/*!40000 ALTER TABLE `drivers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fuelrecords`
--

DROP TABLE IF EXISTS `fuelrecords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fuelrecords` (
  `FuelID` int NOT NULL AUTO_INCREMENT,
  `VehicleID` int NOT NULL,
  `TripID` int DEFAULT NULL,
  `FuelDate` datetime NOT NULL,
  `QuantityLitres` decimal(10,2) NOT NULL,
  `PricePerLitre` decimal(10,2) NOT NULL,
  `TotalCost` decimal(12,2) GENERATED ALWAYS AS ((`QuantityLitres` * `PricePerLitre`)) STORED,
  `RefuellingMileage` decimal(12,1) NOT NULL,
  PRIMARY KEY (`FuelID`),
  KEY `fk_fuel_vehicle` (`VehicleID`),
  KEY `fk_fuel_trip` (`TripID`),
  CONSTRAINT `fk_fuel_trip` FOREIGN KEY (`TripID`) REFERENCES `trips` (`TripID`),
  CONSTRAINT `fk_fuel_vehicle` FOREIGN KEY (`VehicleID`) REFERENCES `vehicles` (`VehicleID`),
  CONSTRAINT `chk_fuel_mileage` CHECK ((`RefuellingMileage` >= 0)),
  CONSTRAINT `chk_fuel_price` CHECK ((`PricePerLitre` > 0)),
  CONSTRAINT `chk_fuel_quantity` CHECK ((`QuantityLitres` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fuelrecords`
--

LOCK TABLES `fuelrecords` WRITE;
/*!40000 ALTER TABLE `fuelrecords` DISABLE KEYS */;
INSERT INTO `fuelrecords` (`FuelID`, `VehicleID`, `TripID`, `FuelDate`, `QuantityLitres`, `PricePerLitre`, `RefuellingMileage`) VALUES (1,1,1,'2026-12-01 07:30:00',20.00,180.00,12500.0);
/*!40000 ALTER TABLE `fuelrecords` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicerecords`
--

DROP TABLE IF EXISTS `servicerecords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicerecords` (
  `ServiceID` int NOT NULL AUTO_INCREMENT,
  `VehicleID` int NOT NULL,
  `ServiceDate` date NOT NULL,
  `ServiceType` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ServiceMileage` decimal(12,1) NOT NULL,
  `NextServiceMileage` decimal(12,1) NOT NULL,
  `Description` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`ServiceID`),
  KEY `fk_service_vehicle` (`VehicleID`),
  CONSTRAINT `fk_service_vehicle` FOREIGN KEY (`VehicleID`) REFERENCES `vehicles` (`VehicleID`),
  CONSTRAINT `chk_next_service` CHECK ((`NextServiceMileage` > `ServiceMileage`)),
  CONSTRAINT `chk_service_mileage` CHECK ((`ServiceMileage` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicerecords`
--

LOCK TABLES `servicerecords` WRITE;
/*!40000 ALTER TABLE `servicerecords` DISABLE KEYS */;
INSERT INTO `servicerecords` VALUES (1,1,'2026-11-15','Engine Oil Service',12000.0,15000.0,'Engine oil and oil filter changed');
/*!40000 ALTER TABLE `servicerecords` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trips`
--

DROP TABLE IF EXISTS `trips`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trips` (
  `TripID` int NOT NULL AUTO_INCREMENT,
  `VehicleID` int NOT NULL,
  `DriverID` int NOT NULL,
  `Destination` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `DepartureDate` datetime NOT NULL,
  `ExpectedReturnDate` datetime NOT NULL,
  `ActualReturnDate` datetime DEFAULT NULL,
  `StartingMileage` decimal(12,1) DEFAULT NULL,
  `EndingMileage` decimal(12,1) DEFAULT NULL,
  `Status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Scheduled',
  PRIMARY KEY (`TripID`),
  KEY `fk_trip_vehicle` (`VehicleID`),
  KEY `fk_trip_driver` (`DriverID`),
  CONSTRAINT `fk_trip_driver` FOREIGN KEY (`DriverID`) REFERENCES `drivers` (`DriverID`),
  CONSTRAINT `fk_trip_vehicle` FOREIGN KEY (`VehicleID`) REFERENCES `vehicles` (`VehicleID`),
  CONSTRAINT `chk_completed_trip` CHECK (((`Status` <> _utf8mb4'Completed') or ((`ActualReturnDate` is not null) and (`StartingMileage` is not null) and (`EndingMileage` is not null)))),
  CONSTRAINT `chk_trip_dates` CHECK ((`ExpectedReturnDate` >= `DepartureDate`)),
  CONSTRAINT `chk_trip_mileage` CHECK (((`EndingMileage` is null) or ((`StartingMileage` is not null) and (`EndingMileage` >= `StartingMileage`)))),
  CONSTRAINT `chk_trip_status` CHECK ((`Status` in (_utf8mb4'Scheduled',_utf8mb4'Ongoing',_utf8mb4'Completed',_utf8mb4'Cancelled')))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trips`
--

LOCK TABLES `trips` WRITE;
/*!40000 ALTER TABLE `trips` DISABLE KEYS */;
INSERT INTO `trips` VALUES (1,1,1,'Nairobi','2026-12-01 08:00:00','2026-12-01 18:00:00','2026-12-01 17:30:00',12500.0,12620.0,'Completed');
/*!40000 ALTER TABLE `trips` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `UserID` int NOT NULL AUTO_INCREMENT,
  `Username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `PasswordHash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Role` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `IsActive` tinyint(1) DEFAULT '1',
  `CreatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`UserID`),
  UNIQUE KEY `Username` (`Username`),
  CONSTRAINT `chk_user_role` CHECK ((`Role` in (_utf8mb4'Fleet Manager',_utf8mb4'Driver')))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'manager01','DEMO_HASH_REPLACE_LATER','Fleet Manager',1,'2026-12-05 09:10:47'),(2,'driver01','DEMO_HASH_REPLACE_LATER','Driver',1,'2026-12-05 09:10:47');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehicles`
--

DROP TABLE IF EXISTS `vehicles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vehicles` (
  `VehicleID` int NOT NULL AUTO_INCREMENT,
  `RegistrationNumber` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Make` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Model` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ManufactureYear` smallint DEFAULT NULL,
  `VehicleType` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `CurrentMileage` decimal(12,1) NOT NULL DEFAULT '0.0',
  `Status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Available',
  PRIMARY KEY (`VehicleID`),
  UNIQUE KEY `RegistrationNumber` (`RegistrationNumber`),
  CONSTRAINT `chk_vehicle_mileage` CHECK ((`CurrentMileage` >= 0)),
  CONSTRAINT `chk_vehicle_status` CHECK ((`Status` in (_utf8mb4'Available',_utf8mb4'Maintenance',_utf8mb4'Inactive')))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehicles`
--

LOCK TABLES `vehicles` WRITE;
/*!40000 ALTER TABLE `vehicles` DISABLE KEYS */;
INSERT INTO `vehicles` VALUES (1,'KDA123A','Toyota','Hilux',2022,'Pickup',12620.0,'Available');
/*!40000 ALTER TABLE `vehicles` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-13 10:27:40
