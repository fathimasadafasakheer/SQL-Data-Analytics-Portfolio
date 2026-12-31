CREATE DATABASE EXAM;
USE EXAM;
SHOW TABLES;
SELECT * FROM deliveryy;
SELECT * FROM deliveryy
WHERE OrderStatus = 'Delivered';
DESC deliveryy;
#2
SELECT CustomerName, Product, OrderAmount, OrderDate,city
FROM deliveryy
WHERE City = 'Kochi';
#3
SELECT *
FROM deliveryy
WHERE OrderAmount > 700;
#4
select *
From deliveryy
WHERE Product LIKE '%a%';
#5
Select *
FROM deliveryy
ORDER BY OrderAmount DESC;
#6
Select upper(CustomerName),City
From deliveryy;
#7
Select *
FROM deliveryy
WHERE OrderDate BETWEEN '2026-02-01' AND '2026-02-28';
#8
Select OrderID,Product,OrderAmount,
CASE
    WHEN OrderAmount >= 1000 THEN 'High Value'
    WHEN OrderAmount BETWEEN 500 AND 999 THEN 'Medium Value'
    ELSE 'Low Value'
END AS OrderSize
FROM deliveryy;
#9
SELECT
    COUNT(*) AS TotalOrders,
    SUM(Quantity) AS TotalQuantity,
    SUM(OrderAmount) AS TotalSales,
    AVG(OrderAmount) AS AverageOrderAmount,
    MAX(OrderAmount) AS HighestOrderAmount,
    MIN(OrderAmount) AS LowestOrderAmount
FROM deliveryy;
#10
SELECT City, SUM(OrderAmount) AS TotalSales
FROM deliveryy
GROUP BY City;
#11
SELECT Category, COUNT(*) AS NumberOfOrders
FROM deliveryy
GROUP BY Category
HAVING COUNT(*) > 2;
#12
SELECT PaymentMode, AVG(OrderAmount) AS AverageOrderAmount
FROM deliveryy
GROUP BY PaymentMode
ORDER BY AverageOrderAmount DESC;
#13
SELECT CustomerName, SUM(OrderAmount) AS TotalSpending
FROM deliveryy
GROUP BY CustomerName
HAVING SUM(OrderAmount) > 1000;
#14
SELECT Product,CustomerName,OrderAmount,OrderDate
FROM deliveryy
WHERE OrderAmount = (SELECT MAX(OrderAmount) FROM deliveryy);
#15
SELECT CustomerName, SUM(OrderAmount) AS TotalSpent
FROM deliveryy
GROUP BY CustomerName
HAVING SUM(OrderAmount) > (
SELECT AVG(TotalSpent)
FROM (SELECT SUM(OrderAmount) AS TotalSpent
FROM deliveryy
GROUP BY CustomerName
) AS CustomerTotals
);






