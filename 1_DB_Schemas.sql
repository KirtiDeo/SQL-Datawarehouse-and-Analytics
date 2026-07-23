USE master;
GO

-- Create the DataWarehouse database

IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'Data_Warehouse')
BEGIN
    DROP DATABASE Data_Warehouse;
END;
GO

CREATE DATABASE Data_Warehouse;
GO

USE Data_Warehouse;
GO

-- Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO