use vehicalcare;
SELECT * FROM vehicalcare.`exam 123`;
SELECT *
FROM `exam 123`
WHERE OrderStatus = 'Delivered';
SELECT CustomerName, Product, OrderAmount, OrderDate
FROM `exam 123`
WHERE City = 'Kochi';
SELECT *
FROM `exam 123`
WHERE OrderAmount > 700;
SELECT *
FROM `exam 123`
WHERE Product LIKE '%a%';
SELECT *
FROM `exam 123`
ORDER BY OrderAmount DESC;
SELECT UPPER(CustomerName) AS CustomerName, City
FROM `exam 123`;
SELECT *
FROM `exam 123`
WHERE OrderDate >= '2026-02-01'
  AND OrderDate < '2026-03-01';
SELECT OrderID, Product, OrderAmount,
       CASE
           WHEN OrderAmount >= 1000 THEN 'High Value'
           WHEN OrderAmount BETWEEN 500 AND 999 THEN 'Medium Value'
           ELSE 'Low Value'
       END AS OrderSize
FROM `exam 123`;
SELECT
    COUNT(OrderID) AS TotalOrders,
    SUM(Quantity) AS TotalQuantitySold,
    SUM(OrderAmount) AS TotalSalesAmount,
    AVG(OrderAmount) AS AverageOrderAmount,
    MAX(OrderAmount) AS HighestOrderAmount,
    MIN(OrderAmount) AS LowestOrderAmount
FROM `exam 123`;
SELECT City,
       SUM(OrderAmount) AS TotalSalesAmount
FROM `exam 123`
GROUP BY City;
SELECT Category,
       COUNT(OrderID) AS NumberOfOrders
FROM `exam 123`
GROUP BY Category
HAVING COUNT(OrderID) > 2;
SELECT PaymentMode,
       AVG(OrderAmount) AS AverageOrderAmount
FROM `exam 123`
GROUP BY PaymentMode
ORDER BY AverageOrderAmount DESC;
SELECT CustomerName,
       SUM(OrderAmount) AS TotalSpending
FROM `exam 123`
GROUP BY CustomerName
HAVING SUM(OrderAmount) > 1000;
SELECT MAX(OrderAmount)
FROM `exam 123`;
SELECT Product, CustomerName, OrderAmount, OrderDate
FROM `exam 123`
WHERE OrderAmount = (
    SELECT MAX(OrderAmount)
    FROM `exam 123`
);
SELECT CustomerName,
       SUM(OrderAmount) AS TotalSpending
FROM `exam 123`
GROUP BY CustomerName
HAVING SUM(OrderAmount) > (
    SELECT AVG(TotalSpending)
    FROM (
        SELECT CustomerName,SUM(OrderAmount) AS TotalSpending
	FROM `exam 123`
        GROUP BY CustomerName
    ) AS CustomerSpending
);
SELECT
    city,
    SUM(amount) AS total_sales
FROM orders
GROUP BY city
HAVING SUM(amount) > 50000
ORDER BY total_sales DESC;


