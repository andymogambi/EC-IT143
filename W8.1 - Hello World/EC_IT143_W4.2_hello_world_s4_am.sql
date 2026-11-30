DROP VIEW IF EXISTS dbo.v_w3_customers_load;
GO

CREATE VIEW dbo.v_w3_customers_load
AS

/*****************************************************************************************************************
NAME:    dbo.v_w3_customers_load
PURPOSE: Create the W3Schools Customers Total Count - Load view

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/30/2026   AMOGAMBI      1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
This script exists to help me learn step 4 of 8 in the Answer Focused Approach for T-SQL Data Manipulation.
It counts the total number of customer records in dbo.t_w3_schools_customers.
 
******************************************************************************************************************/

SELECT 'W3Schools Customers' AS customer_group
     , COUNT(*) AS total_customers
  FROM dbo.t_w3_schools_customers;
GO