/*
===============================================================================
DDL Script: Create Bronze Table
===============================================================================
Script Purpose:
  This script creates tables in the 'bronze' schema, dropping existing tables
  if they already exist.
Run this script to re-define the DDL structure of 'bronze' Tables
===============================================================================
*/

IF OBJECT_ID ('bronze.food', 'U') IS NOT NULL
	DROP TABLE bronze.food;
GO

CREATE TABLE bronze.food (
	f_id NVARCHAR(50),
	item NVARCHAR(250),
	veg_or_non_veg NVARCHAR(50)
);
GO

IF OBJECT_ID ('bronze.menu', 'U') IS NOT NULL
	DROP TABLE bronze.menu;
GO

CREATE TABLE bronze.menu (
	menu_id NVARCHAR(50),
	r_id INT,
	f_id NVARCHAR(50),
	cuisine NVARCHAR(500),
	price FLOAT
);
GO

IF OBJECT_ID ('bronze.orders', 'U') IS NOT NULL
	DROP TABLE bronze.orders;
GO

CREATE TABLE bronze.orders (
	order_date DATE,
	sales_qty INT,
	sales_amount INT,
	currency NVARCHAR(50),
	user_id INT,
	r_id INT
);
GO

IF OBJECT_ID ('bronze.restaurant', 'U') IS NOT NULL
	DROP TABLE bronze.restaurant;
GO

CREATE TABLE bronze.restaurant (
	id INT,
	name NVARCHAR(500),
	Country NVARCHAR(50),
	city NVARCHAR(50),
	rating NVARCHAR(50),
	rating_count NVARCHAR(50),
	cuisine NVARCHAR(500),
	link NVARCHAR(500),
	address NVARCHAR(500)
);
GO

IF OBJECT_ID ('bronze.users', 'U') IS NOT NULL
	DROP TABLE bronze.users;
GO

CREATE TABLE bronze.users (
	user_id INT,
	name NVARCHAR(50),
	Age INT,
	Gender NVARCHAR(50),
	Marital_Status NVARCHAR(50),
	Occupation NVARCHAR(50)
);
GO
