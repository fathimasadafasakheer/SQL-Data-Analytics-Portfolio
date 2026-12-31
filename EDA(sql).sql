#EDA IN SQL
CREATE DATABASE Sales_EDA;
use Sales_EDA;
CREATE TABLE Sales (
    OrderID INT,
    CustomerName VARCHAR(50),
    Gender VARCHAR(10),
    City VARCHAR(30),
    Product VARCHAR(30),
    Category VARCHAR(30),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    Discount DECIMAL(5,2),
    OrderDate DATE,
    PaymentMode VARCHAR(20)
);
INSERT INTO Sales
(OrderID, CustomerName, Gender, City, Product, Category,
 Quantity, UnitPrice, Discount, OrderDate, PaymentMode)
VALUES
(1001, 'Hanna', 'Female', 'Kozhikode', 'Laptop', 'Electronics', 1, 55000, 10, '2026-01-05', 'UPI'),

(1002, 'Aisha', 'Female', 'Kochi', 'Mobile', 'Electronics', 2, 25000, 5, '2026-01-08', 'Card'),

(1003, 'Rahul', 'Male', 'Kozhikode', 'Headphones', 'Electronics', 3, 2000, 0, '2026-01-10','Cash'),

(1004, 'John', 'Male', 'Kannur', 'Chair', 'Furniture', 4, 3500, 10, '2026-01-12', 'UPI'),

(1005, 'Sara', 'Female', 'Kochi', 'Table', 'Furniture', 1, 8000, 15, '2026-01-15', 'Card'),

(1006, 'Ali', 'Male', 'Kozhikode', 'Keyboard', 'Electronics', 2, 1500, 5, '2026-01-18', 'UPI'),

(1007, 'Meera', 'Female', 'Kannur', 'Mouse', 'Electronics', 3, 800, 0, '2026-01-20', 'Cash'),

(1008, 'Arjun', 'Male', 'Kochi', 'Laptop', 'Electronics', 1, 60000, 10, '2026-01-22', 'Card'),

(1009, 'Diya', 'Female', 'Kozhikode', 'Chair', 'Furniture', 2, 4000, 5, '2026-01-25', 'UPI'),

(1010, 'Nikhil', 'Male', 'Kannur', 'Mobile', 'Electronics', 1, 22000, 5, '2026-01-28', 'Card'),

(1011, 'Fathima', 'Female', 'Kochi', 'Table', 'Furniture', 2, 7500, 10, '2026-02-02', 'UPI'),

(1012, 'Adil', 'Male', 'Kozhikode', 'Headphones', 'Electronics', 2, 2500, 0, '2026-02-05', 'Cash'),

(1013, 'Anjali', 'Female', 'Kannur', 'Laptop', 'Electronics', 1, 58000, 10, '2026-02-08', 'Card'),

(1014, 'Riya', 'Female', 'Kochi', 'Mouse', 'Electronics', 5, 900, 5, '2026-02-10', 'UPI'),

(1015, 'Vishnu', 'Male', 'Kozhikode', 'Chair', 'Furniture', NULL, 3500, 10, '2026-02-12', 'Cash'),

(1016, 'Priya', 'Female', 'Kannur', 'Mobile', 'Electronics', 2, NULL, 5, '2026-02-15', 'Card'),

(1017, 'Sameer', 'Male', 'Kochi', 'Table', 'Furniture', 1, 8500, NULL, '2026-02-18', 'UPI'),

(1018, 'Sneha', 'Female', 'Kozhikode', 'Keyboard', 'Electronics', 2, 1600, 5, NULL, 'Cash'),

(1019, 'Amal', 'Male', 'Kannur', 'Laptop', 'Electronics', 1, 57000, 10, '2026-02-22', NULL),

(1020, 'Neha', 'Female', 'Kochi', 'Chair', 'Furniture', 2, 4200, 5, '2026-02-25', 'Card');
select * from Sales limit 10;
select * from Sales;
describe Sales; 
select COUNT(*) AS TotalOrders
From Sales;
select COUNT(*)
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA="Sales_EDA"
AND TABLE_NAME="Sales";#to get count of columns
SELECT DISTINCT City
From Sales;
SELECT DISTINCT Product
From Sales;
SELECT distinct PaymentMode#the question will be to find the payment modes in company there will be no saying like use disticnt
From Sales;
SELECT COUNT(*) AS Missing_Quantity
FROM Sales
WHERE Quantity IS NULL;
SELECT COUNT(*) AS Missing_Unitprice
FROM Sales
WHERE UnitPrice IS NULL;
SELECT
	SUM(Quantity IS NULL) AS MissingQuantity,
	SUM(UnitPrice IS NULL) AS MissingUnitPrice,
	SUM(Discount IS NULL) AS MissingDiscount,
	SUM(OrderDate IS NULL) AS MissingOrderDate,
	SUM(PaymentMode IS NULL) AS MissingPaymentMode
FROM Sales;
SELECT OrderID,COUNT(*) AS COUNT
FROM Sales
Group BY OrderID
HAVING COUNT(*) > 1;
SELECT MIN(Quantity) AS MinimumQuantity
FROM Sales;
SELECT MAX(Quantity) AS MaximumQuantity
FROM Sales;
SELECT AVG(Quantity) AS AverageQuantity
FROM Sales;
SELECT SUM(Quantity) AS TotalQuantity
FROM Sales;
SELECT COUNT(Quantity) AS TotalOrders
FROM Sales;
SELECT
	Category,
    Count(*) AS TotalOrders
FROM Sales
GROUP BY Category;    
SELECT
	City,
    Count(*) AS TotalOrders
FROM Sales
GROUP BY City;    
SELECT 
	Category,
    AVG(Quantity*UnitPrice) AS AverageSales
FROM Sales
GROUP BY Category;
SELECT 
	City,
    SUM(Quantity*UnitPrice) AS TotalSales
FROM Sales
GROUP BY City
ORDER BY TotalSales DESC;
SELECT 
	OrderID,
    Product,
    Quantity,
    UnitPrice,
    Quantity * UnitPrice AS SalesAmount
FROM Sales;
SELECT 
	SUM(Quantity * UnitPrice)AS TotalSales
FROM Sales;
SELECT 
	AVG(Quantity * UnitPrice)AS AverageOrderValue
FROM Sales;
SELECT
	Category,
    Count(*) AS ToralOrders
FROM Sales
GROUP BY Category;
SELECT
	City,
    Count(*) AS ToralOrders
FROM Sales
GROUP BY City;
SELECT
	PaymentMode,
    Count(*) AS ToralOrders
FROM Sales
GROUP BY PaymentMode;
SELECT
	Category,
    SUM(Quantity*UnitPrice) AS TotalSales
FROM Sales
GROUP BY Category;
SELECT
	Category,
    AVG(Quantity*UnitPrice) AS AverageSales
FROM Sales
GROUP BY Category;
-- FILTERATION IN EDA(WHERE)
SELECT *
	FROM Sales
    WHERE Quantity * UnitPrice > 50000;
SELECT *
	FROM Sales
    WHERE Category = 'Electronics';
SELECT *
	FROM Sales
    WHERE City = 'Kozhikode';
SELECT *
	FROM Sales
    WHERE Category = 'Electronics'
    AND Quantity * UnitPrice > 20000;
SELECT
	City,
    SUM(Quantity * UnitPrice) AS TotalSales
FROM Sales 
GROUP BY City
Having SUM(Quantity * Unitprice)> 50000; -- HAVING IS USED AFTER GROUPBY
-- ORDER BY column ASC   → Lowest → Highest
-- ORDER BY column DESC  → Highest → Lowest
-- SORTING 
SELECT
	OrderID,
    CustomerName,
    Quantity*UnitPrice AS SalesAmount
FROM Sales
ORDER BY SalesAmount DESC;
SELECT
	OrderID,
    CustomerName,
    Quantity*UnitPrice AS SalesAmount
FROM Sales
ORDER BY SalesAmount DESC
LIMIT 5;
-- DATE ANALYSIS
SELECT 
	YEAR(OrderDate) AS Year,
    COUNT(*) AS TotalOrders
FROM Sales
GROUP BY YEAR(OrderDate);
SELECT 
	MONTH(OrderDate) AS Month,
    COUNT(*) AS TotalOrders
FROM Sales
GROUP BY MONTH(OrderDate);
SELECT
	MONTH(OrderDate) AS Month,
    SUM(Quantity * UnitPrice) AS TotalSales
FROM Sales 
GROUP BY  Month (OrderDate);
SELECT
	YEAR(OrderDate) AS YEAR,
    AVG(Quantity * UnitPrice) AS TotalSales
FROM Sales 
GROUP BY  YEAR (OrderDate);
-- CHECKING INVALID OR UNUSUAL VALUES
SELECT * 
FROM Sales
WHERE UnitPrice<0;
SELECT * 
FROM Sales
WHERE Discount<0
OR Discount>100;-- THESE ARE CALLED DATA QUALITY CHECK
SELECT
	Gender,
    Count(*) AS TotalCustomers
FROM Sales
GROUP BY Gender;
SELECT
	Gender,
     SUM(Quantity * UnitPrice) AS TotalSales
FROM Sales
GROUP BY Gender;
SELECT
	Product,
    COUNT(*) AS TotalOrders,
    SUM(Quantity) AS TotalQuantity,
    SUM(Quantity * UnitPrice) AS TotalSales
FROM Sales
GROUP BY Product
ORDER BY TotalSales DESC;
-- WHICH CITY GENERATED HIGHEST SALE FOR ELECTRONICS
SELECT
	City,
	SUM(Quantity * UnitPrice) AS HighestSale
FROM Sales 
WHERE Category='Electronics'
GROUP BY City
ORDER BY HighestSale;
