CREATE DATABASE FoodDelivery;
USE FoodDelivery;
CREATE TABLE Customers(
	CustomerID int primary key,
    CustomerName varchar(50),
    City varchar(50),
    Phone varchar(15)
    );
    INSERT INTO Customers(CustomerID,CustomerName,City,Phone)
    VALUES
    (1,'Hanna','Calicut','9876543210'),
    (2,'Aisha','Kochi','9876543211'),
    (3,'Rahul','Calicut','9876543212'),
    (4,'Sara','Kannur','987654213'),
    (5,'Ali','Kochi','9876543214');
    SELECT * FROM Customers;
    ALTER TABLE Customers
	ADD Email VARCHAR(100);
    UPDATE Customers
	SET City = 'Kozhikode',
    CustomerName = 'Hanna'
	WHERE CustomerID = 1;
    SELECT *
	FROM Customers
	WHERE CustomerName LIKE '%a%';
    SELECT *
	FROM Customers
	ORDER BY CustomerName ASC;
    SELECT UPPER(CustomerName) AS CustomerName
	FROM Customers;
    CREATE TABLE Restaurants(
	RestaurantID int primary key,
    RestaurantName varchar(50),
    City varchar(50)
    );
    INSERT INTO Restaurants(RestaurantID,RestaurantName,City)
    VALUES
    (101,'Malabar Kitchen','Calicut'),
    (102,'Spice Hub','Kochi'),
    (103,'Food Corner','Kannur'),
    (104,'Arabian Taste','Calicut');
    SELECT * FROM Restaurants;
    CREATE TABLE Orderss(
	OrderID int primary key,
    CustomerID INT,
    RestaurantID INT,
    Amount decimal(10,2),
    OrderDate Date,
    PaymentMode VARCHAR(50)
    );
    INSERT INTO Orderss(OrderID,CustomerID,RestaurantID,Amount,OrderDate,PaymentMode)
    VALUES
    (1001,1,101,850,'2026-08-01','UPI'),
    (1002,2,102,1200,'2026-08-02','CARD'),
    (1003,1,104,650,'2026-08-03','UPI'),
    (1004,3,101,1500,'2026-08-04','CASH'),
    (1005,4,103,900,'2026-08-05','CARD'),
    (1006,5,102,450,'2026-08-06','UPI'),
    (1007,3,101,750,'2026-08-07','UPI'),
    (1008,1,101,1100,'2026-08-08','CARD');
    SELECT * FROM Orderss;
    SELECT 
		COUNT(OrderID) AS TotalOrders,
		SUM(Amount) AS TotalOrderAmount
		FROM Orderss;
  SELECT AVG(Amount) AS AverageOrderAmount
  FROM Orderss; 
  SELECT 
    MAX(Amount) AS HighestOrderAmount,
    MIN(Amount) AS LowestOrderAmount
FROM Orderss;
SELECT 
    CustomerID,
    SUM(Amount) AS TotalAmountSpent
FROM Orderss
GROUP BY CustomerID;
SELECT 
    CustomerID,
    SUM(Amount) AS TotalAmountSpent
FROM Orderss
GROUP BY CustomerID
HAVING SUM(Amount) > 1500;
SELECT 
    Customers.CustomerName,
    Orderss.Amount
FROM Customers
JOIN Orderss
ON Customers.CustomerID = Orderss.CustomerID;
SELECT
	 Customers.CustomerName,
     Restaurants.RestaurantName,
     Orderss.Amount,
     Orderss.PaymentMode
FROM Orderss
JOIN Customers
    ON Orderss.CustomerID = Customers.CustomerID
JOIN Restaurants
    ON Orderss.RestaurantID = Restaurants.RestaurantID;	                       
CREATE VIEW OrderDetails AS
SELECT
    Orderss.OrderID,
    Customers.CustomerName,
    Restaurants.RestaurantName,
    Orderss.Amount,
    Orderss.OrderDate
FROM Orderss
JOIN Customers
    ON Orderss.CustomerID = Customers.CustomerID
JOIN Restaurants
    ON Orderss.RestaurantID = Restaurants.RestaurantID;
SELECT * FROM OrderDetails;    

DELIMITER //

CREATE FUNCTION Calculate(Amount DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN Amount * 0.10;
END //

DELIMITER ;    
SELECT Calculate(1000) AS Discount;
DELIMITER //
CREATE PROCEDURE CUSTOMERORDER(


      