/*
======================================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
======================================================================================
Script Purpose:
    This stored procedure loads ata into the 'bronze' schema from external csv files.
    It performs the following actions:
    -  Truncate the bronze tables before loading data.
    -  Uses the 'BULK INSERT' command to load data from CSV files to bronze tables.

Parameters:
    None.
    This stored procedures does not accept any parameters or return any value.

Usage Example:
    EXECUTE bronze.load_bronze;
======================================================================================
*/
CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	BEGIN TRY
		SET @batch_start_time = GETDATE();
		PRINT '==================================================='
		PRINT 'Loading Bronze Layer';
		PRINT '==================================================='

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: bronze.food';
		TRUNCATE TABLE bronze.food;

		PRINT '>> Inserting Data Into: bronze.food';
		BULK INSERT bronze.food
		FROM 'D:\My_Projects\zomato-sales-analysis\dataset\food.csv'
		WITH (
			FORMAT = 'CSV',
			FIRST_ROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		PRINT '---------------------------------------------------'

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: bronze.menu';
		TRUNCATE TABLE bronze.menu;

		PRINT '>> Inserting Data Into: bronze.menu';
		BULK INSERT bronze.menu
		FROM 'D:\My_Projects\zomato-sales-analysis\dataset\menu.csv'
		WITH (
			FORMAT = 'CSV',
			FIRST_ROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Loading Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		PRINT '---------------------------------------------------'

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: bronze.orders';
		TRUNCATE TABLE bronze.orders;
		SET DATEFORMAT dmy;

		PRINT '>> Inserting Data Into: bronze.orders';
		BULK INSERT bronze.orders
		FROM 'D:\My_Projects\zomato-sales-analysis\dataset\orders.csv'
		WITH (
			FORMAT = 'CSV',
			FIRST_ROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		PRINT '---------------------------------------------------'

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: bronze.restaurant';
		TRUNCATE TABLE bronze.restaurant;

		PRINT '>> Inserting Data Into: bronze.restaurant';
		BULK INSERT bronze.restaurant
		FROM 'D:\My_Projects\zomato-sales-analysis\dataset\restaurant.csv'
		WITH (
			FORMAT = 'CSV',
			FIRST_ROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Loading Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		PRINT '---------------------------------------------------'

		SET @start_time = GETDATE();
		PRINT '>> Truncating Table: bronze.users';
		TRUNCATE TABLE bronze.users;

		PRINT '>> Inserting Data Into: bronze.users';
		BULK INSERT bronze.users
		FROM 'D:\My_Projects\zomato-sales-analysis\dataset\users.csv'
		WITH (
			FORMAT = 'CSV',
			FIRST_ROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT '>> Loading Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' seconds';

		PRINT '---------------------------------------------------'

		SET @batch_end_time = GETDATE();
		PRINT '==================================================='
		PRINT 'Loading Bronze Layer is Completed';
		print '		- Total Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
		PRINT '==================================================='
	END TRY

	BEGIN CATCH
		PRINT '==================================================='
		PRINT 'Error Occured During Loading Bronze Layer'
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Message' + CAST(ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error Message' + CAST(ERROR_STATE() AS NVARCHAR);
		PRINT '==================================================='
	END CATCH
END
