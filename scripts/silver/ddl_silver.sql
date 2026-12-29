/*
===============================================================================
DDL Script: Create Silver Table
===============================================================================
Script Purpose:
  This script creates tables in the 'silver' schema, dropping existing tables
  if they already exist.
Run this script to re-define the DDL structure of 'silver' Tables
===============================================================================
*/

IF OBJECT_ID ('silver.food', 'U') IS NOT NULL
	DROP TABLE silver.food;
GO

CREATE TABLE silver.food (
	f_id NVARCHAR(50),
	item NVARCHAR(250),
	veg_or_non_veg NVARCHAR(50),
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);
GO

IF OBJECT_ID ('silver.menu', 'U') IS NOT NULL
	DROP TABLE silver.menu;
GO

CREATE TABLE silver.menu (
	menu_id NVARCHAR(50),
	r_id INT,
	f_id NVARCHAR(50),
	cuisine NVARCHAR(500),
	price FLOAT,
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);
GO

IF OBJECT_ID ('silver.orders', 'U') IS NOT NULL
	DROP TABLE silver.orders;
GO

CREATE TABLE silver.orders (
	order_date DATE,
	sales_qty INT,
	sales_amount INT,
	currency NVARCHAR(50),
	user_id INT,
	r_id INT,
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);
GO

IF OBJECT_ID ('silver.restaurant', 'U') IS NOT NULL
	DROP TABLE silver.restaurant;
GO

CREATE TABLE silver.restaurant (
	id INT,
	name NVARCHAR(500),
	Country NVARCHAR(50),
	city NVARCHAR(50),
	rating NVARCHAR(50),
	rating_count NVARCHAR(50),
	cuisine NVARCHAR(500),
	link NVARCHAR(500),
	address NVARCHAR(500),
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);
GO

IF OBJECT_ID ('silver.users', 'U') IS NOT NULL
	DROP TABLE silver.users;
GO

CREATE TABLE silver.users (
	user_id INT,
	name NVARCHAR(50),
	Age INT,
	Gender NVARCHAR(50),
	Marital_Status NVARCHAR(50),
	Occupation NVARCHAR(50),
	dwh_create_date DATETIME2 DEFAULT GETDATE()
);
