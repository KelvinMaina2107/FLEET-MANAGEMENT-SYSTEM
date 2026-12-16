# FLEET MANAGEMENT SYSTEM

**Group:** 23| **Class:** IT 2.2 

## Members

| Name | Registration Number | GitHub Username | Main Work Done |
|---|---|---|---|
| Member 1: Kelvin Kamau Maina| C025-01-0859/2025| KelvinMaina2107|To be updated|
| Member 2: Marion Njeri Kamau| C025-01-0864/2025| marion-kamau| To be updated|
| Member 3: Nyambura Jane Wanjiru| C025-01-0797/2025| Nyamburajane1912|To be updated|

## What the System Does

The Fleet Management System is a desktop application developed using VB.NET Windows Forms and MySQL to help organizations manage their fleet operations efficiently. It provides features for managing vehicles, drivers, trips, fuel records and vehicle servicing, while allowing authorized users to monitor fleet activities and access relevant reports.

## Roles

- **Fleet Manager:** Manages vehicles and driver records, assigns vehicles and drivers to trips, records fuel consumption, monitors vehicle servicing requirements and generates fleet reports.

- **Driver:** Views assigned trip information, including destination and trip status, and accesses relevant trip details.

## Features Done

- [ ] Splash screen with database connection check
- [ ] Login authentication
- [ ] Role-based access for Fleet Manager and Driver
- [ ] Fleet Manager dashboard
- [ ] Driver dashboard
- [ ] Vehicle Management – Register, view, update and delete vehicle records
- [ ] Driver Management – Register, view, update and delete driver records
- [ ] Trip Management – Assign drivers and vehicles, record trip details and update trip status
- [ ] Fuel Management – Record fuel consumption, quantity, price and total fuel cost
- [ ] Service Due Monitoring – Record servicing details and monitor upcoming services
- [ ] Search and filter records
- [ ] Input validation and error handling
- [ ] Reports – Generate and view fleet management reports
- [ ] Logout functionality

## How to Run
1. Install and download Visual Studio with the .NET desktop development workload.
2. Install MySQL server and MySQL Workbench.
3. Clone or download the project from the shared GitHub repository.
4. Open MySQL Workbench and create or import the `FleetManagementDB` database using the SQL files in the `/database` folder.
5. Ensure that the required database tables and relationships have been created.
6. The application uses .env file to store database connection settings.
	- Open the project folder containing FleetManagementSystem.vbproj
	- Create a text file named .env in that cloned folder.
		- Add the following configuratiob:
			- DB_SERVER = localhost
			- DB_PORT = 3306
			- DB_NAME = FleetManagementDB
			- DB_USER = your_database_username
			- DB_PASSWORD = your_database_password
	- Replace your_database_username and your_database_password with your local MySQL password and name.

6. Configure the local database connection string in `App.config` using your MySQL database credentials.
7. Open the Fleet Management System solution file (`.sln`) in Visual Studio.
8. Restore or install the required NuGet packages, including MySqlConnector, if necessary.
9. Build the solution to check for errors.
10. Press **F5** or click **Start** in Visual Studio to run the application.
11. Log in using the appropriate account credentials and role.

## Database Files

The `/database` folder contains the SQL scripts required to create, populate and verify the Fleet Management System database.

## Screenshots

Application screenshots will be available in the `/screenshots` folder.

The screenshots demonstrate the system interfaces and implemented functionality, including:

- Splash Screen
- Login Form
- Fleet Manager Dashboard
- Driver Dashboard
- Vehicle Management
- Driver Management
- Trip Management
- Fuel Management
- Service Due Monitoring
- Reports

## Version Control
The project is developed collaboratively by three members using Git and Github.

Each group member  works on a separate development branch and submits completed work through pull requests 
for review and intergration into the main branch.
## Project Status

**Status:** Under Development

