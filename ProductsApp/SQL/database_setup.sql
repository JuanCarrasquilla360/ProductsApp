-- =============================================
-- Database & Table
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'ProductsDB')
    CREATE DATABASE ProductsDB;
GO

USE ProductsDB;
GO

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Products')
BEGIN
    CREATE TABLE Products (
        Id          INT IDENTITY(1,1) PRIMARY KEY,
        Name        NVARCHAR(100)  NOT NULL,
        Description NVARCHAR(500)  NOT NULL,
        Price       DECIMAL(18, 2) NOT NULL,
        CreatedDate DATETIME       NOT NULL DEFAULT GETDATE()
    );
END
GO

-- =============================================
-- SP: Get All
-- =============================================
CREATE OR ALTER PROCEDURE sp_GetAllProducts
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Id, Name, Description, Price, CreatedDate
    FROM Products
    ORDER BY CreatedDate DESC;
END
GO

-- =============================================
-- SP: Get By Id
-- =============================================
CREATE OR ALTER PROCEDURE sp_GetProductById
    @Id INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT Id, Name, Description, Price, CreatedDate
    FROM Products
    WHERE Id = @Id;
END
GO

-- =============================================
-- SP: Create
-- =============================================
CREATE OR ALTER PROCEDURE sp_CreateProduct
    @Name        NVARCHAR(100),
    @Description NVARCHAR(500),
    @Price       DECIMAL(18, 2)
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO Products (Name, Description, Price, CreatedDate)
    VALUES (@Name, @Description, @Price, GETDATE());

    SELECT SCOPE_IDENTITY() AS NewId;
END
GO

-- =============================================
-- SP: Update
-- =============================================
CREATE OR ALTER PROCEDURE sp_UpdateProduct
    @Id          INT,
    @Name        NVARCHAR(100),
    @Description NVARCHAR(500),
    @Price       DECIMAL(18, 2)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE Products
    SET Name        = @Name,
        Description = @Description,
        Price       = @Price
    WHERE Id = @Id;
END
GO

-- =============================================
-- SP: Delete
-- =============================================
CREATE OR ALTER PROCEDURE sp_DeleteProduct
    @Id INT
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM Products WHERE Id = @Id;
END
GO

-- =============================================
-- Seed data (opcional)
-- =============================================
INSERT INTO Products (Name, Description, Price, CreatedDate) VALUES
('Fuel Flow Meter',  'High-accuracy meter for liquid fuel dispensing', 149.99, GETDATE()),
('Tank Level Sensor','Ultrasonic sensor for tank monitoring',          89.50,  GETDATE()),
('Fleet Card Reader','RFID card reader for fleet access control',      219.00, GETDATE());
GO