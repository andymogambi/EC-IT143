DROP VIEW IF EXISTS dbo.v_simpsons_viza_load;
GO

CREATE VIEW dbo.v_simpsons_viza_load
AS

/*****************************************************************************************************************
NAME:    dbo.v_simpsons_viza_load
PURPOSE: Create the Simpsons FBS Viza Costmo Total Transactions - Load view

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/30/2026   AMOGAMBI      1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
This script exists to help me learn step 4 of 8 in the Answer Focused Approach for T-SQL Data Manipulation.
It counts the total number of transaction records in dbo.FBS_Viza_Costmo.
 
******************************************************************************************************************/

SELECT 'FBS Viza Costmo' AS ledger_name
     , COUNT(*) AS total_transactions
  FROM dbo.FBS_Viza_Costmo;
GO