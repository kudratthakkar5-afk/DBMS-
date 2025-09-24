-- Select the database to use
USE Retail_Store;

-- Query 1: Find the total revenue generated in the last 30 days.
-- Corrected for MySQL syntax.
SELECT 
    SUM(TotalAmount) AS TotalRevenueLast30Days
FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

-- Query 2: List the top 5 most popular products based on the total quantity sold.
SELECT 
    I.ProductName,
    SUM(OD.Quantity) AS TotalQuantitySold
FROM OrderDetails AS OD
JOIN Inventory AS I ON OD.ProductID = I.ProductID
GROUP BY I.ProductName
ORDER BY TotalQuantitySold DESC
LIMIT 5;

-- Query 3: Find all clients who have not placed an order in the last 6 months.
-- Corrected for MySQL syntax.
SELECT 
    ClientID,
    FirstName,
    LastName
FROM Clients
WHERE ClientID NOT IN (
    SELECT ClientID
    FROM Orders
    WHERE OrderDate >= CURDATE() - INTERVAL 6 MONTH
);

-- Query 4: Get the total number of orders placed by each client.
SELECT 
    C.FirstName,
    C.LastName,
    COUNT(O.OrderID) AS NumberOfOrders
FROM Clients AS C
JOIN Orders AS O ON C.ClientID = O.ClientID
GROUP BY C.ClientID, C.FirstName, C.LastName
ORDER BY NumberOfOrders DESC;

-- Query 5: List all products that are currently out of stock.
SELECT 
    ProductID,
    ProductName
FROM Inventory
WHERE StockQuantity = 0;