
-- STEP 1: CREATE OLTP DATABASE

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'Retail_OLTP')
BEGIN
    ALTER DATABASE Retail_OLTP SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Retail_OLTP;
END
GO

CREATE DATABASE Retail_OLTP;
GO

USE Retail_OLTP;
GO

-- =====================================================
-- STEP 2: CREATE OLTP TABLES
-- =====================================================

CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    Phone VARCHAR(20),
    City VARCHAR(50)
);

CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    StockQuantity INT
);

CREATE TABLE Stores (
    StoreID INT IDENTITY(1,1) PRIMARY KEY,
    StoreName VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    Region VARCHAR(50)
);

CREATE TABLE Sales (
    SaleID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    StoreID INT FOREIGN KEY REFERENCES Stores(StoreID),
    SaleDate DATE,
    Quantity INT,
    TotalAmount DECIMAL(10,2)
);

-- =====================================================
-- STEP 3: INSERT OLTP DATA
-- =====================================================

INSERT INTO Customers (FirstName, LastName, Email, Phone, City) VALUES
('Ame', 'Molapo', 'ame.molapo@gmail.com', '71234567', 'Mmokolodi'),
('Mpho', 'Serubi', 'mpho.serubi@gmail.com', '72345678', 'Mmopane'),
('Rubi', 'Dipelo', 'rubi.dipelo@gmail.com', '73456789', 'Gaborone'),
('Aratwa', 'Lentswe', 'aratwa.lentswe@gmail.com', '74567890', 'Bokaa'),
('Game', 'Masimo', 'game.masimo@gmail.com', '75678901', 'Tlokweng'),
('Bame', 'Ditau', 'bame.ditau@gmail.com', '76789012', 'Thamaga'),
('Setso', 'Modumedi', 'setso.modumedi@gmail.com', '77890123', 'Molepolole'),
('Thobo', 'Maikano', 'thobo.maikano@gmail.com', '78901234', 'Jwaneng'),
('Joshua', 'Nkwe', 'joshua.nkwe@gmail.com', '79012345', 'Mochudi'),
('Tanaka', 'Moloi', 'tanaka.moloi@gmail.com', '70123456', 'Rasesa'),
('Eunice', 'Oarabile', 'eunice.oarabile@gmail.com', '71122334', 'Kumakwane'),
('Letso', 'Motsatsing', 'letso.motsatsing@gmail.com', '72233445', 'Gabane'),
('Ayanda', 'Metse', 'ayanda.metse@gmail.com', '73344556', 'Molepolole'),
('Lone', 'Kgasa', NULL, NULL, 'Thamaga');

INSERT INTO Products (ProductName, Category, Price, StockQuantity) VALUES
('Samsung TV 43"', 'Electronics', 4500.00, 20),
('LG Fridge 300L', 'Electronics', 6200.00, 15),
('Nike Running Shoes', 'Clothing', 850.00, 50),
('Adidas T-Shirt', 'Clothing', 320.00, 100),
('Dining Table Set', 'Furniture', 3200.00, 10),
('Office Chair', 'Furniture', 1500.00, 25),
('Rice 10kg', 'Groceries', 120.00, 200),
('Cooking Oil 5L', 'Groceries', 85.00, 150),
('Hisense Microwave', 'Electronics', 1200.00, 30),
('Bed Frame Queen', 'Furniture', 2800.00, 12),
('Sunsilk Shampoo', 'Toiletries', 45.00, 300),
('Colgate Toothpaste', 'Toiletries', 28.00, 400),
('Wireless Headphones', 'electronics', NULL, 18);

INSERT INTO Stores (StoreName, City, Region) VALUES
('Game', 'Gaborone', 'South East'),
('Game', 'Francistown', 'North East'),
('Game', 'Maun', 'North West'),
('Game', 'Serowe', 'Central'),
('Game', 'Palapye', 'Central'),
('Game', 'Jwaneng', 'Southern'),
('Game', 'Molepolole', 'Kweneng'),
('Game', 'Lobatse', 'South'),
('Game', 'Mochudi', 'Kgatleng'),
('Game', 'Kanye', 'Southern'),
('Game', 'Ramotswa', 'South East'),
('Game', 'Kasane', 'North West'),
('Game', 'Letlhakane', 'Central');
SELECT * FROM Stores;

INSERT INTO Sales (CustomerID, ProductID, StoreID, SaleDate, Quantity, TotalAmount) VALUES
(1, 1, 1, '2025-01-05', 1, 4500.00),
(2, 3, 2, '2025-01-10', 2, 1700.00),
(3, 7, 3, '2025-01-15', 3, 360.00),
(4, 5, 4, '2025-02-01', 1, 3200.00),
(5, 2, 1, '2025-02-10', 1, 6200.00),
(6, 4, 5, '2025-02-14', 3, 960.00),
(7, 9, 6, '2025-03-01', 1, 1200.00),
(8, 6, 7, '2025-03-05', 2, 3000.00),
(9, 11, 8, '2025-03-12', 4, 180.00),
(10, 8, 9, '2025-03-20', 2, 170.00),
(11, 10, 10, '2025-04-02', 1, 2800.00),
(12, 12, 1, '2025-04-10', 5, 140.00),
(13, 1, 3, '2025-04-15', 1, 4500.00),
(1, 6, 2, '2025-05-01', 1, 1500.00),
(3, 9, 4, '2025-05-10', 2, 2400.00),
(5, 3, 5, '2025-05-18', 1, 850.00),
(7, 7, 6, '2025-06-01', 10, 1200.00),
(9, 4, 7, '2025-06-15', 2, 640.00),
(11, 2, 8, '2025-07-01', 1, 6200.00),
(2, 3, 2, '2025-01-10', 2, 1700.00);
SELECT * FROM Sales;

-- =====================================================
-- STEP 4: CREATE STAGING DATABASE
-- =====================================================
USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'Retail_Staging')
BEGIN
    ALTER DATABASE Retail_Staging SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Retail_Staging;
END
GO

CREATE DATABASE Retail_Staging;
GO

USE Retail_Staging;
GO

CREATE TABLE Stg_Customers (
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    City VARCHAR(50)
);

CREATE TABLE Stg_Products (
    ProductID INT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    StockQuantity INT
);

CREATE TABLE Stg_Stores (
    StoreID INT,
    StoreName VARCHAR(100),
    City VARCHAR(50),
    Region VARCHAR(50)
);

CREATE TABLE Stg_Sales (
    SaleID INT,
    CustomerID INT,
    ProductID INT,
    StoreID INT,
    SaleDate DATE,
    Quantity INT,
    TotalAmount DECIMAL(10,2)
);

-- STEP 5: EXTRACT - Copy from OLTP to Staging


INSERT INTO Retail_Staging.dbo.Stg_Customers
SELECT * FROM Retail_OLTP.dbo.Customers;

INSERT INTO Retail_Staging.dbo.Stg_Products
SELECT * FROM Retail_OLTP.dbo.Products;

INSERT INTO Retail_Staging.dbo.Stg_Stores
SELECT * FROM Retail_OLTP.dbo.Stores;

INSERT INTO Retail_Staging.dbo.Stg_Sales
SELECT * FROM Retail_OLTP.dbo.Sales;


-- STEP 6: TRANSFORM - Clean dirty data in Staging


USE Retail_Staging;
GO

-- Transformation 1: Fix NULL emails
UPDATE Stg_Customers
SET Email = 'noemail@unknown.com'
WHERE Email IS NULL;

-- Transformation 2: Fix NULL phone numbers
UPDATE Stg_Customers
SET Phone = '00000000'
WHERE Phone IS NULL;

-- Transformation 3: Standardize category casing
UPDATE Stg_Products
SET Category = UPPER(LEFT(Category, 1)) + LOWER(SUBSTRING(Category, 2, LEN(Category)))
WHERE Category != UPPER(LEFT(Category, 1)) + LOWER(SUBSTRING(Category, 2, LEN(Category)));

-- Transformation 4: Fix NULL prices
UPDATE Stg_Products
SET Price = 0.00
WHERE Price IS NULL;

-- Transformation 5: Remove duplicate sales
DELETE FROM Stg_Sales
WHERE SaleID NOT IN (
    SELECT MIN(SaleID)
    FROM Stg_Sales
    GROUP BY CustomerID, ProductID, StoreID, SaleDate, Quantity, TotalAmount
);

---CHECKING MY DATA CLEANING--

-- Verify NULL emails fixed
SELECT * FROM Stg_Customers WHERE Email = 'noemail@unknown.com';

-- Verify NULL phones fixed
SELECT * FROM Stg_Customers WHERE Phone = '00000000';

-- Verify category casing fixed
SELECT * FROM Stg_Products WHERE ProductName = 'Wireless Headphones';

-- Verify NULL price fixed
SELECT * FROM Stg_Products WHERE Price = 0.00;

-- Verify duplicate removed (should return 19 rows)
SELECT COUNT(*) AS TotalSales FROM Stg_Sales;

/*******************************************************************************
 PURPOSE OF THE STAGING AREA IN DATA WAREHOUSE ARCHITECTURE 
*******************************************************************************/

--  MINIMIZES SOURCE IMPACT
-- Quickly extracts raw data to prevent lag or downtime on live transaction systems.

-- FACILITATES ETL / CLEANSING
-- Provides a dedicated space to fix data types, handle NULLs, and remove duplicates.

--  ENABLES DATA INTEGRATION
-- Acts as a central zone to align and merge conflicting formats from multiple sources.

-- TROUBLESHOOTING BUFFER
-- Prevents broken or corrupt data from reaching and ruining the clean data warehouse.

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'Retail_DW')
BEGIN
    ALTER DATABASE Retail_DW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Retail_DW;
END
GO

CREATE DATABASE Retail_DW;
GO

USE Retail_DW;
GO

CREATE TABLE DimDate (
    DateKey INT PRIMARY KEY,
    FullDate DATE,
    Year INT,
    Month INT,
    Day INT,
    MonthName VARCHAR(20),
    Quarter INT
);
GO

DECLARE @StartDate DATE = '2024-01-01';
DECLARE @EndDate DATE = '2026-12-31';
WHILE @StartDate <= @EndDate
BEGIN
    INSERT INTO DimDate (DateKey, FullDate, Year, Month, Day, MonthName, Quarter)
    VALUES (
        CONVERT(INT, FORMAT(@StartDate, 'yyyyMMdd')),
        @StartDate,
        YEAR(@StartDate),
        MONTH(@StartDate),
        DAY(@StartDate),
        DATENAME(MONTH, @StartDate),
        DATEPART(QUARTER, @StartDate)
    );
    SET @StartDate = DATEADD(DAY, 1, @StartDate);
END
GO

CREATE TABLE DimCustomer (
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    City VARCHAR(50)
);

CREATE TABLE DimProduct (
    ProductKey INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    StockQuantity INT
);

CREATE TABLE DimStore (
    StoreKey INT IDENTITY(1,1) PRIMARY KEY,
    StoreID INT,
    StoreName VARCHAR(100),
    City VARCHAR(50),
    Region VARCHAR(50)
);

CREATE TABLE FactSales (
    SaleKey INT IDENTITY(1,1) PRIMARY KEY,
    CustomerKey INT FOREIGN KEY REFERENCES DimCustomer(CustomerKey),
    ProductKey INT FOREIGN KEY REFERENCES DimProduct(ProductKey),
    StoreKey INT FOREIGN KEY REFERENCES DimStore(StoreKey),
    DateKey INT FOREIGN KEY REFERENCES DimDate(DateKey),
    Quantity INT,
    TotalAmount DECIMAL(10,2)
);


-- STEP 8: LOAD - Push from Staging into DW


INSERT INTO DimCustomer (CustomerID, FirstName, LastName, Email, Phone, City)
SELECT DISTINCT CustomerID, FirstName, LastName, Email, Phone, City
FROM Retail_Staging.dbo.Stg_Customers;

INSERT INTO DimProduct (ProductID, ProductName, Category, Price, StockQuantity)
SELECT DISTINCT ProductID, ProductName, Category, Price, StockQuantity
FROM Retail_Staging.dbo.Stg_Products;

INSERT INTO DimStore (StoreID, StoreName, City, Region)
SELECT DISTINCT StoreID, StoreName, City, Region
FROM Retail_Staging.dbo.Stg_Stores;

INSERT INTO FactSales (CustomerKey, ProductKey, StoreKey, DateKey, Quantity, TotalAmount)
SELECT
    dc.CustomerKey,
    dp.ProductKey,
    ds.StoreKey,
    CONVERT(INT, FORMAT(s.SaleDate, 'yyyyMMdd')) AS DateKey,
    s.Quantity,
    s.TotalAmount
FROM Retail_Staging.dbo.Stg_Sales s
JOIN DimCustomer dc ON s.CustomerID = dc.CustomerID
JOIN DimProduct dp ON s.ProductID = dp.ProductID
JOIN DimStore ds ON s.StoreID = ds.StoreID;


-- STEP 9: VERIFY


SELECT * FROM DimCustomer;
SELECT * FROM DimProduct;
SELECT * FROM DimStore;
SELECT * FROM FactSales;


-- STEP 10: ANALYTICAL QUERIES

-- Question 1: Which Game store branch in Botswana generated 
-- the highest revenue from Electronics sales?
SELECT
    ds.City,
    dp.Category,
    COUNT(f.SaleKey) AS NumberOfSales,
    SUM(f.TotalAmount) AS TotalRevenue
FROM FactSales f
JOIN DimStore ds ON f.StoreKey = ds.StoreKey
JOIN DimProduct dp ON f.ProductKey = dp.ProductKey
WHERE dp.Category = 'Electronics'
GROUP BY ds.City, dp.Category
ORDER BY TotalRevenue DESC;

-- Question 2: What is the total revenue generated by Game stores
-- in the Central region compared to the South East region?
SELECT
    ds.Region,
    COUNT(f.SaleKey) AS NumberOfTransactions,
    SUM(f.Quantity) AS TotalUnitsSold,
    SUM(f.TotalAmount) AS TotalRevenue
FROM FactSales f
JOIN DimStore ds ON f.StoreKey = ds.StoreKey
WHERE ds.Region IN ('Central', 'South East')
GROUP BY ds.Region
ORDER BY TotalRevenue DESC;

-- Query 3: Total revenue per product category
SELECT
    dp.Category,
    SUM(f.TotalAmount) AS TotalRevenue,
    SUM(f.Quantity) AS TotalUnitsSold
FROM FactSales f
JOIN DimProduct dp ON f.ProductKey = dp.ProductKey
GROUP BY dp.Category
ORDER BY TotalRevenue DESC;



-- Query 4: Customer who spent the most money
SELECT TOP 1
    dc.FirstName,
    dc.LastName,
    dc.City,
    SUM(f.TotalAmount) AS TotalSpent
FROM FactSales f
JOIN DimCustomer dc ON f.CustomerKey = dc.CustomerKey
GROUP BY dc.FirstName, dc.LastName, dc.City
ORDER BY TotalSpent DESC;

-- Question 5: Which months in 2025 recorded the highest 
-- sales for Game stores across Botswana?
SELECT
    dd.MonthName,
    dd.Month,
    dd.Year,
    COUNT(f.SaleKey) AS NumberOfSales,
    SUM(f.TotalAmount) AS TotalRevenue
FROM FactSales f
JOIN DimDate dd ON f.DateKey = dd.DateKey
WHERE dd.Year = 2025
GROUP BY dd.MonthName, dd.Month, dd.Year
ORDER BY TotalRevenue DESC
---SECTION A FNBB STAR SCHEMA--

CREATE TABLE DimCustomer (
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    City VARCHAR(50)
);

CREATE TABLE DimAccount (
    AccountKey INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT,
    AccountType VARCHAR(50),
    AccountStatus VARCHAR(20)
);

CREATE TABLE DimBranch (
    BranchKey INT IDENTITY(1,1) PRIMARY KEY,
    BranchID INT,
    BranchName VARCHAR(100),
    City VARCHAR(50),
    Region VARCHAR(50)
);

CREATE TABLE DimProduct (
    ProductKey INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT,
    ProductName VARCHAR(100),
    ProductCategory VARCHAR(50)
);

CREATE TABLE DimDate (
    DateKey INT PRIMARY KEY,
    FullDate DATE,
    Year INT,
    Month INT,
    Day INT,
    MonthName VARCHAR(20),
    Quarter INT
);

CREATE TABLE FactTransaction (
    TransactionKey INT IDENTITY(1,1) PRIMARY KEY,
    CustomerKey INT FOREIGN KEY REFERENCES DimCustomer(CustomerKey),
    AccountKey INT FOREIGN KEY REFERENCES DimAccount(AccountKey),
    BranchKey INT FOREIGN KEY REFERENCES DimBranch(BranchKey),
    ProductKey INT FOREIGN KEY REFERENCES DimProduct(ProductKey),
    DateKey INT FOREIGN KEY REFERENCES DimDate(DateKey),
    TransactionAmount DECIMAL(15,2),
    LoanAmount DECIMAL(15,2),
    InterestEarned DECIMAL(15,2),
    TransactionCount INT
);