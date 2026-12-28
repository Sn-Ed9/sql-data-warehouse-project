/*
=========================================================
Stored Procedure: Load Bronze Layer
=========================================================

Purpose:
    This stored procedure loads raw data from CRM and ERP
    CSV files into the Bronze Layer.

Process:
    1. Truncates existing data from Bronze tables.
    2. Bulk inserts fresh data from CSV files.
    3. Displays progress messages using PRINT statements.
    4. Loads all six CRM and ERP tables.

Loading Method:
    Full Load

Source:
    CRM and ERP CSV files.

=========================================================
*/


USE DataWarehouse;
CREATE OR ALTER PROCEDURE Bronze.load_bronze
AS
BEGIN

    SET NOCOUNT OFF;

    DECLARE @start_time DATETIME;
    DECLARE @end_time DATETIME;

    DECLARE @batch_start_time DATETIME;
    DECLARE @batch_end_time DATETIME;


    BEGIN TRY

        SET @batch_start_time = GETDATE();

        PRINT '========================================';
        PRINT 'LOADING BRONZE LAYER';
        PRINT '========================================';


        -- 1. CRM CUSTOMER INFO

        PRINT 'Loading Bronze.crm_cust_info';

        SET @start_time = GETDATE();

        TRUNCATE TABLE Bronze.crm_cust_info;

        BULK INSERT Bronze.crm_cust_info
        FROM '/var/opt/mssql/data/cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT 'crm_cust_info Loading Time: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(50))
            + ' Seconds';


        -- 2. CRM PRODUCT INFO

        PRINT 'Loading Bronze.crm_prd_info';

        SET @start_time = GETDATE();

        TRUNCATE TABLE Bronze.crm_prd_info;

        BULK INSERT Bronze.crm_prd_info
        FROM '/var/opt/mssql/data/prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT 'crm_prd_info Loading Time: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(50))
            + ' Seconds';


        -- 3. CRM SALES DETAILS

        PRINT 'Loading Bronze.crm_sales_details';

        SET @start_time = GETDATE();

        TRUNCATE TABLE Bronze.crm_sales_details;

        BULK INSERT Bronze.crm_sales_details
        FROM '/var/opt/mssql/data/sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT 'crm_sales_details Loading Time: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(50))
            + ' Seconds';


        -- 4. ERP CUSTOMER AZ12

        PRINT 'Loading Bronze.erp_cust_az12';

        SET @start_time = GETDATE();

        TRUNCATE TABLE Bronze.erp_cust_az12;

        BULK INSERT Bronze.erp_cust_az12
        FROM '/var/opt/mssql/data/CUST_AZ12.CSV'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT 'erp_cust_az12 Loading Time: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(50))
            + ' Seconds';


        -- 5. ERP LOCATION A101

        PRINT 'Loading Bronze.erp_loc_a101';

        SET @start_time = GETDATE();

        TRUNCATE TABLE Bronze.erp_loc_a101;

        BULK INSERT Bronze.erp_loc_a101
        FROM '/var/opt/mssql/data/LOC_A101.CSV'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT 'erp_loc_a101 Loading Time: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(50))
            + ' Seconds';


        -- 6. ERP PRODUCT CATEGORY

        PRINT 'Loading Bronze.erp_px_cat_g1v2';

        SET @start_time = GETDATE();

        TRUNCATE TABLE Bronze.erp_px_cat_g1v2;

        BULK INSERT Bronze.erp_px_cat_g1v2
        FROM '/var/opt/mssql/data/PX_CAT_G1V2.CSV'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT 'erp_px_cat_g1v2 Loading Time: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(50))
            + ' Seconds';


        -- TOTAL BRONZE LAYER LOADING TIME

        SET @batch_end_time = GETDATE();

        PRINT '========================================';
        PRINT 'BRONZE LAYER LOADED SUCCESSFULLY';

        PRINT 'Total Bronze Loading Time: '
            + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR(50))
            + ' Seconds';

        PRINT 'Completion Time: '
            + CAST(@batch_end_time AS NVARCHAR(50));

        PRINT '========================================';


    END TRY

    BEGIN CATCH

        PRINT '========================================';
        PRINT 'ERROR OCCURRED DURING LOADING BRONZE LAYER';

        PRINT 'Error Message: ' + ERROR_MESSAGE();

        PRINT 'Error Number: '
            + CAST(ERROR_NUMBER() AS NVARCHAR(50));

        PRINT 'Error State: '
            + CAST(ERROR_STATE() AS NVARCHAR(50));

        PRINT '========================================';

    END CATCH

END;
EXEC Bronze.load_bronze;
