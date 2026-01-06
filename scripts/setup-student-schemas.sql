-- Setup script for student schemas and sample data
-- Run this after deploying the Azure SQL Database
-- Execute as the SQL Server administrator


-- Create schemas for each student
CREATE SCHEMA student1 AUTHORIZATION dbo;
GO
CREATE SCHEMA student2 AUTHORIZATION dbo;
GO
CREATE SCHEMA student3 AUTHORIZATION dbo;
GO
CREATE SCHEMA student4 AUTHORIZATION dbo;
GO
CREATE SCHEMA student5 AUTHORIZATION dbo;
GO

-- Create sample tables in each student schema
-- We'll create a simple e-commerce database structure

DECLARE @student_schemas TABLE (schema_name VARCHAR(50));
INSERT INTO @student_schemas VALUES 
    ('student1'), ('student2'), ('student3'), ('student4'), ('student5');

DECLARE @schema_name VARCHAR(50);
DECLARE @sql NVARCHAR(MAX);

DECLARE schema_cursor CURSOR FOR 
SELECT schema_name FROM @student_schemas;

OPEN schema_cursor;
FETCH NEXT FROM schema_cursor INTO @schema_name;

WHILE @@FETCH_STATUS = 0
BEGIN
    -- Customers table
    SET @sql = N'
    CREATE TABLE ' + @schema_name + '.Customers (
        CustomerID INT PRIMARY KEY IDENTITY(1,1),
        FirstName NVARCHAR(50) NOT NULL,
        LastName NVARCHAR(50) NOT NULL,
        Email NVARCHAR(100) UNIQUE NOT NULL,
        Phone NVARCHAR(20),
        City NVARCHAR(50),
        State NVARCHAR(2),
        ZipCode NVARCHAR(10),
        CreatedDate DATETIME DEFAULT GETDATE()
    );';
    EXEC sp_executesql @sql;

    -- Products table
    SET @sql = N'
    CREATE TABLE ' + @schema_name + '.Products (
        ProductID INT PRIMARY KEY IDENTITY(1,1),
        ProductName NVARCHAR(100) NOT NULL,
        Category NVARCHAR(50),
        Price DECIMAL(10,2) NOT NULL,
        StockQuantity INT DEFAULT 0,
        Description NVARCHAR(500),
        CreatedDate DATETIME DEFAULT GETDATE()
    );';
    EXEC sp_executesql @sql;

    -- Orders table
    SET @sql = N'
    CREATE TABLE ' + @schema_name + '.Orders (
        OrderID INT PRIMARY KEY IDENTITY(1,1),
        CustomerID INT NOT NULL,
        OrderDate DATETIME DEFAULT GETDATE(),
        TotalAmount DECIMAL(10,2),
        Status NVARCHAR(20) DEFAULT ''Pending'',
        FOREIGN KEY (CustomerID) REFERENCES ' + @schema_name + '.Customers(CustomerID)
    );';
    EXEC sp_executesql @sql;

    -- OrderDetails table
    SET @sql = N'
    CREATE TABLE ' + @schema_name + '.OrderDetails (
        OrderDetailID INT PRIMARY KEY IDENTITY(1,1),
        OrderID INT NOT NULL,
        ProductID INT NOT NULL,
        Quantity INT NOT NULL,
        UnitPrice DECIMAL(10,2) NOT NULL,
        FOREIGN KEY (OrderID) REFERENCES ' + @schema_name + '.Orders(OrderID),
        FOREIGN KEY (ProductID) REFERENCES ' + @schema_name + '.Products(ProductID)
    );';
    EXEC sp_executesql @sql;

    -- Insert sample data
    -- Customers
    SET @sql = N'
    INSERT INTO ' + @schema_name + '.Customers (FirstName, LastName, Email, Phone, City, State, ZipCode)
    VALUES 
        (''John'', ''Doe'', ''john.doe@email.com'', ''555-0101'', ''Seattle'', ''WA'', ''98101''),
        (''Jane'', ''Smith'', ''jane.smith@email.com'', ''555-0102'', ''Portland'', ''OR'', ''97201''),
        (''Mike'', ''Johnson'', ''mike.j@email.com'', ''555-0103'', ''San Francisco'', ''CA'', ''94102''),
        (''Sarah'', ''Williams'', ''sarah.w@email.com'', ''555-0104'', ''Austin'', ''TX'', ''78701''),
        (''David'', ''Brown'', ''david.b@email.com'', ''555-0105'', ''Denver'', ''CO'', ''80201''),
        (''Emily'', ''Davis'', ''emily.d@email.com'', ''555-0106'', ''Boston'', ''MA'', ''02101''),
        (''Chris'', ''Miller'', ''chris.m@email.com'', ''555-0107'', ''Chicago'', ''IL'', ''60601''),
        (''Amanda'', ''Wilson'', ''amanda.w@email.com'', ''555-0108'', ''Miami'', ''FL'', ''33101''),
        (''James'', ''Moore'', ''james.m@email.com'', ''555-0109'', ''Phoenix'', ''AZ'', ''85001''),
        (''Lisa'', ''Taylor'', ''lisa.t@email.com'', ''555-0110'', ''Atlanta'', ''GA'', ''30301'');
    ';
    EXEC sp_executesql @sql;

    -- Products
    SET @sql = N'
    INSERT INTO ' + @schema_name + '.Products (ProductName, Category, Price, StockQuantity, Description)
    VALUES 
        (''Laptop Pro 15'', ''Electronics'', 1299.99, 50, ''High-performance laptop with 15-inch display''),
        (''Wireless Mouse'', ''Electronics'', 29.99, 200, ''Ergonomic wireless mouse''),
        (''USB-C Cable'', ''Accessories'', 19.99, 500, ''Durable USB-C charging cable''),
        (''Desk Chair'', ''Furniture'', 249.99, 30, ''Comfortable ergonomic office chair''),
        (''Monitor 27"'', ''Electronics'', 399.99, 75, ''4K Ultra HD monitor''),
        (''Keyboard Mechanical'', ''Electronics'', 129.99, 100, ''RGB mechanical gaming keyboard''),
        (''Webcam HD'', ''Electronics'', 79.99, 150, ''1080p HD webcam''),
        (''Desk Lamp'', ''Furniture'', 45.99, 80, ''LED desk lamp with adjustable brightness''),
        (''External SSD 1TB'', ''Storage'', 149.99, 120, ''Fast external solid state drive''),
        (''Headphones'', ''Electronics'', 199.99, 90, ''Noise-canceling wireless headphones'');
    ';
    EXEC sp_executesql @sql;

    -- Orders
    SET @sql = N'
    INSERT INTO ' + @schema_name + '.Orders (CustomerID, OrderDate, TotalAmount, Status)
    VALUES 
        (1, ''2024-01-15'', 1329.98, ''Completed''),
        (2, ''2024-01-20'', 249.99, ''Completed''),
        (3, ''2024-02-01'', 579.98, ''Shipped''),
        (1, ''2024-02-10'', 79.99, ''Completed''),
        (4, ''2024-02-15'', 1699.98, ''Processing''),
        (5, ''2024-03-01'', 329.98, ''Completed''),
        (6, ''2024-03-05'', 149.99, ''Shipped''),
        (2, ''2024-03-10'', 45.99, ''Completed'');
    ';
    EXEC sp_executesql @sql;

    -- OrderDetails
    SET @sql = N'
    INSERT INTO ' + @schema_name + '.OrderDetails (OrderID, ProductID, Quantity, UnitPrice)
    VALUES 
        (1, 1, 1, 1299.99),
        (1, 2, 1, 29.99),
        (2, 4, 1, 249.99),
        (3, 5, 1, 399.99),
        (3, 7, 2, 79.99),
        (3, 3, 5, 19.99),
        (4, 7, 1, 79.99),
        (5, 1, 1, 1299.99),
        (5, 5, 1, 399.99),
        (6, 6, 2, 129.99),
        (6, 8, 2, 45.99),
        (7, 9, 1, 149.99),
        (8, 8, 1, 45.99);
    ';
    EXEC sp_executesql @sql;

    FETCH NEXT FROM schema_cursor INTO @schema_name;
END;

CLOSE schema_cursor;
DEALLOCATE schema_cursor;
GO

PRINT 'Student schemas and sample data created successfully!';
PRINT '';
PRINT 'Created schemas: student1, student2, student3, student4, student5';
PRINT 'Each schema contains: Customers, Products, Orders, OrderDetails tables';
PRINT 'Sample data has been populated in all tables';
GO
