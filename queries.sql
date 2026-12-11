
-- =====================================
-- MODULE 5: CUSTOMER ORDER TRACKING
-- Database: DemoProjectDB
-- =====================================

-- 1. Create Database
CREATE DATABASE DemoProjectDB;
GO

USE DemoProjectDB;
GO

-- 2. Create Customers Table
CREATE TABLE Customers
(
    CustomerId INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL
);
GO

-- 3. Insert Customer Records
INSERT INTO Customers (CustomerId, CustomerName, City)
VALUES
(1, 'Arjun', 'Salem'),
(2, 'Priya', 'Erode'),
(3, 'Karthik', 'Salem'),
(4, 'Divya', 'Rasipuram');
GO

-- 4. Create Orders Table
CREATE TABLE Orders
(
    OrderId INT PRIMARY KEY,
    CustomerId INT NOT NULL,
    OrderDate DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (CustomerId)
    REFERENCES Customers(CustomerId)
);
GO

-- 5. Insert Order Records
INSERT INTO Orders (OrderId, CustomerId, OrderDate, Amount)
VALUES
(101, 1, '2026-11-10', 2500.00),
(102, 1, '2026-11-15', 1200.00),
(103, 2, '2026-11-18', 4500.00),
(104, 4, '2026-12-01', 800.00);
GO

-- 6. INNER JOIN: Display matching customer orders
SELECT
    Customers.CustomerId,
    Customers.CustomerName,
    Orders.OrderId,
    Orders.OrderDate,
    Orders.Amount
FROM Customers
INNER JOIN Orders
ON Customers.CustomerId = Orders.CustomerId;
GO

-- 7. LEFT JOIN: Display all customers
SELECT
    Customers.CustomerId,
    Customers.CustomerName,
    Customers.City,
    Orders.OrderId,
    Orders.Amount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerId = Orders.CustomerId;
GO

-- 8. GROUP BY: Customer-wise spending summary
SELECT
    Customers.CustomerId,
    Customers.CustomerName,
    COALESCE(SUM(Orders.Amount), 0) AS TotalSpending
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerId = Orders.CustomerId
GROUP BY
    Customers.CustomerId,
    Customers.CustomerName;
GO
