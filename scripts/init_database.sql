/*
============================================================
Create Database & Schemas
============================================================
Script Purpose:
  This script create a new database name 'Zomato' and drop any existing database as the same database name.
  This script also create three new schemas within the database: 'bronze', 'silver', and 'gold'.
*/

-- Drop and recreate the 'Zomato' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'Zomato')
BEGIN
	ALTER DATABASE Zomato SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE Zomato;
END;
GO

  -- Create the 'Zomato' database
CREATE DATABASE Zomato;

USE Zomato;

-- Create schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA Gold;
GO
