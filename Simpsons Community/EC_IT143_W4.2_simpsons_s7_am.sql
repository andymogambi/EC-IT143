DROP PROCEDURE IF EXISTS dbo.usp_simpsons_viza_load;
GO

CREATE PROCEDURE dbo.usp_simpsons_viza_load
AS

/*****************************************************************************************************************
NAME:    dbo.usp_simpsons_viza_load
PURPOSE: Simpsons FBS Viza Costmo Total Transactions - Load user stored procedure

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

        TRUNCATE TABLE dbo.t_simpsons_viza;

        INSERT INTO dbo.t_simpsons_viza
               SELECT v.ledger_name
                    , v.total_transactions
                 FROM dbo.v_simpsons_viza_load AS v;

        -- 2) Review results

        SELECT t.*
          FROM dbo.t_simpsons_viza AS t;

    END;
GO