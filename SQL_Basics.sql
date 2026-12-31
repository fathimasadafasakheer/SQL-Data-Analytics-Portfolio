CREATE DATABASE vehicalCare;
USE vehicalCare;
CREATE TABLE Customers(
	CustomerID INT,
	CustomerName VARCHAR(50),
	City VARCHAR(50),
	Email VARCHAR(50),
	RegisterationDate DATE
);
CREATE TABLE Vehicles(
	VehicleID INT,
	CustomerID INT,
	VehicleNumber VARCHAR(50),
	Brand VARCHAR(50),
	Model VARCHAR(50),
	FuelType VARCHAR(50),
	PurchaseYear YEAR
);
CREATE TABLE ServiceCenters (
    CenterID INT PRIMARY KEY,
    CenterName VARCHAR(50),
    City VARCHAR(50),
    Rating DOUBLE
);
CREATE TABLE Appointmentss(
    AppointmentID INT PRIMARY KEY,
    VehicleID INT,
    CenterID INT,
    ServiceDate DATE,
    ServiceType VARCHAR(50),
    ServiceCost DOUBLE
);
INSERT INTO Customers
(CustomerID,CustomerName,City,Email,RegisterationDate)
VALUES
(1, 'Arun Kumar', 'Kochi', 'arun@gmail.com', '2025-01-10'),
(2, 'Rahul Raj', 'Kannur', 'rahul@gmail.com', '2025-01-15'),
(3, 'Anjali Menon', 'Kozhikode', 'anjali@gmail.com', '2025-02-05'),
(4, 'Fathima Ali', 'Malappuram', 'fathima@gmail.com', '2025-02-12'),
(5, 'Akhil Das', 'Thrissur', 'akhil@gmail.com', '2025-03-01'),
(6, 'Neha Thomas', 'Kollam', 'neha@gmail.com', '2025-03-10'),
(7, 'Vishnu S', 'Trivandrum', 'vishnu@gmail.com', '2025-03-20'),
(8, 'Meera Nair', 'Alappuzha', 'meera@gmail.com', '2025-04-05');
SELECT * FROM Customers;
INSERT INTO Vehicles
(VehicleID, CustomerID, VehicleNumber, Brand, Model, FuelType, PurchaseYear)
VALUES
(1, 1, 'KL07AB1234', 'Toyota', 'Glanza', 'Petrol', 2021),
(2, 1, 'KL07CD5678', 'Honda', 'City', 'Petrol', 2020),
(3, 2, 'KL13EF2345', 'Hyundai', 'Creta', 'Diesel', 2022),
(4, 3, 'KL11GH6789', 'Maruti', 'Swift', 'Petrol', 2019),
(5, 4, 'KL10IJ3456', 'Tata', 'Nexon', 'Electric', 2023),
(6, 5, 'KL08KL7890', 'Kia', 'Seltos', 'Diesel', 2021),
(7, 6, 'KL02MN4567', 'Honda', 'Amaze', 'Petrol', 2018),
(8, 7, 'KL01OP8901', 'Mahindra', 'XUV700', 'Diesel', 2022),
(9, 8, 'KL04QR1234', 'Tata', 'Punch', 'Electric', 2024),
(10, 3, 'KL11ST5678', 'Hyundai', 'i20', 'Petrol', 2020);
SELECT * FROM Vehicles;
INSERT INTO ServiceCenters
(CenterID, CenterName, City, Rating)
VALUES
(1, 'AutoCare Kochi', 'Kochi', 4.5),
(2, 'QuickFix Kannur', 'Kannur', 4.2),
(3, 'Prime Motors Kozhikode', 'Kozhikode', 4.7),
(4, 'DriveCare Thrissur', 'Thrissur', 4.3);
SELECT * FROM ServiceCenters;
INSERT INTO Appointmentss
(AppointmentID, VehicleID, CenterID, ServiceDate, ServiceType, ServiceCost)
VALUES
(1, 1, 1, '2026-01-10', 'Oil Change', 2500),
(2, 2, 1, '2026-01-15', 'General Service', 4500),
(3, 3, 2, '2026-01-20', 'Brake Service', 3500),
(4, 4, 3, '2026-02-05', 'Oil Change', 2200),
(5, 5, 3, '2026-02-10', 'Battery Check', 1800),
(6, 6, 4, '2026-02-15', 'General Service', 5000),
(7, 7, 1, '2026-02-20', 'AC Service', 3000),
(8, 8, 2, '2026-03-01', 'Engine Check', 6500),
(9, 9, 4, '2026-03-05', 'Battery Service', 4000),
(10, 10, 3, '2026-03-10', 'Oil Change', 2500),
(11, 1, 1, '2026-03-15', 'Brake Service', 3200),
(12, 3, 2, '2026-03-20', 'General Service', 4800),
(13, 5, 3, '2026-04-01', 'AC Service', 3500),
(14, 7, 4, '2026-04-05', 'Engine Check', 6000),
(15, 9, 1, '2026-04-10', 'General Service', 5200);
SELECT * FROM Appointmentss;