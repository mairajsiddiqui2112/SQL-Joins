-- SQL Joins Assessment - Database Creation Script
-- Create tables using MySQL Workbench

-- Step 1: Create the database
CREATE DATABASE IF NOT EXISTS SQLJoinsDB;

-- Step 2: Use the database
USE SQLJoinsDB;


-- Table 1: Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(100)
);

-- Insert data into Customers table
INSERT INTO Customers (CustomerID, CustomerName, City) VALUES
(1, 'John Smith', 'New York'),
(2, 'Mary Johnson', 'Chicago'),
(3, 'Peter Adams', 'Los Angeles'),
(4, 'Nancy Miller', 'Houston'),
(5, 'Robert White', 'Miami');

-- Table 2: Orders
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Insert data into Orders table
-- Note: OrderID 105 has CustomerID 6 which doesn't exist (for testing purposes)
-- Temporarily disable foreign key checks to allow this insert
SET FOREIGN_KEY_CHECKS = 0;

INSERT INTO Orders (OrderID, CustomerID, OrderDate, Amount) VALUES
(101, 1, '2024-10-01', 250.00),
(102, 2, '2024-10-05', 300.00),
(103, 1, '2024-10-07', 150.00),
(104, 3, '2024-10-10', 450.00),
(105, 6, '2024-10-12', 400.00);

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- Table 3: Payments
CREATE TABLE Payments (
    PaymentID VARCHAR(10) PRIMARY KEY,
    CustomerID INT,
    PaymentDate DATE,
    Amount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Insert data into Payments table
INSERT INTO Payments (PaymentID, CustomerID, PaymentDate, Amount) VALUES
('P001', 1, '2024-10-02', 250.00),
('P002', 2, '2024-10-06', 300.00),
('P003', 3, '2024-10-11', 450.00),
('P004', 4, '2024-10-15', 200.00);


-- Table 4: Employees
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    ManagerID INT NULL
);

-- Insert data into Employees table
INSERT INTO Employees (EmployeeID, EmployeeName, ManagerID) VALUES
(1, 'Alex Green', NULL),
(2, 'Brian Lee', 1),
(3, 'Carol Ray', 1),
(4, 'David Kim', 2),
(5, 'Eva Smith', 2);

-- Verification queries
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM Employees;

-- SQL Joins Assessment - Query Solutions

-- Question 1: Retrieve all customers who have placed at least one order
SELECT DISTINCT c.CustomerID, c.CustomerName, c.City
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;

-- Question 2: Retrieve all customers and their orders, including customers who have not placed any orders
SELECT c.CustomerID, c.CustomerName, c.City, 
       o.OrderID, o.OrderDate, o.Amount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;


-- Question 3: Retrieve all orders and their corresponding customers, including orders placed by unknown customers
SELECT o.OrderID, o.CustomerID, o.OrderDate, o.Amount,
       c.CustomerName, c.City
FROM Orders o
LEFT JOIN Customers c ON o.CustomerID = c.CustomerID;


-- Question 4: Display all customers and orders, whether matched or not
-- MySQL doesn't support FULL OUTER JOIN directly, so we use UNION
SELECT c.CustomerID, c.CustomerName, c.City, 
       o.OrderID, o.OrderDate, o.Amount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.CustomerName, c.City, 
       o.OrderID, o.OrderDate, o.Amount
FROM Orders o
LEFT JOIN Customers c ON o.CustomerID = c.CustomerID;


-- Question 5: Find customers who have not placed any orders
SELECT c.CustomerID, c.CustomerName, c.City
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;


-- Question 6: Retrieve customers who made payments but did not place any orders
SELECT c.CustomerID, c.CustomerName, c.City
FROM Customers c
INNER JOIN Payments p ON c.CustomerID = p.CustomerID
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;


-- Question 7: Generate a list of all possible combinations between Customers and Orders (CROSS JOIN)
SELECT c.CustomerID, c.CustomerName, c.City,
       o.OrderID, o.OrderDate, o.Amount
FROM Customers c
CROSS JOIN Orders o;


-- Question 8: Show all customers along with order and payment amounts in one table
SELECT c.CustomerID, c.CustomerName, c.City,
       o.OrderID, o.OrderDate AS OrderDate, o.Amount AS OrderAmount,
       p.PaymentID, p.PaymentDate, p.Amount AS PaymentAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
LEFT JOIN Payments p ON c.CustomerID = p.CustomerID;


-- Question 9: Retrieve all customers who have both placed orders and made payments
SELECT DISTINCT c.CustomerID, c.CustomerName, c.City
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN Payments p ON c.CustomerID = p.CustomerID;



