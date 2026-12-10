-- Create a new table for electronics
CREATE TABLE Electronics(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL,
    Category TEXT,
    Price REAL,
    InStock INTEGER
);

-- Insert a new product
INSERT INTO Electronics (Name, Category, Price, InStock)
VALUES('MacBook Pro', 'Ноутбуки', 1999.99, 1);

-- Select all products
SELECT * FROM Electronics;

-- Select only two columns
SELECT Name, Price FROM Electronics;

-- Select only with price more than 1500
SELECT * FROM Electronics
WHERE Price > 1500;

-- Add five new items
INSERT INTO Electronics (Name, Category, Price, InStock)
VALUES
    ('Samsung Galaxy S24', 'Смартфони', 899.00, 1),
    ('Dell XPS 13', 'Ноутбуки', 1299.50, 1),
    ('AirPods Pro', 'Аксесуари', 249.00, 0),
    ('Logitech MX Master 3', 'Аксесуари', 99.99, 1),
    ('iPad Air', 'Планшети', 599.00, 1);

-- Order by descending
SELECT * FROM Electronics
ORDER BY Price DESC;

-- Count the total number of electronics
SELECT COUNT(*) FROM Electronics;

-- Count the total price of electronics
SELECT SUM(Price) FROM Electronics;

-- Count the average price of electronics
SELECT AVG(Price) FROM Electronics;

-- Find the most cheap item in electronics
SELECT MIN(Price) FROM Electronics;

-- Find the most expensive item in electronics
SELECT MAX(Price) FROM Electronics;

-- Count an amount of items in each category
SELECT Category, COUNT(*) FROM Electronics
GROUP BY Category;

-- Count a total and average price and find the most expensive and the most cheap item in each category
SELECT Category, SUM(Price), AVG(Price), MAX(Price), MIN(Price) FROM Electronics
GROUP BY Category;

-- Create a new table 
CREATE TABLE Orders(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    CustomerName TEXT NOT NULL,
    ElectronicsId INTEGER,
    Quantity INTEGER
);

-- Fill the new table 
INSERT INTO Orders(CustomerName, ElectronicsId, Quantity)
VALUES
    ('Іван', 1, 1),
    ('Марія', 3, 2),
    ('Олег', 2, 1);

-- Show the customer name, his order and count the total price of the order
SELECT Orders.CustomerName, Electronics.Name, Electronics.Price * Orders.Quantity
FROM Orders
JOIN Electronics ON Orders.ElectronicsId = Electronics.Id;

-- Add in Orders the product with the wrong Id
INSERT INTO Orders(CustomerName, ElectronicsId, Quantity)
VALUES ('Roberto', 99, 1);

-- Use the LEFT JOIN to see the product with the wrong Id in the table
SELECT Orders.CustomerName, Electronics.Name
FROM Orders
LEFT JOIN Electronics ON Orders.ElectronicsId = Electronics.Id;

-- Use the RIGHT JOIN to show the whole list of the products even those that are not ordered
SELECT Orders.CustomerName, Electronics.Name
FROM Orders
RIGHT JOIN Electronics ON Orders.ElectronicsId = Electronics.Id;

-- Show the name and price from Electronics, but rename the columns and count the total price 
SELECT Electronics.Name AS ProductName, Electronics.Price AS ProductPrice, Electronics.Price * Orders.Quantity AS TotalPrice
FROM Electronics
JOIN Orders ON Electronics.Id = Orders.ElectronicsId;

-- Rename your table and show the name and price from Electronics AS e
SELECT e.Name AS ProductName, e.Price AS ProductPrice
FROM Electronics AS e;

-- Change the Price of "Logitech MX Master 3" to 120.00
UPDATE Electronics
SET Price = 120.00
WHERE Id = 5;

-- Remove Roberto from Orders
DELETE FROM Orders
WHERE CustomerName = 'Roberto';

-- Find in Electronics all products that start with 'S'
SELECT * FROM Electronics
WHERE Name LIKE 'S%';

-- Find in Electronics all products that contain 'Galaxy'
SELECT * FROM Electronics
WHERE Name LIKE '%galaxy%';

-- Find in Electronics all products that end with 'o'
SELECT * FROM Electronics
WHERE Name LIKE '%o';\

-- Practie FOREIGN KEY
CREATE TABLE Suppliers(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL,
    ElectronicsId INTEGER,
    FOREIGN KEY (ElectronicsId) REFERENCES Electronics(Id)
);

-- Create the new table TestTable
CREATE TABLE TestTable(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL
);

-- Add the new column using ALTER TABLE
ALTER TABLE TestTable ADD COLUMN Price REAL;

-- Rename the column using ALTER TABLE
ALTER TABLE TestTable RENAME COLUMN Name TO ProductName;

-- Delete the column using ALTER TABLE
ALTER TABLE TestTable DROP COLUMN Price;

-- Create the new table Users with UNIQUE
CREATE TABLE Users(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Email TEXT NOT NULL UNIQUE,
    Username TEXT UNIQUE
);

INSERT INTO Users(Email, Username)
VALUES
    ('ivan@example.com', 'ivan123'),
    ('maria@example.com', 'maria456');

-- Create an error because of the UNIQUE Email
INSERT INTO Users(Email, Username)
VALUES
    ('ivan@example.com', 'newuser');

-- Create the new table TestDefault for testing the DEFAULT
CREATE TABLE TestDefault(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL,
    Status TEXT DEFAULT 'Active'
);

-- For DEFAULT 'Active'
INSERT INTO TestDefault(Name)
VALUES
    ('Ivan'),
    ('Maria');

-- For 'Inactive'
INSERT INTO TestDefault(Name, Status)
VALUES ('Petro', 'Inactive');

-- For NULL
INSERT INTO TestDefault(Name, Status)
VALUES ('Oleksiy', NULL);

-- Create the new table Employees for testing the CHECK
CREATE TABLE Employees(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Name TEXT NOT NULL,
    Age INTEGER CHECK (Age >= 18),
    Salary REAL CHECK (Salary > 0)
);

-- Insert the correct data
INSERT INTO Employees(Name, Age, Salary)
VALUES
    ('Ivan', 25, 5000),
    ('Maria', 30, 6000); 

-- Insert the wrong data
INSERT INTO Employees(Name, Age, Salary)
VALUES ('Oleh', 16, 4000);

-- Practice Subqueries. Get the gadgets that have the Price higher, than the Average Price
SELECT Name, Price
FROM Electronics
WHERE Price > (SELECT AVG(Price) FROM Electronics);

-- Show the name and price of the most expensive product in Electronics
SELECT Name, Price
FROM Electronics
WHERE Price = (SELECT MAX(Price) FROM Electronics);

-- Show the name and price of the products that are more expensive than average price of products in category 'Аксесуари'
SELECT Name, Price
FROM Electronics
WHERE Price > (SELECT AVG(Price) FROM Electronics WHERE Category = 'Аксесуари');

-- Practice CASE
SELECT Name, Price,
    CASE
        WHEN Price >= 1000 THEN 'Expensive'
        WHEN Price > 500 THEN 'Medium'
        ELSE 'Cheap'
    END AS PriceCategory
FROM Electronics;

-- Practive Transaction and create the table Accounts and insert the data
CREATE TABLE Accounts(
    Id INTEGER PRIMARY KEY AUTOINCREMENT,
    Owner TEXT NOT NULL,
    Balance REAL DEFAULT 0
);

INSERT INTO Accounts(Owner, Balance)
VALUES
    ('Ivan', 1000.00),
    ('Maria', 500.00);

-- Start transaction
BEGIN TRANSACTION;

-- Transfer 100 from Ivan to Maria
UPDATE Accounts SET Balance = Balance - 100 WHERE Owner = 'Ivan';
UPDATE Accounts SET Balance = Balance + 100 WHERE Owner = 'Maria';

-- Check intermediate result
SELECT * FROM Accounts;

-- If everything is OK, save changes
COMMIT;

-- If something went wrong, undo all changes
ROLLBACK;

-- CREATE INDEX
CREATE INDEX idx_category ON Electronics(Category);

-- Test VIEW ExpensiveElectronics for gadgets in Electronics that are more expensive than 1000
CREATE VIEW ExpensiveElectronics AS
SELECT Name, Price
FROM Electronics
WHERE Price > 1000;