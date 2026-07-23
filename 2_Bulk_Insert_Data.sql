/*Stored Procedure for scheduled daily bulk loading of source data into Bronze tables.*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @StartTime DATETIME, @EndTime DATETIME;
	SET @StartTime = GETDATE();
	BEGIN TRY
		PRINT 'Loading CRM tables >>>'
		PRINT 'Truncating table: bronze.crm_cust_info ...'
		TRUNCATE TABLE bronze.crm_cust_info; -- To avoid double bulk insert into table (Full Load: Truncate first -> then Load)
		PRINT 'Inserting data into: bronze.crm_cust_info ...'
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Z_Personal\Kirti\Career\SQL\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);

		PRINT ''
		PRINT 'Truncating table: bronze.crm_prd_info ...'
		TRUNCATE TABLE bronze.crm_prd_info;
		PRINT 'Inserting data into: bronze.crm_prd_info ...'
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Z_Personal\Kirti\Career\SQL\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);

		PRINT 'Truncating table: bronze.crm_sales_details ...'
		TRUNCATE TABLE bronze.crm_sales_details;
		PRINT 'Inserting data into: bronze.crm_sales_details ...'
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Z_Personal\Kirti\Career\SQL\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);

		PRINT 'Loading ERP tables >>>'
		PRINT 'Truncating table: bronze.erp_cust_az12 ...'
		TRUNCATE TABLE bronze.erp_cust_az12;
		PRINT 'Inserting data into: bronze.erp_cust_az12 ...'
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\Z_Personal\Kirti\Career\SQL\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);

		PRINT 'Truncating table: bronze.erp_LOC_A101 ...'
		TRUNCATE TABLE bronze.erp_LOC_A101;
		PRINT 'Inserting data into: bronze.erp_LOC_A101 ...'
		BULK INSERT bronze.erp_LOC_A101
		FROM 'C:\Z_Personal\Kirti\Career\SQL\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);

		PRINT 'Truncating table: bronze.erp_PX_CAT_G1V2 ...'
		TRUNCATE TABLE bronze.erp_PX_CAT_G1V2;
		PRINT 'Inserting data into: bronze.erp_PX_CAT_G1V2 ...'
		BULK INSERT bronze.erp_PX_CAT_G1V2
		FROM 'C:\Z_Personal\Kirti\Career\SQL\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
	SET @EndTime = GETDATE();
	PRINT ''
	PRINT 'Loading Bronze Layer is Completed';
	PRINT '   - Total Load Duration: ' + CAST(DATEDIFF(SECOND, @StartTime, @EndTime) AS NVARCHAR) + ' seconds';

	END TRY

	BEGIN CATCH
	PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER'
	END CATCH
END