create database Retail_Store;
USE Retail_Store;

-- Section 1: Create Tables
-- Clients table
CREATE TABLE Clients (
    ClientID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    Phone VARCHAR(20)
);


CREATE TABLE Inventory (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10, 2) NOT NULL,
    StockQuantity INT NOT NULL
);

-- Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    ClientID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (ClientID) REFERENCES Clients(ClientID)
);

-- OrderDetails (Junction table)
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    PriceAtTimeOfSale DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Inventory(ProductID)
);

-- Section 2: Insert Sample Data
INSERT INTO Clients (ClientID, FirstName, LastName, Email) VALUES
(1, 'Alice', 'Johnson', 'alice.j@email.com'),
(2, 'Bob', 'Williams', 'bob.w@email.com'),
(3, 'Charlie', 'Brown', 'charlie.b@email.com'),
(4, 'Diana', 'Miller', 'diana.m@email.com');

INSERT INTO Inventory (ProductID, ProductName, Category, Price, StockQuantity) VALUES
(101, 'Laptop', 'Electronics', 1200.00, 50),
(102, 'Keyboard', 'Electronics', 75.00, 150),
(103, 'T-Shirt', 'Apparel', 25.00, 200),
(104, 'Jeans', 'Apparel', 50.00, 75),
(105, 'Coffee Maker', 'Home Goods', 100.00, 100),
(106, 'Book: SQL for Dummies', 'Books', 30.00, 0),
(107, 'Smart Watch', 'Electronics', 350.00, 25);

INSERT INTO Orders (OrderID, ClientID, OrderDate, TotalAmount) VALUES
(1001, 1, '2025-08-28', 1275.00),
(1002, 2, '2025-08-25', 100.00),
(1003, 3, '2025-03-10', 50.00),
(1004, 1, '2025-08-27', 350.00),
(1005, 4, '2025-08-29', 25.00);

INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, PriceAtTimeOfSale) VALUES
(1, 1001, 101, 1, 1200.00),
(2, 1001, 102, 1, 75.00),
(3, 1002, 105, 1, 100.00),
(4, 1003, 104, 1, 50.00),
(5, 1004, 107, 1, 350.00),
(6, 1005, 103, 1, 25.00);

SELECT
    B.Title,
    B.Status,
    M.FirstName,
    M.LastName
FROM Books AS B
JOIN BorrowingRecords AS BR ON B.BookID = BR.BookID
JOIN Members AS M ON BR.MemberID = M.MemberID
WHERE B.Status = 'Borrowed' AND BR.ReturnDate IS NULL;


SELECT
    B.Title,
    B.PublishedYear,
    B.Status
FROM Books AS B
JOIN Authors AS A ON B.AuthorID = A.AuthorID
WHERE A.FirstName = 'J.K.' AND A.LastName = 'Rowling';


SELECT
    B.Title,
    BR.BorrowDate,
    BR.ReturnDate
FROM BorrowingRecords AS BR
JOIN Books AS B ON BR.BookID = B.BookID
JOIN Members AS M ON BR.MemberID = M.MemberID
WHERE M.FirstName = 'Alice' AND M.LastName = 'Smith';

SELECT
    Title,
    Status
FROM Books
WHERE BookID NOT IN (SELECT BookID FROM BorrowingRecords);

SELECT
    B.Title,
    COUNT(BR.RecordID) AS BorrowCount
FROM Books AS B
JOIN BorrowingRecords AS BR ON B.BookID = BR.BookID
GROUP BY B.BookID, B.Title
ORDER BY BorrowCount DESC;