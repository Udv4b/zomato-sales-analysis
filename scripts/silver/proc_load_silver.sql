/*
================================================================
Stored Procedure: Load Silver Layer (Bronze -> Silver)
================================================================
Script Purpose:
  This stored procedure performs the ETL (Extract, Transform, Load) process to
  populate the ;silver; schema tables
Actions Performed:
  - Truncate Silver tables
  - Inserts transformed and cleansed data from Bronze into Silver tables.

Parameters:
  None.
  This stored procedure does not accept any parameters or return any values.

Usage Example:
  EXECUTE silver.load_silver
================================================================
*/

CREATE OR ALTER PROCEDURE silver.load_silver AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	BEGIN TRY
	SET @batch_start_time = GETDATE();
		PRINT '============================================';
		PRINT 'Loading Silver Layer';
		PRINT '============================================';

		SET @start_time = GETDATE();
		PRINT 'Truncating Table: silver.food';
		TRUNCATE TABLE silver.food;

		PRINT '>> Inserting Data Into: silver.food';
		INSERT INTO silver.food (
			f_id, 
			item, 
			veg_or_non_veg
		)
		SELECT
			f_id,
			TRIM(item) AS item,
			CASE
				WHEN veg_or_non_veg IS NULL THEN 'N/A'
				ELSE veg_or_non_veg
			END AS veg_or_non_veg
		FROM bronze.food
		WHERE f_id IS NOT NULL;
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		PRINT '--------------------------------------------';

		PRINT '>> Truncating Table: silver.menu';
		TRUNCATE TABLE silver.menu;

		PRINT '>> Loading Data Into: silver.menu';
		INSERT INTO silver.menu(
			menu_id,
			r_id,
			f_id,
			cuisine,
			price
		)
		SELECT
			menu_id,
			r_id,
			f_id,
			cuisine,
			COALESCE(price, 0) AS price
		FROM bronze.menu
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		PRINT '--------------------------------------------';

		PRINT 'Truncating Table: silver.orders';
		TRUNCATE TABLE silver.orders;

		PRINT '>> Inserting Data Into: silver.orders';
		INSERT INTO silver.orders (
			order_date,
			sales_qty,
			sales_amount,
			currency,
			user_id,
			r_id
		)
		SELECT
			order_date,
			sales_qty,
			CASE
				WHEN sales_amount < 0 THEN 0
				ELSE sales_amount
			END AS sales_amount,
			TRIM(currency) AS currency,
			user_id,
			r_id
		FROM bronze.orders;
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		PRINT '--------------------------------------------';

		PRINT '>> Truncating Table: silver.restaurant';
		TRUNCATE TABLE silver.restaurant;

		PRINT '>> Loading Data Into: silver.restaurant';
		INSERT INTO silver.restaurant(
			id,
			name,
			country,
			city,
			rating,
			rating_count,
			cuisine,
			link,
			address
		)
		SELECT
			id,
			name,
			Country,
			city,
			TRY_CAST(NULLIF(TRIM(rating), '--') AS FLOAT) AS rating,
			CASE
				WHEN rating_count IS NULL THEN 'N/A'
				ELSE rating_count
			END AS rating_count,
			CASE
				WHEN cuisine IS NULL THEN 'N/A'
				ELSE cuisine
			END AS cuisine,
			link,
			CASE
				 WHEN address IS NULL THEN 'N/A'
				 ELSE TRIM(address)
			END AS address
		FROM bronze.restaurant
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		PRINT '--------------------------------------------';

		PRINT '>> Truncating Table: silver.users';
		TRUNCATE TABLE silver.users;

		PRINT '>> Loading Data Into: silver.users';
		INSERT INTO silver.users(
			user_id,
			name,
			Age,
			Gender,
			Marital_Status,
			Occupation
		)
		SELECT
			user_id,
			name,
			Age,
			Gender,
			Marital_Status,
			Occupation
		FROM bronze.users;
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		PRINT '--------------------------------------------';

		SET @batch_end_time = GETDATE();
		PRINT '============================================';
		PRINT 'Loading Silver Layer is Completed';
		PRINT '		-  Total Load Duration: ' + CAST(DATEDIFF(second, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
		PRINT '============================================';
	END TRY
	BEGIN CATCH
		PRINT '============================================';
		PRINT 'Error Occured During Loading Silver Layer';
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Message' + CAST(ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error Message' + CAST(ERROR_STATE() AS NVARCHAR);
		PRINT '============================================';
	END CATCH
END
