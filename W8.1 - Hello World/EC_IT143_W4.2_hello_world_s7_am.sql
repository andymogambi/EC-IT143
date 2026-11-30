DROP PROCEDURE IF EXISTS dbo.usp_w3_customers_load;
GO

CREATE PROCEDURE dbo.usp_w3_customers_load
AS

/*****************************************************************************************************************
NAME:    dbo.usp_w3_customers_load
PURPOSE: W3Schools Customers Total Count - Load user stored procedure

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/30/2026   AMOGAMBI      1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
This script exists to help me learn step 7 of 8 in the Answer Focused Approach for T-SQL Data Manipulation
 
******************************************************************************************************************/

    BEGIN

        -- 1) Reload data

        TRUNCATE TABLE dbo.t_w3_customers;

        INSERT INTO dbo.t_w3_customers
               SELECT v.customer_group
                    , v.total_customers
                 FROM dbo.v_w3_customers_load AS v;

        -- 2) Review results

        SELECT t.*
          FROM dbo.t_w3_customers AS t;

    END;