-- Q: How many total transactions are recorded in the FBS Viza Costmo ledger?

-- A: Let's count the total transaction rows in dbo.FBS_Viza_Costmo to find out...

SELECT 'FBS Viza Costmo' AS ledger_name
     , COUNT(*) AS total_transactions
  FROM dbo.FBS_Viza_Costmo;