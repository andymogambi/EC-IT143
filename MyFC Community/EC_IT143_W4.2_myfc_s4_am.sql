DROP VIEW IF EXISTS dbo.v_myfc_players_load;
GO

CREATE VIEW dbo.v_myfc_players_load
AS

/*****************************************************************************************************************
NAME:    dbo.v_myfc_players_load
PURPOSE: Create the MyFC Total Players - Load view

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/30/2026   AMOGAMBI      1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
This script exists to help me learn step 4 of 8 in the Answer Focused Approach for T-SQL Data Manipulation.
It counts the total number of player records in dbo.tblPlayerDim.
 
******************************************************************************************************************/

SELECT 'MyFC Players' AS player_group
     , COUNT(*) AS total_players
  FROM dbo.tblPlayerDim;
GO